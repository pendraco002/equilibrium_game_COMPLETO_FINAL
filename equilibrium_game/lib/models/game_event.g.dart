// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventEffect _$EventEffectFromJson(Map<String, dynamic> json) => EventEffect(
      change: (json['change'] as num).toDouble(),
      immediate: json['immediate'] as bool? ?? true,
    );

Map<String, dynamic> _$EventEffectToJson(EventEffect instance) =>
    <String, dynamic>{
      'change': instance.change,
      'immediate': instance.immediate,
    };

SuccessCondition _$SuccessConditionFromJson(Map<String, dynamic> json) =>
    SuccessCondition(
      targetRange: (json['targetRange'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      maintainTurns: (json['maintainTurns'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SuccessConditionToJson(SuccessCondition instance) =>
    <String, dynamic>{
      'targetRange': instance.targetRange,
      'maintainTurns': instance.maintainTurns,
    };

GameEvent _$GameEventFromJson(Map<String, dynamic> json) => GameEvent(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      severity: (json['severity'] as num?)?.toInt() ?? 1,
      homeostaticSystemId: json['homeostaticSystemId'] as String,
      initialEffects: (json['initialEffects'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, EventEffect.fromJson(e as Map<String, dynamic>)),
      ),
      duration: (json['duration'] as num?)?.toInt() ?? 5,
      successConditions:
          (json['successConditions'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, SuccessCondition.fromJson(e as Map<String, dynamic>)),
      ),
      timeLimit: (json['timeLimit'] as num?)?.toInt(),
      basePoints: (json['basePoints'] as num?)?.toInt() ?? 100,
      bonusMultiplier: (json['bonusMultiplier'] as num?)?.toDouble() ?? 1.0,
      learningObjectives: (json['learningObjectives'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      relatedConcepts: (json['relatedConcepts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$GameEventToJson(GameEvent instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'severity': instance.severity,
      'homeostaticSystemId': instance.homeostaticSystemId,
      'initialEffects': instance.initialEffects,
      'duration': instance.duration,
      'successConditions': instance.successConditions,
      'timeLimit': instance.timeLimit,
      'basePoints': instance.basePoints,
      'bonusMultiplier': instance.bonusMultiplier,
      'learningObjectives': instance.learningObjectives,
      'relatedConcepts': instance.relatedConcepts,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
