import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/homeostatic_system.dart';
import '../models/biomarker.dart';
import '../models/card.dart';
import '../models/game_event.dart';
import '../models/game_session.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'equilibrium.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onOpen: _onOpen,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Criar tabelas
    await _createTables(db);
    
    // Popular com dados iniciais
    await _seedDatabase(db);
  }

  Future<void> _onOpen(Database db) async {
    // Configurações adicionais se necessário
  }

  Future<void> _createTables(Database db) async {
    // Tabela de sistemas homeostáticos
    await db.execute('''
      CREATE TABLE homeostatic_systems (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        icon TEXT,
        min_value REAL NOT NULL,
        max_value REAL NOT NULL,
        normal_min REAL NOT NULL,
        normal_max REAL NOT NULL,
        unit TEXT,
        is_active INTEGER NOT NULL DEFAULT 1,
        order_index INTEGER NOT NULL DEFAULT 0,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Tabela de biomarcadores
    await db.execute('''
      CREATE TABLE biomarkers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        homeostatic_system_id TEXT NOT NULL,
        current_value REAL NOT NULL,
        target_value REAL NOT NULL,
        is_main_indicator INTEGER NOT NULL DEFAULT 1,
        created_at TEXT,
        updated_at TEXT,
        FOREIGN KEY (homeostatic_system_id) REFERENCES homeostatic_systems (id)
      )
    ''');

    // Tabela de cartas
    await db.execute('''
      CREATE TABLE cards (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        rarity TEXT NOT NULL DEFAULT 'COMMON',
        description TEXT NOT NULL,
        flavor_text TEXT,
        image_url TEXT,
        icon_url TEXT,
        color TEXT,
        energy_cost INTEGER NOT NULL DEFAULT 0,
        cooldown INTEGER NOT NULL DEFAULT 0,
        is_playable INTEGER NOT NULL DEFAULT 1,
        effects TEXT NOT NULL,
        conditions TEXT,
        category TEXT,
        tags TEXT,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Tabela de eventos
    await db.execute('''
      CREATE TABLE game_events (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        severity INTEGER NOT NULL DEFAULT 1,
        homeostatic_system_id TEXT NOT NULL,
        initial_effects TEXT NOT NULL,
        duration INTEGER NOT NULL DEFAULT 5,
        success_conditions TEXT NOT NULL,
        time_limit INTEGER,
        base_points INTEGER NOT NULL DEFAULT 100,
        bonus_multiplier REAL NOT NULL DEFAULT 1.0,
        learning_objectives TEXT,
        related_concepts TEXT,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT,
        updated_at TEXT,
        FOREIGN KEY (homeostatic_system_id) REFERENCES homeostatic_systems (id)
      )
    ''');

    // Tabela de sessões
    await db.execute('''
      CREATE TABLE game_sessions (
        id TEXT PRIMARY KEY,
        player_id TEXT,
        game_event_id TEXT NOT NULL,
        status TEXT NOT NULL DEFAULT 'ACTIVE',
        current_turn INTEGER NOT NULL DEFAULT 1,
        score INTEGER NOT NULL DEFAULT 0,
        time_elapsed INTEGER NOT NULL DEFAULT 0,
        is_completed INTEGER NOT NULL DEFAULT 0,
        is_successful INTEGER NOT NULL DEFAULT 0,
        final_score INTEGER,
        completed_at TEXT,
        session_data TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        FOREIGN KEY (game_event_id) REFERENCES game_events (id)
      )
    ''');

    // Tabela de ações
    await db.execute('''
      CREATE TABLE game_actions (
        id TEXT PRIMARY KEY,
        session_id TEXT NOT NULL,
        card_id TEXT NOT NULL,
        turn_number INTEGER NOT NULL,
        action_order INTEGER NOT NULL,
        is_successful INTEGER NOT NULL DEFAULT 0,
        points_earned INTEGER NOT NULL DEFAULT 0,
        effects_applied TEXT NOT NULL,
        timestamp TEXT NOT NULL,
        FOREIGN KEY (session_id) REFERENCES game_sessions (id),
        FOREIGN KEY (card_id) REFERENCES cards (id)
      )
    ''');

    // Tabela de biomarcadores da sessão
    await db.execute('''
      CREATE TABLE session_biomarkers (
        id TEXT PRIMARY KEY,
        session_id TEXT NOT NULL,
        biomarker_id TEXT NOT NULL,
        system_id TEXT NOT NULL,
        turn_number INTEGER NOT NULL,
        current_value REAL NOT NULL,
        target_value REAL NOT NULL,
        is_stable INTEGER NOT NULL DEFAULT 0,
        timestamp TEXT NOT NULL,
        FOREIGN KEY (session_id) REFERENCES game_sessions (id),
        FOREIGN KEY (biomarker_id) REFERENCES biomarkers (id),
        FOREIGN KEY (system_id) REFERENCES homeostatic_systems (id),
        UNIQUE(session_id, biomarker_id, turn_number)
      )
    ''');
  }

  Future<void> _seedDatabase(Database db) async {
    try {
      // Carregar sistemas homeostáticos
      final systemsJson = await rootBundle.loadString('assets/data/homeostatic_systems.json');
      final systemsList = json.decode(systemsJson) as List;
      
      for (final systemData in systemsList) {
        await db.insert('homeostatic_systems', {
          'id': systemData['id'],
          'name': systemData['name'],
          'description': systemData['description'],
          'icon': systemData['icon'],
          'min_value': systemData['minValue'],
          'max_value': systemData['maxValue'],
          'normal_min': systemData['normalMin'],
          'normal_max': systemData['normalMax'],
          'unit': systemData['unit'],
          'is_active': systemData['isActive'] ? 1 : 0,
          'order_index': systemData['order'],
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      // Carregar biomarcadores
      final biomarkersJson = await rootBundle.loadString('assets/data/biomarkers.json');
      final biomarkersList = json.decode(biomarkersJson) as List;
      
      for (final biomarkerData in biomarkersList) {
        await db.insert('biomarkers', {
          'id': biomarkerData['id'],
          'name': biomarkerData['name'],
          'homeostatic_system_id': biomarkerData['homeostaticSystemId'],
          'current_value': biomarkerData['currentValue'],
          'target_value': biomarkerData['targetValue'],
          'is_main_indicator': biomarkerData['isMainIndicator'] ? 1 : 0,
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      // Carregar cartas
      final cardsJson = await rootBundle.loadString('assets/data/cards.json');
      final cardsList = json.decode(cardsJson) as List;
      
      for (final cardData in cardsList) {
        await db.insert('cards', {
          'id': cardData['id'],
          'name': cardData['name'],
          'type': cardData['type'],
          'rarity': cardData['rarity'],
          'description': cardData['description'],
          'flavor_text': cardData['flavorText'],
          'image_url': cardData['imageUrl'],
          'icon_url': cardData['iconUrl'],
          'color': cardData['color'],
          'energy_cost': cardData['energyCost'],
          'cooldown': cardData['cooldown'],
          'is_playable': cardData['isPlayable'] ? 1 : 0,
          'effects': json.encode(cardData['effects']),
          'conditions': cardData['conditions'] != null ? json.encode(cardData['conditions']) : null,
          'category': cardData['category'],
          'tags': json.encode(cardData['tags']),
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

      // Carregar eventos
      final eventsJson = await rootBundle.loadString('assets/data/game_events.json');
      final eventsList = json.decode(eventsJson) as List;
      
      for (final eventData in eventsList) {
        await db.insert('game_events', {
          'id': eventData['id'],
          'name': eventData['name'],
          'description': eventData['description'],
          'severity': eventData['severity'],
          'homeostatic_system_id': eventData['homeostaticSystemId'],
          'initial_effects': json.encode(eventData['initialEffects']),
          'duration': eventData['duration'],
          'success_conditions': json.encode(eventData['successConditions']),
          'time_limit': eventData['timeLimit'],
          'base_points': eventData['basePoints'],
          'bonus_multiplier': eventData['bonusMultiplier'],
          'learning_objectives': json.encode(eventData['learningObjectives']),
          'related_concepts': json.encode(eventData['relatedConcepts']),
          'is_active': eventData['isActive'] ? 1 : 0,
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });
      }

    } catch (e) {
      debugPrint('Erro ao popular banco de dados: $e');
    }
  }

  // Métodos para sistemas homeostáticos
  Future<List<HomeostaticSystem>> getHomeostaticSystems() async {
    final db = await database;
    final maps = await db.query('homeostatic_systems', 
        where: 'is_active = ?', 
        whereArgs: [1],
        orderBy: 'order_index ASC');
    
    return maps.map((map) => HomeostaticSystem(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String?,
      icon: map['icon'] as String?,
      minValue: map['min_value'] as double,
      maxValue: map['max_value'] as double,
      normalMin: map['normal_min'] as double,
      normalMax: map['normal_max'] as double,
      unit: map['unit'] as String?,
      isActive: map['is_active'] == 1,
      order: map['order_index'] as int,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    )).toList();
  }

  // Métodos para biomarcadores
  Future<List<Biomarker>> getBiomarkers() async {
    final db = await database;
    final maps = await db.query('biomarkers');
    
    return maps.map((map) => Biomarker(
      id: map['id'] as String,
      name: map['name'] as String,
      homeostaticSystemId: map['homeostatic_system_id'] as String,
      currentValue: map['current_value'] as double,
      targetValue: map['target_value'] as double,
      isMainIndicator: map['is_main_indicator'] == 1,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    )).toList();
  }

  Future<List<Biomarker>> getBiomarkersBySystem(String systemId) async {
    final db = await database;
    final maps = await db.query('biomarkers', 
        where: 'homeostatic_system_id = ?', 
        whereArgs: [systemId]);
    
    return maps.map((map) => Biomarker(
      id: map['id'] as String,
      name: map['name'] as String,
      homeostaticSystemId: map['homeostatic_system_id'] as String,
      currentValue: map['current_value'] as double,
      targetValue: map['target_value'] as double,
      isMainIndicator: map['is_main_indicator'] == 1,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    )).toList();
  }

  // Métodos para cartas
  Future<List<GameCard>> getCards() async {
    final db = await database;
    final maps = await db.query('cards', where: 'is_playable = ?', whereArgs: [1]);
    
    return maps.map((map) => _mapToGameCard(map)).toList();
  }

  Future<GameCard?> getCard(String id) async {
    final db = await database;
    final maps = await db.query('cards', where: 'id = ?', whereArgs: [id]);
    
    if (maps.isEmpty) return null;
    return _mapToGameCard(maps.first);
  }

  GameCard _mapToGameCard(Map<String, dynamic> map) {
    return GameCard(
      id: map['id'] as String,
      name: map['name'] as String,
      type: CardType.values.firstWhere((e) => e.toString().split('.').last.toUpperCase() == map['type']),
      rarity: CardRarity.values.firstWhere((e) => e.toString().split('.').last.toUpperCase() == map['rarity']),
      description: map['description'] as String,
      flavorText: map['flavor_text'] as String?,
      imageUrl: map['image_url'] as String?,
      iconUrl: map['icon_url'] as String?,
      color: map['color'] as String?,
      energyCost: map['energy_cost'] as int,
      cooldown: map['cooldown'] as int,
      isPlayable: map['is_playable'] == 1,
      effects: (json.decode(map['effects'] as String) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, CardEffect.fromJson(v as Map<String, dynamic>))),
      conditions: map['conditions'] != null 
          ? (json.decode(map['conditions'] as String) as Map<String, dynamic>)
              .map((k, v) => MapEntry(k, CardCondition.fromJson(v as Map<String, dynamic>)))
          : null,
      category: map['category'] as String?,
      tags: List<String>.from(json.decode(map['tags'] as String)),
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    );
  }

  // Métodos para eventos
  Future<List<GameEvent>> getGameEvents() async {
    final db = await database;
    final maps = await db.query('game_events', where: 'is_active = ?', whereArgs: [1]);
    
    return maps.map((map) => _mapToGameEvent(map)).toList();
  }

  Future<GameEvent?> getGameEvent(String id) async {
    final db = await database;
    final maps = await db.query('game_events', where: 'id = ?', whereArgs: [id]);
    
    if (maps.isEmpty) return null;
    return _mapToGameEvent(maps.first);
  }

  GameEvent _mapToGameEvent(Map<String, dynamic> map) {
    return GameEvent(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      severity: map['severity'] as int,
      homeostaticSystemId: map['homeostatic_system_id'] as String,
      initialEffects: (json.decode(map['initial_effects'] as String) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, EventEffect.fromJson(v as Map<String, dynamic>))),
      duration: map['duration'] as int,
      successConditions: (json.decode(map['success_conditions'] as String) as Map<String, dynamic>)
          .map((k, v) => MapEntry(k, SuccessCondition.fromJson(v as Map<String, dynamic>))),
      timeLimit: map['time_limit'] as int?,
      basePoints: map['base_points'] as int,
      bonusMultiplier: map['bonus_multiplier'] as double,
      learningObjectives: List<String>.from(json.decode(map['learning_objectives'] as String)),
      relatedConcepts: List<String>.from(json.decode(map['related_concepts'] as String)),
      isActive: map['is_active'] == 1,
      createdAt: map['created_at'] != null ? DateTime.parse(map['created_at'] as String) : null,
      updatedAt: map['updated_at'] != null ? DateTime.parse(map['updated_at'] as String) : null,
    );
  }

  // Métodos para sessões
  Future<String> createGameSession(String gameEventId, {String? playerId}) async {
    final db = await database;
    final session = GameSession.create(
      gameEventId: gameEventId,
      playerId: playerId,
    );

    await db.insert('game_sessions', {
      'id': session.id,
      'player_id': session.playerId,
      'game_event_id': session.gameEventId,
      'status': session.status.toString().split('.').last.toUpperCase(),
      'current_turn': session.currentTurn,
      'score': session.score,
      'time_elapsed': session.timeElapsed,
      'is_completed': session.isCompleted ? 1 : 0,
      'is_successful': session.isSuccessful ? 1 : 0,
      'final_score': session.finalScore,
      'completed_at': session.completedAt?.toIso8601String(),
      'session_data': session.sessionData != null ? json.encode(session.sessionData) : null,
      'created_at': session.createdAt.toIso8601String(),
      'updated_at': session.updatedAt.toIso8601String(),
    });

    return session.id;
  }

  Future<GameSession?> getGameSession(String id) async {
    final db = await database;
    final maps = await db.query('game_sessions', where: 'id = ?', whereArgs: [id]);
    
    if (maps.isEmpty) return null;
    return _mapToGameSession(maps.first);
  }

  Future<void> updateGameSession(GameSession session) async {
    final db = await database;
    await db.update('game_sessions', {
      'status': session.status.toString().split('.').last.toUpperCase(),
      'current_turn': session.currentTurn,
      'score': session.score,
      'time_elapsed': session.timeElapsed,
      'is_completed': session.isCompleted ? 1 : 0,
      'is_successful': session.isSuccessful ? 1 : 0,
      'final_score': session.finalScore,
      'completed_at': session.completedAt?.toIso8601String(),
      'session_data': session.sessionData != null ? json.encode(session.sessionData) : null,
      'updated_at': DateTime.now().toIso8601String(),
    }, where: 'id = ?', whereArgs: [session.id]);
  }

  GameSession _mapToGameSession(Map<String, dynamic> map) {
    return GameSession(
      id: map['id'] as String,
      playerId: map['player_id'] as String?,
      gameEventId: map['game_event_id'] as String,
      status: GameSessionStatus.values.firstWhere(
        (e) => e.toString().split('.').last.toUpperCase() == map['status']
      ),
      currentTurn: map['current_turn'] as int,
      score: map['score'] as int,
      timeElapsed: map['time_elapsed'] as int,
      isCompleted: map['is_completed'] == 1,
      isSuccessful: map['is_successful'] == 1,
      finalScore: map['final_score'] as int?,
      completedAt: map['completed_at'] != null ? DateTime.parse(map['completed_at'] as String) : null,
      sessionData: map['session_data'] != null ? json.decode(map['session_data'] as String) : null,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // Métodos para ações e biomarcadores de sessão
  Future<void> saveGameAction(GameAction action) async {
    final db = await database;
    await db.insert('game_actions', {
      'id': action.id,
      'session_id': action.sessionId,
      'card_id': action.cardId,
      'turn_number': action.turnNumber,
      'action_order': action.actionOrder,
      'is_successful': action.isSuccessful ? 1 : 0,
      'points_earned': action.pointsEarned,
      'effects_applied': json.encode(action.effectsApplied),
      'timestamp': action.timestamp.toIso8601String(),
    });
  }

  Future<void> saveSessionBiomarker(SessionBiomarker biomarker) async {
    final db = await database;
    await db.insert('session_biomarkers', {
      'id': biomarker.id,
      'session_id': biomarker.sessionId,
      'biomarker_id': biomarker.biomarkerId,
      'system_id': biomarker.systemId,
      'turn_number': biomarker.turnNumber,
      'current_value': biomarker.currentValue,
      'target_value': biomarker.targetValue,
      'is_stable': biomarker.isStable ? 1 : 0,
      'timestamp': biomarker.timestamp.toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<SessionBiomarker>> getSessionBiomarkers(String sessionId, int turnNumber) async {
    final db = await database;
    final maps = await db.query('session_biomarkers', 
        where: 'session_id = ? AND turn_number = ?', 
        whereArgs: [sessionId, turnNumber]);
    
    return maps.map((map) => SessionBiomarker(
      id: map['id'] as String,
      sessionId: map['session_id'] as String,
      biomarkerId: map['biomarker_id'] as String,
      systemId: map['system_id'] as String,
      turnNumber: map['turn_number'] as int,
      currentValue: map['current_value'] as double,
      targetValue: map['target_value'] as double,
      isStable: map['is_stable'] == 1,
      timestamp: DateTime.parse(map['timestamp'] as String),
    )).toList();
  }

  // Método para limpar banco de dados (útil para testes)
  Future<void> clearDatabase() async {
    final db = await database;
    await db.delete('session_biomarkers');
    await db.delete('game_actions');
    await db.delete('game_sessions');
  }

  // Fechar conexão
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

