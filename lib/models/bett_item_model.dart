class BetItemModel {
  final String betNumber;
  final int betAmount;

  BetItemModel({required this.betNumber, required this.betAmount});

  BetItemModel copyWith({
    String? betNumber,
    int? betAmount,
  }) {
    return BetItemModel(
      betNumber: betNumber ?? this.betNumber,
      betAmount: betAmount ?? this.betAmount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'betNumber': betNumber,
      'betAmount': betAmount,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BetItemModel &&
          runtimeType == other.runtimeType &&
          betNumber == other.betNumber;

  @override
  int get hashCode => betNumber.hashCode;
}
