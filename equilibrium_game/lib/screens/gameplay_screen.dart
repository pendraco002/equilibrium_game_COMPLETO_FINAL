import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/game_service.dart';
import '../models/card.dart';
import '../widgets/biomarker_dashboard.dart';
import '../widgets/card_hand.dart';
import '../widgets/game_stats_bar.dart';
import 'game_result_screen.dart';

class GameplayScreen extends StatefulWidget {
  final String eventId;

  const GameplayScreen({
    super.key,
    required this.eventId,
  });

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen>
    with TickerProviderStateMixin {
  final GameService _gameService = GameService();
  late AnimationController _dashboardController;
  late AnimationController _cardController;
  late Animation<double> _dashboardAnimation;
  late Animation<Offset> _cardAnimation;

  bool _isLoading = true;
  String? _errorMessage;
  String? _feedbackMessage;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startGame();
  }

  void _setupAnimations() {
    _dashboardController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _cardController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _dashboardAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _dashboardController,
      curve: Curves.easeOutCubic,
    ));

    _cardAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _cardController,
      curve: Curves.easeOutCubic,
    ));
  }

  Future<void> _startGame() async {
    try {
      await _gameService.startNewGame(widget.eventId);
      setState(() {
        _isLoading = false;
      });
      _startAnimations();
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
    }
  }

  void _startAnimations() async {
    await _dashboardController.forward();
    await _cardController.forward();
  }

  @override
  void dispose() {
    _dashboardController.dispose();
    _cardController.dispose();
    _gameService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildLoadingScreen();
    }

    if (_errorMessage != null) {
      return _buildErrorScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _gameService.currentEvent?.name ?? 'Jogo',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.pause),
            onPressed: _pauseGame,
          ),
        ],
      ),
      body: Column(
        children: [
          // Barra de estatísticas
          GameStatsBar(
            stats: _gameService.getCurrentGameStats(),
          ),
          // Dashboard de biomarcadores
          Expanded(
            flex: 2,
            child: AnimatedBuilder(
              animation: _dashboardAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _dashboardAnimation.value,
                  child: Transform.scale(
                    scale: 0.8 + (0.2 * _dashboardAnimation.value),
                    child: BiomarkerDashboard(
                      biomarkers: _gameService.currentBiomarkers,
                      currentValues: _gameService.currentBiomarkerValues,
                      systems: const [], // Será implementado
                    ),
                  ),
                );
              },
            ),
          ),
          // Área de feedback
          if (_feedbackMessage != null) _buildFeedbackArea(),
          // Mão de cartas
          Expanded(
            flex: 1,
            child: SlideTransition(
              position: _cardAnimation,
              child: CardHand(
                cards: _gameService.getPlayableCards(),
                onCardPlayed: _playCard,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _nextTurn,
        backgroundColor: const Color(0xFF4CAF50),
        child: const Icon(Icons.skip_next),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E88E5),
              Color(0xFF1565C0),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 24),
              Text(
                'Preparando o desafio...',
                style: GoogleFonts.roboto(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red[400],
              ),
              const SizedBox(height: 24),
              Text(
                'Erro ao carregar o jogo',
                style: GoogleFonts.roboto(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF263238),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                _errorMessage ?? 'Erro desconhecido',
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: const Color(0xFF546E7A),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E88E5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Voltar',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeedbackArea() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.blue,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _feedbackMessage!,
              style: GoogleFonts.roboto(
                fontSize: 14,
                color: Colors.blue[800],
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18),
            color: Colors.blue,
            onPressed: () {
              setState(() {
                _feedbackMessage = null;
              });
            },
          ),
        ],
      ),
    );
  }

  Future<void> _playCard(GameCard card) async {
    try {
      final result = await _gameService.playCard(card.id);
      
      setState(() {
        _feedbackMessage = result.message;
      });

      if (result.success) {
        // Verificar se o jogo foi concluído
        final session = _gameService.currentSession;
        if (session != null && session.isFinished) {
          _navigateToResults();
        }
      }

      // Limpar feedback após alguns segundos
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _feedbackMessage = null;
          });
        }
      });
    } catch (e) {
      setState(() {
        _feedbackMessage = 'Erro ao jogar carta: $e';
      });
    }
  }

  Future<void> _nextTurn() async {
    try {
      await _gameService.nextTurn();
      setState(() {
        _feedbackMessage = 'Turno avançado!';
      });

      // Verificar se o jogo foi concluído
      final session = _gameService.currentSession;
      if (session != null && session.isFinished) {
        _navigateToResults();
      }
    } catch (e) {
      setState(() {
        _feedbackMessage = 'Erro ao avançar turno: $e';
      });
    }
  }

  void _pauseGame() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Pausar Jogo',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Deseja pausar o jogo atual?',
          style: GoogleFonts.roboto(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Continuar',
              style: GoogleFonts.roboto(
                color: const Color(0xFF1E88E5),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _gameService.pauseGame();
              Navigator.of(context).pop();
            },
            child: Text(
              'Pausar',
              style: GoogleFonts.roboto(
                color: Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _gameService.abandonGame();
              Navigator.of(context).pop();
            },
            child: Text(
              'Abandonar',
              style: GoogleFonts.roboto(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToResults() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GameResultScreen(
          session: _gameService.currentSession!,
          event: _gameService.currentEvent!,
        ),
      ),
    );
  }
}

