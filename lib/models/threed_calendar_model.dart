class ThreedCalendarDataModel {
  final int? month;
  final List<ThreedLuckyNumberModel> luckyNumberList;

  ThreedCalendarDataModel({this.month, required this.luckyNumberList});

  factory ThreedCalendarDataModel.fromJson(Map<String, dynamic> json) {
    return ThreedCalendarDataModel(
      month: json['month'] as int?,
      luckyNumberList: json['luckyNumberList'] != null
          ? (json['luckyNumberList'] as List)
                .map(
                  (e) => ThreedLuckyNumberModel.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'luckyNumberList': luckyNumberList.map((e) => e.toJson()).toList(),
    };
  }
}

class ThreedLuckyNumberModel {
  final String? betDate;
  final String? luckyNumber;

  ThreedLuckyNumberModel({this.betDate, this.luckyNumber});

  factory ThreedLuckyNumberModel.fromJson(Map<String, dynamic> json) {
    return ThreedLuckyNumberModel(
      betDate: json['betDate'] as String?,
      luckyNumber: json['luckyNumber'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'betDate': betDate, 'luckyNumber': luckyNumber};
  }
}
