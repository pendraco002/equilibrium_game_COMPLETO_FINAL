import 'package:json_annotation/json_annotation.dart';
import 'package:uuid/uuid.dart';

part 'game_session.g.dart';

enum GameSessionStatus {
  @JsonValue('ACTIVE')
  active,
  @JsonValue('PAUSED')
  paused,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('ABANDONED')
  abandoned,
}

@JsonSerializable()
class GameAction {
  final String id;
  final String sessionId;
  final String cardId;
  final int turnNumber;
  final int actionOrder;
  final bool isSuccessful;
  final int pointsEarned;
  final Map<String, double> effectsApplied;
  final DateTime timestamp;

  const GameAction({
    required this.id,
    required this.sessionId,
    required this.cardId,
    required this.turnNumber,
    required this.actionOrder,
    this.isSuccessful = false,
    this.pointsEarned = 0,
    required this.effectsApplied,
    required this.timestamp,
  });

  factory GameAction.fromJson(Map<String, dynamic> json) =>
      _$GameActionFromJson(json);

  Map<String, dynamic> toJson() => _$GameActionToJson(this);

  factory GameAction.create({
    required String sessionId,
    required String cardId,
    required int turnNumber,
    required int actionOrder,
    required bool isSuccessful,
    required int pointsEarned,
    required Map<String, double> effectsApplied,
  }) {
    return GameAction(
      id: const Uuid().v4(),
      sessionId: sessionId,
      cardId: cardId,
      turnNumber: turnNumber,
      actionOrder: actionOrder,
      isSuccessful: isSuccessful,
      pointsEarned: pointsEarned,
      effectsApplied: effectsApplied,
      timestamp: DateTime.now(),
    );
  }
}

@JsonSerializable()
class SessionBiomarker {
  final String id;
  final String sessionId;
  final String biomarkerId;
  final String systemId;
  final int turnNumber;
  final double currentValue;
  final double targetValue;
  final bool isStable;
  final DateTime timestamp;

  const SessionBiomarker({
    required this.id,
    required this.sessionId,
    required this.biomarkerId,
    required this.systemId,
    required this.turnNumber,
    required this.currentValue,
    required this.targetValue,
    this.isStable = false,
    required this.timestamp,
  });

  factory SessionBiomarker.fromJson(Map<String, dynamic> json) =>
      _$SessionBiomarkerFromJson(json);

  Map<String, dynamic> toJson() => _$SessionBiomarkerToJson(this);

  factory SessionBiomarker.create({
    required String sessionId,
    required String biomarkerId,
    required String systemId,
    required int turnNumber,
    required double currentValue,
    required double targetValue,
    bool isStable = false,
  }) {
    return SessionBiomarker(
      id: const Uuid().v4(),
      sessionId: sessionId,
      biomarkerId: biomarkerId,
      systemId: systemId,
      turnNumber: turnNumber,
      currentValue: currentValue,
      targetValue: targetValue,
      isStable: isStable,
      timestamp: DateTime.now(),
    );
  }

  double getDeviationFromTarget() {
    return currentValue - targetValue;
  }

  bool isInRange(double min, double max) {
    return currentValue >= min && currentValue <= max;
  }
}

@JsonSerializable()
class GameSession {
  final String id;
  final String? playerId;
  final String gameEventId;
  final GameSessionStatus status;
  final int currentTurn;
  final int score;
  final int timeElapsed;
  final bool isCompleted;
  final bool isSuccessful;
  final int? finalScore;
  final DateTime? completedAt;
  final Map<String, dynamic>? sessionData;
  final DateTime createdAt;
  final DateTime updatedAt;

  const GameSession({
    required this.id,
    this.playerId,
    required this.gameEventId,
    this.status = GameSessionStatus.active,
    this.currentTurn = 1,
    this.score = 0,
    this.timeElapsed = 0,
    this.isCompleted = false,
    this.isSuccessful = false,
    this.finalScore,
    this.completedAt,
    this.sessionData,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GameSession.fromJson(Map<String, dynamic> json) =>
      _$GameSessionFromJson(json);

  Map<String, dynamic> toJson() => _$GameSessionToJson(this);

  factory GameSession.create({
    String? playerId,
    required String gameEventId,
    Map<String, dynamic>? sessionData,
  }) {
    final now = DateTime.now();
    return GameSession(
      id: const Uuid().v4(),
      playerId: playerId,
      gameEventId: gameEventId,
      sessionData: sessionData,
      createdAt: now,
      updatedAt: now,
    );
  }

  GameSession copyWith({
    String? id,
    String? playerId,
    String? gameEventId,
    GameSessionStatus? status,
    int? currentTurn,
    int? score,
    int? timeElapsed,
    bool? isCompleted,
    bool? isSuccessful,
    int? finalScore,
    DateTime? completedAt,
    Map<String, dynamic>? sessionData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameSession(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      gameEventId: gameEventId ?? this.gameEventId,
      status: status ?? this.status,
      currentTurn: currentTurn ?? this.currentTurn,
      score: score ?? this.score,
      timeElapsed: timeElapsed ?? this.timeElapsed,
      isCompleted: isCompleted ?? this.isCompleted,
      isSuccessful: isSuccessful ?? this.isSuccessful,
      finalScore: finalScore ?? this.finalScore,
      completedAt: completedAt ?? this.completedAt,
      sessionData: sessionData ?? this.sessionData,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  bool get isActive => status == GameSessionStatus.active;
  bool get isPaused => status == GameSessionStatus.paused;
  bool get isFinished => status == GameSessionStatus.completed || status == GameSessionStatus.abandoned;

  Duration get elapsedDuration => Duration(seconds: timeElapsed);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameSession && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'GameSession(id: $id, status: $status, turn: $currentTurn)';
}

