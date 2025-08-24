// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'biomarker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Biomarker _$BiomarkerFromJson(Map<String, dynamic> json) => Biomarker(
      id: json['id'] as String,
      name: json['name'] as String,
      homeostaticSystemId: json['homeostaticSystemId'] as String,
      currentValue: (json['currentValue'] as num).toDouble(),
      targetValue: (json['targetValue'] as num).toDouble(),
      isMainIndicator: json['isMainIndicator'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$BiomarkerToJson(Biomarker instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'homeostaticSystemId': instance.homeostaticSystemId,
      'currentValue': instance.currentValue,
      'targetValue': instance.targetValue,
      'isMainIndicator': instance.isMainIndicator,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
