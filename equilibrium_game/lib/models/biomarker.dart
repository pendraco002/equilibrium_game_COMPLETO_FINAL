import 'package:json_annotation/json_annotation.dart';

part 'biomarker.g.dart';

@JsonSerializable()
class Biomarker {
  final String id;
  final String name;
  final String homeostaticSystemId;
  final double currentValue;
  final double targetValue;
  final bool isMainIndicator;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Biomarker({
    required this.id,
    required this.name,
    required this.homeostaticSystemId,
    required this.currentValue,
    required this.targetValue,
    this.isMainIndicator = true,
    this.createdAt,
    this.updatedAt,
  });

  factory Biomarker.fromJson(Map<String, dynamic> json) =>
      _$BiomarkerFromJson(json);

  Map<String, dynamic> toJson() => _$BiomarkerToJson(this);

  double getDeviationFromTarget() {
    return currentValue - targetValue;
  }

  double getDeviationPercentage() {
    if (targetValue == 0) return 0.0;
    return (getDeviationFromTarget() / targetValue) * 100.0;
  }

  bool isAtTarget({double tolerance = 0.1}) {
    return (currentValue - targetValue).abs() <= tolerance;
  }

  Biomarker copyWith({
    String? id,
    String? name,
    String? homeostaticSystemId,
    double? currentValue,
    double? targetValue,
    bool? isMainIndicator,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Biomarker(
      id: id ?? this.id,
      name: name ?? this.name,
      homeostaticSystemId: homeostaticSystemId ?? this.homeostaticSystemId,
      currentValue: currentValue ?? this.currentValue,
      targetValue: targetValue ?? this.targetValue,
      isMainIndicator: isMainIndicator ?? this.isMainIndicator,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Biomarker && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Biomarker(id: $id, name: $name, value: $currentValue)';
}

