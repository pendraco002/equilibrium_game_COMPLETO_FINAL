import 'package:json_annotation/json_annotation.dart';

part 'homeostatic_system.g.dart';

@JsonSerializable()
class HomeostaticSystem {
  final String id;
  final String name;
  final String? description;
  final String? icon;
  final double minValue;
  final double maxValue;
  final double normalMin;
  final double normalMax;
  final String? unit;
  final bool isActive;
  final int order;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HomeostaticSystem({
    required this.id,
    required this.name,
    this.description,
    this.icon,
    required this.minValue,
    required this.maxValue,
    required this.normalMin,
    required this.normalMax,
    this.unit,
    this.isActive = true,
    this.order = 0,
    this.createdAt,
    this.updatedAt,
  });

  factory HomeostaticSystem.fromJson(Map<String, dynamic> json) =>
      _$HomeostaticSystemFromJson(json);

  Map<String, dynamic> toJson() => _$HomeostaticSystemToJson(this);

  bool isValueInNormalRange(double value) {
    return value >= normalMin && value <= normalMax;
  }

  bool isValueInValidRange(double value) {
    return value >= minValue && value <= maxValue;
  }

  double getPercentageInRange(double value) {
    if (value < minValue) return 0.0;
    if (value > maxValue) return 100.0;
    return ((value - minValue) / (maxValue - minValue)) * 100.0;
  }

  HomeostaticSystem copyWith({
    String? id,
    String? name,
    String? description,
    String? icon,
    double? minValue,
    double? maxValue,
    double? normalMin,
    double? normalMax,
    String? unit,
    bool? isActive,
    int? order,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HomeostaticSystem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      normalMin: normalMin ?? this.normalMin,
      normalMax: normalMax ?? this.normalMax,
      unit: unit ?? this.unit,
      isActive: isActive ?? this.isActive,
      order: order ?? this.order,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomeostaticSystem &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'HomeostaticSystem(id: $id, name: $name)';
}

