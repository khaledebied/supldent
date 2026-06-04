import 'package:flutter_tdd/features/seller_dashboard/domain/entity/chart_point_entity.dart';

class ChartPointModel extends ChartPointEntity {
  const ChartPointModel({
    required super.day,
    required super.amount,
  });

  factory ChartPointModel.fromJson(Map<String, dynamic> json) {
    return ChartPointModel(
      day: json['day'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  static ChartPointModel fromEntity(ChartPointEntity entity) {
    return ChartPointModel(day: entity.day, amount: entity.amount);
  }
}
