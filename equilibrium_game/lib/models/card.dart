import 'package:json_annotation/json_annotation.dart';

part 'card.g.dart';

enum CardType {
  @JsonValue('ACTION')
  action,
  @JsonValue('EVENT')
  event,
  @JsonValue('ORGAN')
  organ,
  @JsonValue('HORMONE')
  hormone,
  @JsonValue('RESPONSE')
  response,
}

enum CardRarity {
  @JsonValue('COMMON')
  common,
  @JsonValue('UNCOMMON')
  uncommon,
  @JsonValue('RARE')
  rare,
  @JsonValue('EPIC')
  epic,
  @JsonValue('LEGENDARY')
  legendary,
}

@JsonSerializable()
class CardEffect {
  final double change;
  final int duration;

  const CardEffect({
    required this.change,
    required this.duration,
  });

  factory CardEffect.fromJson(Map<String, dynamic> json) =>
      _$CardEffectFromJson(json);

  Map<String, dynamic> toJson() => _$CardEffectToJson(this);
}

@JsonSerializable()
class CardCondition {
  final double? min;
  final double? max;

  const CardCondition({
    this.min,
    this.max,
  });

  factory CardCondition.fromJson(Map<String, dynamic> json) =>
      _$CardConditionFromJson(json);

  Map<String, dynamic> toJson() => _$CardConditionToJson(this);

  bool isMetBy(double value) {
    if (min != null && value < min!) return false;
    if (max != null && value > max!) return false;
    return true;
  }
}

@JsonSerializable()
class GameCard {
  final String id;
  final String name;
  final CardType type;
  final CardRarity rarity;
  final String description;
  final String? flavorText;
  final String? imageUrl;
  final String? iconUrl;
  final String? color;
  final int energyCost;
  final int cooldown;
  final bool isPlayable;
  final Map<String, CardEffect> effects;
  final Map<String, CardCondition>? conditions;
  final String? category;
  final List<String> tags;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const GameCard({
    required this.id,
    required this.name,
    required this.type,
    this.rarity = CardRarity.common,
    required this.description,
    this.flavorText,
    this.imageUrl,
    this.iconUrl,
    this.color,
    this.energyCost = 0,
    this.cooldown = 0,
    this.isPlayable = true,
    required this.effects,
    this.conditions,
    this.category,
    this.tags = const [],
    this.createdAt,
    this.updatedAt,
  });

  factory GameCard.fromJson(Map<String, dynamic> json) =>
      _$GameCardFromJson(json);

  Map<String, dynamic> toJson() => _$GameCardToJson(this);

  bool canBePlayedWith(Map<String, double> biomarkerValues) {
    if (!isPlayable) return false;
    if (conditions == null) return true;

    for (final entry in conditions!.entries) {
      final biomarkerId = entry.key;
      final condition = entry.value;
      final currentValue = biomarkerValues[biomarkerId];

      if (currentValue == null) return false;
      if (!condition.isMetBy(currentValue)) return false;
    }

    return true;
  }

  Map<String, double> calculateEffects() {
    final result = <String, double>{};
    for (final entry in effects.entries) {
      result[entry.key] = entry.value.change;
    }
    return result;
  }

  bool hasTag(String tag) {
    return tags.contains(tag.toLowerCase());
  }

  GameCard copyWith({
    String? id,
    String? name,
    CardType? type,
    CardRarity? rarity,
    String? description,
    String? flavorText,
    String? imageUrl,
    String? iconUrl,
    String? color,
    int? energyCost,
    int? cooldown,
    bool? isPlayable,
    Map<String, CardEffect>? effects,
    Map<String, CardCondition>? conditions,
    String? category,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GameCard(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      rarity: rarity ?? this.rarity,
      description: description ?? this.description,
      flavorText: flavorText ?? this.flavorText,
      imageUrl: imageUrl ?? this.imageUrl,
      iconUrl: iconUrl ?? this.iconUrl,
      color: color ?? this.color,
      energyCost: energyCost ?? this.energyCost,
      cooldown: cooldown ?? this.cooldown,
      isPlayable: isPlayable ?? this.isPlayable,
      effects: effects ?? this.effects,
      conditions: conditions ?? this.conditions,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameCard && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'GameCard(id: $id, name: $name, type: $type)';
}

