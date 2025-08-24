import 'dart:async';
import 'dart:math';
import '../models/game_session.dart';
import '../models/game_event.dart';
import '../models/card.dart';
import '../models/biomarker.dart';
import '../models/homeostatic_system.dart';
import 'database_service.dart';

class GameService {
  final DatabaseService _db = DatabaseService();
  
  GameSession? _currentSession;
  GameEvent? _currentEvent;
  List<Biomarker> _currentBiomarkers = [];
  Map<String, double> _currentBiomarkerValues = {};
  Map<String, int> _turnsInRange = {};
  List<GameCard> _availableCards = [];
  Timer? _gameTimer;
  
  // Getters
  GameSession? get currentSession => _currentSession;
  GameEvent? get currentEvent => _currentEvent;
  List<Biomarker> get currentBiomarkers => _currentBiomarkers;
  Map<String, double> get currentBiomarkerValues => _currentBiomarkerValues;

  Future<void> startNewGame(String eventId) async {
    try {
      // Carregar evento
      final events = await _db.getGameEvents();
      _currentEvent = events.firstWhere((e) => e.id == eventId);
      
      // Carregar biomarcadores do sistema
      final biomarkers = await _db.getBiomarkers();
      _currentBiomarkers = biomarkers
          .where((b) => b.homeostaticSystemId == _currentEvent!.homeostaticSystemId)
          .toList();
      
      // Inicializar valores dos biomarcadores
      _initializeBiomarkerValues();
      
      // Aplicar efeitos iniciais do evento
      _applyEventEffects();
      
      // Carregar cartas disponíveis
      await _loadAvailableCards();
      
      // Inicializar contadores de turnos na faixa normal
      _turnsInRange = {};
      for (final biomarker in _currentBiomarkers) {
        _turnsInRange[biomarker.id] = 0;
      }
      
      // Criar sessão de jogo
      _currentSession = GameSession(
        id: _generateId(),
        gameEventId: eventId,
        currentTurn: 1,
        score: 0,
        isCompleted: false,
        isSuccessful: false,
        timeElapsed: 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      // Iniciar timer se houver limite de tempo
      if (_currentEvent!.timeLimit != null) {
        _startGameTimer();
      }
      
    } catch (e) {
      throw Exception('Erro ao iniciar jogo: $e');
    }
  }

  void _initializeBiomarkerValues() {
    for (final biomarker in _currentBiomarkers) {
      _currentBiomarkerValues[biomarker.id] = biomarker.currentValue;
    }
  }

  void _applyEventEffects() {
    if (_currentEvent == null) return;
    
    // Aplicar efeitos iniciais do evento nos biomarcadores
    final initialEffects = _currentEvent!.calculateInitialEffects();
    
    for (final effect in initialEffects.entries) {
      final biomarkerId = effect.key;
      final changeValue = effect.value;
      
      if (_currentBiomarkerValues.containsKey(biomarkerId)) {
        final currentValue = _currentBiomarkerValues[biomarkerId]!;
        final newValue = currentValue + changeValue;
        _currentBiomarkerValues[biomarkerId] = newValue.clamp(0.0, 500.0);
      }
    }
  }

  Future<void> _loadAvailableCards() async {
    final allCards = await _db.getCards();
    
    // Filtrar cartas relevantes para o sistema atual
    _availableCards = allCards.where((card) {
      // Verificar se a carta tem efeitos no sistema atual
      return card.effects.keys.any((biomarkerId) {
        return _currentBiomarkers.any((b) => b.id == biomarkerId);
      });
    }).toList();
    
    // Embaralhar e limitar a 5 cartas por turno
    _availableCards.shuffle();
    _availableCards = _availableCards.take(5).toList();
  }

  List<GameCard> getPlayableCards() {
    return _availableCards;
  }

  Future<PlayCardResult> playCard(String cardId) async {
    try {
      final card = _availableCards.firstWhere((c) => c.id == cardId);
      
      // Aplicar efeitos da carta
      String message = 'Carta "${card.name}" jogada!';
      
      for (final effect in card.effects.entries) {
        final biomarkerId = effect.key;
        final cardEffect = effect.value;
        
        if (_currentBiomarkerValues.containsKey(biomarkerId)) {
          final currentValue = _currentBiomarkerValues[biomarkerId]!;
          final newValue = currentValue + cardEffect.change;
          _currentBiomarkerValues[biomarkerId] = newValue.clamp(0.0, 500.0);
          
          if (cardEffect.change != 0) {
            final biomarker = _currentBiomarkers.firstWhere((b) => b.id == biomarkerId);
            message += '\n${biomarker.name}: ${cardEffect.change > 0 ? '+' : ''}${cardEffect.change.toStringAsFixed(1)}';
          }
        }
      }
      
      // Remover carta da mão
      _availableCards.removeWhere((c) => c.id == cardId);
      
      // Adicionar pontos (usando pontos padrão se não definido na carta)
      final pointsEarned = 10; // Pontos padrão por carta jogada
      if (_currentSession != null) {
        _currentSession = _currentSession!.copyWith(
          score: _currentSession!.score + pointsEarned,
          updatedAt: DateTime.now(),
        );
      }
      
      // Verificar condições de vitória/derrota
      _checkGameConditions();
      
      return PlayCardResult(
        success: true,
        message: message,
        pointsEarned: pointsEarned,
      );
      
    } catch (e) {
      return PlayCardResult(
        success: false,
        message: 'Erro ao jogar carta: $e',
        pointsEarned: 0,
      );
    }
  }

  Future<void> nextTurn() async {
    if (_currentSession == null) return;
    
    // Avançar turno
    _currentSession = _currentSession!.copyWith(
      currentTurn: _currentSession!.currentTurn + 1,
      updatedAt: DateTime.now(),
    );
    
    // Atualizar contadores de turnos na faixa normal
    _updateTurnsInRange();
    
    // Recarregar cartas
    await _loadAvailableCards();
    
    // Aplicar efeitos passivos do tempo
    _applyPassiveEffects();
    
    // Verificar condições de fim de jogo
    _checkGameConditions();
  }

  void _updateTurnsInRange() {
    for (final biomarker in _currentBiomarkers) {
      final currentValue = _currentBiomarkerValues[biomarker.id] ?? biomarker.currentValue;
      final system = _getSystemForBiomarker(biomarker.homeostaticSystemId);
      
      if (system != null && system.isValueInNormalRange(currentValue)) {
        _turnsInRange[biomarker.id] = (_turnsInRange[biomarker.id] ?? 0) + 1;
      } else {
        _turnsInRange[biomarker.id] = 0;
      }
    }
  }

  void _applyPassiveEffects() {
    // Aplicar pequenas mudanças naturais nos biomarcadores
    final random = Random();
    
    for (final biomarkerId in _currentBiomarkerValues.keys) {
      final biomarker = _currentBiomarkers.firstWhere((b) => b.id == biomarkerId);
      final currentValue = _currentBiomarkerValues[biomarkerId]!;
      
      // Tendência natural de retorno ao valor alvo (homeostase)
      final targetValue = biomarker.targetValue;
      final difference = targetValue - currentValue;
      final naturalChange = difference * 0.1; // 10% de correção natural
      
      // Adicionar pequena variação aleatória
      final randomVariation = (random.nextDouble() - 0.5) * 2.0;
      
      final newValue = currentValue + naturalChange + randomVariation;
      _currentBiomarkerValues[biomarkerId] = newValue.clamp(0.0, 500.0);
    }
  }

  void _checkGameConditions() {
    if (_currentSession == null || _currentEvent == null) return;
    
    // Verificar condições de vitória usando o método do evento
    if (_currentEvent!.isSuccessful(_currentBiomarkerValues, _turnsInRange)) {
      _endGame(success: true);
      return;
    }
    
    // Verificar condições de derrota
    final maxTurns = _currentEvent!.duration;
    if (_currentSession!.currentTurn >= maxTurns) {
      _endGame(success: false);
      return;
    }
    
    // Verificar se algum biomarcador está em estado crítico
    for (final biomarker in _currentBiomarkers) {
      final currentValue = _currentBiomarkerValues[biomarker.id] ?? biomarker.currentValue;
      if (currentValue <= 0 || currentValue >= 500) {
        _endGame(success: false);
        return;
      }
    }
  }

  void _endGame({required bool success}) {
    if (_currentSession == null) return;
    
    _gameTimer?.cancel();
    
    final finalScore = _currentEvent!.calculateScore(_currentSession!.timeElapsed, success, 0);
    
    _currentSession = _currentSession!.copyWith(
      isCompleted: true,
      isSuccessful: success,
      finalScore: finalScore,
      completedAt: DateTime.now(),
      updatedAt: DateTime.now(),
      status: GameSessionStatus.completed,
    );
  }

  HomeostaticSystem? _getSystemForBiomarker(String systemId) {
    switch (systemId) {
      case 'glicemia':
        return const HomeostaticSystem(
          id: 'glicemia',
          name: 'Glicemia',
          minValue: 0.0,
          maxValue: 400.0,
          normalMin: 70.0,
          normalMax: 100.0,
          unit: 'mg/dL',
        );
      case 'ph_sanguineo':
        return const HomeostaticSystem(
          id: 'ph_sanguineo',
          name: 'pH Sanguíneo',
          minValue: 6.8,
          maxValue: 7.8,
          normalMin: 7.35,
          normalMax: 7.45,
          unit: 'pH',
        );
      case 'temperatura':
        return const HomeostaticSystem(
          id: 'temperatura',
          name: 'Temperatura Corporal',
          minValue: 32.0,
          maxValue: 42.0,
          normalMin: 36.1,
          normalMax: 37.2,
          unit: '°C',
        );
      default:
        return null;
    }
  }

  void _startGameTimer() {
    if (_currentEvent?.timeLimit == null) return;
    
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSession != null && !_currentSession!.isCompleted) {
        _currentSession = _currentSession!.copyWith(
          timeElapsed: _currentSession!.timeElapsed + 1,
          updatedAt: DateTime.now(),
        );
        
        if (_currentSession!.timeElapsed >= _currentEvent!.timeLimit!) {
          _endGame(success: false);
        }
      }
    });
  }

  GameStats getCurrentGameStats() {
    if (_currentSession == null || _currentEvent == null) {
      return GameStats(
        currentScore: 0,
        currentTurn: 1,
        maxTurns: 10,
        elapsedDuration: Duration.zero,
        progressPercentage: 0.0,
      );
    }
    
    final elapsed = Duration(seconds: _currentSession!.timeElapsed);
    final progressPercentage = (_currentSession!.currentTurn / _currentEvent!.duration) * 100;
    
    Duration? remainingTime;
    double? timeProgressPercentage;
    
    if (_currentEvent!.timeLimit != null) {
      final remaining = _currentEvent!.timeLimit! - _currentSession!.timeElapsed;
      remainingTime = Duration(seconds: remaining.clamp(0, _currentEvent!.timeLimit!));
      timeProgressPercentage = (_currentSession!.timeElapsed / _currentEvent!.timeLimit!) * 100;
    }
    
    return GameStats(
      currentScore: _currentSession!.score,
      currentTurn: _currentSession!.currentTurn,
      maxTurns: _currentEvent!.duration,
      elapsedDuration: elapsed,
      remainingTime: remainingTime,
      progressPercentage: progressPercentage.clamp(0.0, 100.0),
      timeProgressPercentage: timeProgressPercentage?.clamp(0.0, 100.0),
    );
  }

  void pauseGame() {
    _gameTimer?.cancel();
    if (_currentSession != null) {
      _currentSession = _currentSession!.copyWith(
        status: GameSessionStatus.paused,
        updatedAt: DateTime.now(),
      );
    }
  }

  void abandonGame() {
    _gameTimer?.cancel();
    if (_currentSession != null) {
      _currentSession = _currentSession!.copyWith(
        isCompleted: true,
        isSuccessful: false,
        completedAt: DateTime.now(),
        updatedAt: DateTime.now(),
        status: GameSessionStatus.abandoned,
      );
    }
  }

  void dispose() {
    _gameTimer?.cancel();
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}

class PlayCardResult {
  final bool success;
  final String message;
  final int pointsEarned;

  PlayCardResult({
    required this.success,
    required this.message,
    required this.pointsEarned,
  });
}

class GameStats {
  final int currentScore;
  final int currentTurn;
  final int maxTurns;
  final Duration elapsedDuration;
  final Duration? remainingTime;
  final double progressPercentage;
  final double? timeProgressPercentage;

  GameStats({
    required this.currentScore,
    required this.currentTurn,
    required this.maxTurns,
    required this.elapsedDuration,
    this.remainingTime,
    required this.progressPercentage,
    this.timeProgressPercentage,
  });
}

