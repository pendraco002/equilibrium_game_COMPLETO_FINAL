import 'package:json_annotation/json_annotation.dart';

part 'game_event.g.dart';

@JsonSerializable()
class EventEffect {
  final double change;
  final bool immediate;

  const EventEffect({
    required this.change,
    this.immediate = true,
  });

  factory EventEffect.fromJson(Map<String, dynamic> json) =>
      _$EventEffectFromJson(json);

  Map<String, dynamic> toJson() => _$EventEffectToJson(this);
}

@JsonSerializable()
class SuccessCondition {
  final List<double>? targetRange;
  final int? maintainTurns;

  const SuccessCondition({
    this.targetRange,
    this.maintainTurns,
  });

  factory SuccessCondition.fromJson(Map<String, dynamic> json) =>
      _$SuccessConditionFromJson(json);

  Map<String, dynamic> toJson() => _$SuccessConditionToJson(this);

  bool isMetBy(double value, int turnsInRange) {
    if (targetRange != null && targetRange!.length >= 2) {
      final min = targetRange![0];
      final max = targetRange![1];
      if (value < min || value > max) return false;
    }

    if (maintainTurns != null && turnsInRange < maintainTurns!) {
      return false;
    }

    return true;
  }
}

@JsonSerializable()
class GameEvent {
  final String id;
  final String name;
  final String description;
  final int severity;
  final String homeostaticSystemId;
  final Map<String, EventEffect> initialEffects;
  final int duration;
  final Map<String, SuccessCondition> successConditions;
  final int? timeLimit;
  final int basePoints;
  final double bonusMultiplier;
  final List<String> learningObjectives;
  final List<String> relatedConcepts;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const GameEvent({
    required this.id,
    required this.name,
    required this.description,
    this.severity = 1,
    required this.homeostaticSystemId,
    required this.initialEffects,
    this.duration = 5,
    required this.successConditions,
    this.timeLimit,
    this.basePoints = 100,
    this.bonusMultiplier = 1.0,
    this.learningObjectives = const [],
    this.relatedConcepts = const [],
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
  });

  factory GameEvent.fromJson(Map<String, dynamic> json) =>
      _$GameEventFromJson(json);

  Map<String, dynamic> toJson() => _$GameEventToJson(this);

  Map<String, double> calculateInitialEffects() {
    final result = <String, double>{};
    for (final entry in initialEffects.entries) {
      if (entry.value.immediate) {
        result[entry.key] = entry.value.change;
      }
    }
    return result;
  }

  bool isSuccessful(Map<String, double> currentValues, Map<String, int> turnsInRange) {
    for (final entry in successConditions.entries) {
      final biomarkerId = entry.key;
      final condition = entry.value;
      final currentValue = currentValues[biomarkerId];
      final turns = turnsInRange[biomarkerId] ?? 0;

      if (currentValue == null) return false;
      if (!condition.isMetBy(currentValue, turns)) return false;
    }
    return true;
  }

  int calculateScore(int timeElapsed, bool isSuccessful, int bonusActions) {
    if (!isSuccessful) return 0;

    double score = basePoints.toDouble();
    
    // Bonus por tempo restante
    if (timeLimit != null && timeElapsed < timeLimit!) {
      final timeBonus = ((timeLimit! - timeElapsed) / timeLimit!) * 0.5;
      score *= (1.0 + timeBonus);
    }

    // Bonus por ações eficientes
    score *= (1.0 + (bonusActions * 0.1));

    // Multiplicador de dificuldade
    score *= bonusMultiplier;

    return score.round();
  }

  String getDifficultyText() {
    switch (severity) {
      case 1:
        return 'Muito Fácil';
      case 2:
        return 'Fácil';
      case 3:
        return 'Médio';
      case 4:
        return 'Difícil';
      case 5:
        return 'Muito Difícil';
      default:
        return 'Desconhecido';
    }
  }

  GameEvent copyWith({
    String? id,
    String? name,
    String? description,
    int? severity,
    String? homeostaticSystemId,
    Map<String, EventEffect>? initialEffects,
    int? duration,
    Map<String, SuccessCondition>? successConditions,
    int? timeLimit,
    int? basePoints,
    double? bonusMultiplier,
    List<String>? learningObjectives,
    List<String>? relatedConcepts,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameEvent(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      homeostaticSystemId: homeostaticSystemId ?? this.homeostaticSystemId,
      initialEffects: initialEffects ?? this.initialEffects,
      duration: duration ?? this.duration,
      successConditions: successConditions ?? this.successConditions,
      timeLimit: timeLimit ?? this.timeLimit,
      basePoints: basePoints ?? this.basePoints,
      bonusMultiplier: bonusMultiplier ?? this.bonusMultiplier,
      learningObjectives: learningObjectives ?? this.learningObjectives,
      relatedConcepts: relatedConcepts ?? this.relatedConcepts,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameEvent && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'GameEvent(id: $id, name: $name, severity: $severity)';
}

