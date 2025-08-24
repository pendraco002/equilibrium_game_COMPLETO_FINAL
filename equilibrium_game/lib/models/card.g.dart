// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CardEffect _$CardEffectFromJson(Map<String, dynamic> json) => CardEffect(
      change: (json['change'] as num).toDouble(),
      duration: (json['duration'] as num).toInt(),
    );

Map<String, dynamic> _$CardEffectToJson(CardEffect instance) =>
    <String, dynamic>{
      'change': instance.change,
      'duration': instance.duration,
    };

CardCondition _$CardConditionFromJson(Map<String, dynamic> json) =>
    CardCondition(
      min: (json['min'] as num?)?.toDouble(),
      max: (json['max'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CardConditionToJson(CardCondition instance) =>
    <String, dynamic>{
      'min': instance.min,
      'max': instance.max,
    };

GameCard _$GameCardFromJson(Map<String, dynamic> json) => GameCard(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$CardTypeEnumMap, json['type']),
      rarity: $enumDecodeNullable(_$CardRarityEnumMap, json['rarity']) ??
          CardRarity.common,
      description: json['description'] as String,
      flavorText: json['flavorText'] as String?,
      imageUrl: json['imageUrl'] as String?,
      iconUrl: json['iconUrl'] as String?,
      color: json['color'] as String?,
      energyCost: (json['energyCost'] as num?)?.toInt() ?? 0,
      cooldown: (json['cooldown'] as num?)?.toInt() ?? 0,
      isPlayable: json['isPlayable'] as bool? ?? true,
      effects: (json['effects'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, CardEffect.fromJson(e as Map<String, dynamic>)),
      ),
      conditions: (json['conditions'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, CardCondition.fromJson(e as Map<String, dynamic>)),
      ),
      category: json['category'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$GameCardToJson(GameCard instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$CardTypeEnumMap[instance.type]!,
      'rarity': _$CardRarityEnumMap[instance.rarity]!,
      'description': instance.description,
      'flavorText': instance.flavorText,
      'imageUrl': instance.imageUrl,
      'iconUrl': instance.iconUrl,
      'color': instance.color,
      'energyCost': instance.energyCost,
      'cooldown': instance.cooldown,
      'isPlayable': instance.isPlayable,
      'effects': instance.effects,
      'conditions': instance.conditions,
      'category': instance.category,
      'tags': instance.tags,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$CardTypeEnumMap = {
  CardType.action: 'ACTION',
  CardType.event: 'EVENT',
  CardType.organ: 'ORGAN',
  CardType.hormone: 'HORMONE',
  CardType.response: 'RESPONSE',
};

const _$CardRarityEnumMap = {
  CardRarity.common: 'COMMON',
  CardRarity.uncommon: 'UNCOMMON',
  CardRarity.rare: 'RARE',
  CardRarity.epic: 'EPIC',
  CardRarity.legendary: 'LEGENDARY',
};
