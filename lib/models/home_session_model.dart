class HomeSessionModel {
  final int id;
  final String betTime;
  final String betTimeStr;
  final String closTime;
  final String betDate;
  final String nextSessionDate;
  final String luckyNumber;
  final String status;
  final String? set;
  final String? value;
  final String? modern;
  final String? internet;

  HomeSessionModel({
    required this.id,
    required this.betTime,
    required this.betTimeStr,
    required this.closTime,
    required this.betDate,
    required this.nextSessionDate,
    required this.luckyNumber,
    required this.status,
    this.set,
    this.value,
    this.modern,
    this.internet,
  });

  factory HomeSessionModel.fromJson(Map<String, dynamic> json) {
    return HomeSessionModel(
      id: json['id'] ?? 0,
      betTime: json['betTime'] ?? "",
      betTimeStr: json['betTimeStr'] ?? "",
      closTime: json['closTime'] ?? "",
      betDate: json['betDate'] ?? "",
      nextSessionDate: json['nextSessionDate'] ?? "",
      luckyNumber: json['luckyNumber'] ?? "",
      status: json['status'] ?? "CLOSED",
      set: json['set'],
      value: json['value'],
      modern: json['modern'],
      internet: json['internet'],
    );
  }
}