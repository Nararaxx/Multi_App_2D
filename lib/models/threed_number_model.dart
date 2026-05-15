import 'package:base_2d3d_kit/data/local/tables/threed_number.dart';

class ThreedNumberModel {
  final int id;
  final String betDate;
  final String number;
  final double totalBetAmount;
  final double permittedAmount;
  final BetNumberStatus status;
  final String betTime;

  ThreedNumberModel({
    required this.id,
    required this.betDate,
    required this.number,
    required this.totalBetAmount,
    required this.permittedAmount,
    required this.status,
    required this.betTime,
  });

  factory ThreedNumberModel.fromJson(Map<String, dynamic> json) {
    return ThreedNumberModel(
      id: json['id'],
      betDate: json['betDate'],
      number: json['number'],
      totalBetAmount: (json['totalBetAmount'] as num).toDouble(),
      permittedAmount: (json['permittedAmount'] as num).toDouble(),
      status: json['status'] == "ACTIVATED" 
          ? BetNumberStatus.activated 
          : BetNumberStatus.deactivated,
      betTime: json['betTime'],
    );
  }

  ThreedNumberModel copyWith({
    int? id,
    String? betDate,
    String? number,
    double? totalBetAmount,
    double? permittedAmount,
    BetNumberStatus? status,
    String? betTime,
  }) {
    return ThreedNumberModel(
      id: id ?? this.id,
      betDate: betDate ?? this.betDate,
      number: number ?? this.number,
      totalBetAmount: totalBetAmount ?? this.totalBetAmount,
      permittedAmount: permittedAmount ?? this.permittedAmount,
      status: status ?? this.status,
      betTime: betTime ?? this.betTime,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThreedNumberModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          number == other.number;

  @override
  int get hashCode => id.hashCode ^ number.hashCode;
}