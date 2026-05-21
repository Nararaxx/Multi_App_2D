class TwodCalendarDataModel {
  final String betDate;
  final List<TwodLuckyNumberModel> lucyNumberList;

  TwodCalendarDataModel({
    required this.betDate,
    required this.lucyNumberList,
  });

  factory TwodCalendarDataModel.fromJson(Map<String, dynamic> json) {
    return TwodCalendarDataModel(
      betDate: json['betDate'] ?? '',
      lucyNumberList: (json['lucyNumberList'] as List?)
              ?.map((x) => TwodLuckyNumberModel.fromJson(x))
              .toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'betDate': betDate,
      'lucyNumberList': lucyNumberList.map((x) => x.toJson()).toList(),
    };
  }
}

class TwodLuckyNumberModel {
  final String betTime;
  final String? luckyNumber;
  final String? modernNumber;
  final String? internetNumber;
  final String? set;
  final String? value;

  TwodLuckyNumberModel({
    required this.betTime,
    this.luckyNumber,
    this.modernNumber,
    this.internetNumber,
    this.set,
    this.value,
  });

  factory TwodLuckyNumberModel.fromJson(Map<String, dynamic> json) {
    return TwodLuckyNumberModel(
      betTime: json['betTime'] ?? '',
      luckyNumber: json['luckyNumber'],
      modernNumber: json['modernNumber'],
      internetNumber: json['internetNumber'],
      set: json['set'],
      value: json['value'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'betTime': betTime,
      'luckyNumber': luckyNumber,
      'modernNumber': modernNumber,
      'internetNumber': internetNumber,
      'set': set,
      'value': value,
    };
  }
}