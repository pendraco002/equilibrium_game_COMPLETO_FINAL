// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homeostatic_system.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeostaticSystem _$HomeostaticSystemFromJson(Map<String, dynamic> json) =>
    HomeostaticSystem(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      icon: json['icon'] as String?,
      minValue: (json['minValue'] as num).toDouble(),
      maxValue: (json['maxValue'] as num).toDouble(),
      normalMin: (json['normalMin'] as num).toDouble(),
      normalMax: (json['normalMax'] as num).toDouble(),
      unit: json['unit'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      order: (json['order'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$HomeostaticSystemToJson(HomeostaticSystem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'icon': instance.icon,
      'minValue': instance.minValue,
      'maxValue': instance.maxValue,
      'normalMin': instance.normalMin,
      'normalMax': instance.normalMax,
      'unit': instance.unit,
      'isActive': instance.isActive,
      'order': instance.order,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
