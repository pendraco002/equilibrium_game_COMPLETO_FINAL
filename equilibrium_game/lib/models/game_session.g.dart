// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameAction _$GameActionFromJson(Map<String, dynamic> json) => GameAction(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      cardId: json['cardId'] as String,
      turnNumber: (json['turnNumber'] as num).toInt(),
      actionOrder: (json['actionOrder'] as num).toInt(),
      isSuccessful: json['isSuccessful'] as bool? ?? false,
      pointsEarned: (json['pointsEarned'] as num?)?.toInt() ?? 0,
      effectsApplied: (json['effectsApplied'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$GameActionToJson(GameAction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sessionId': instance.sessionId,
      'cardId': instance.cardId,
      'turnNumber': instance.turnNumber,
      'actionOrder': instance.actionOrder,
      'isSuccessful': instance.isSuccessful,
      'pointsEarned': instance.pointsEarned,
      'effectsApplied': instance.effectsApplied,
      'timestamp': instance.timestamp.toIso8601String(),
    };

SessionBiomarker _$SessionBiomarkerFromJson(Map<String, dynamic> json) =>
    SessionBiomarker(
      id: json['id'] as String,
      sessionId: json['sessionId'] as String,
      biomarkerId: json['biomarkerId'] as String,
      systemId: json['systemId'] as String,
      turnNumber: (json['turnNumber'] as num).toInt(),
      currentValue: (json['currentValue'] as num).toDouble(),
      targetValue: (json['targetValue'] as num).toDouble(),
      isStable: json['isStable'] as bool? ?? false,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$SessionBiomarkerToJson(SessionBiomarker instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sessionId': instance.sessionId,
      'biomarkerId': instance.biomarkerId,
      'systemId': instance.systemId,
      'turnNumber': instance.turnNumber,
      'currentValue': instance.currentValue,
      'targetValue': instance.targetValue,
      'isStable': instance.isStable,
      'timestamp': instance.timestamp.toIso8601String(),
    };

GameSession _$GameSessionFromJson(Map<String, dynamic> json) => GameSession(
      id: json['id'] as String,
      playerId: json['playerId'] as String?,
      gameEventId: json['gameEventId'] as String,
      status: $enumDecodeNullable(_$GameSessionStatusEnumMap, json['status']) ??
          GameSessionStatus.active,
      currentTurn: (json['currentTurn'] as num?)?.toInt() ?? 1,
      score: (json['score'] as num?)?.toInt() ?? 0,
      timeElapsed: (json['timeElapsed'] as num?)?.toInt() ?? 0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      isSuccessful: json['isSuccessful'] as bool? ?? false,
      finalScore: (json['finalScore'] as num?)?.toInt(),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      sessionData: json['sessionData'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$GameSessionToJson(GameSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'playerId': instance.playerId,
      'gameEventId': instance.gameEventId,
      'status': _$GameSessionStatusEnumMap[instance.status]!,
      'currentTurn': instance.currentTurn,
      'score': instance.score,
      'timeElapsed': instance.timeElapsed,
      'isCompleted': instance.isCompleted,
      'isSuccessful': instance.isSuccessful,
      'finalScore': instance.finalScore,
      'completedAt': instance.completedAt?.toIso8601String(),
      'sessionData': instance.sessionData,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$GameSessionStatusEnumMap = {
  GameSessionStatus.active: 'ACTIVE',
  GameSessionStatus.paused: 'PAUSED',
  GameSessionStatus.completed: 'COMPLETED',
  GameSessionStatus.abandoned: 'ABANDONED',
};
