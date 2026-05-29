enum SessionStatus {
  open,
  closed,
  drawn;

  static SessionStatus fromString(String? status) {
    switch (status?.toUpperCase()) {
      case "OPEN":
        return SessionStatus.open;
      case "CLOSED":
        return SessionStatus.closed;
      case "DRAWN":
        return SessionStatus.drawn;
      default:
        return SessionStatus.drawn;
    }
  }
}

class SessionModel {
  final String betTime;
  final String betTimeStr;
  final String closTime;
  final String betDate;
  final String nextSessionDate;
  final SessionStatus status;
  final String? luckyNumber;
  final String? set;
  final String? value;
  final String? modern;
  final String? internet;
  final String? threeDDisplayNumber;

  SessionModel({
    required this.betTime,
    required this.betTimeStr,
    required this.betDate,
    required this.closTime,
    required this.nextSessionDate,
    required this.status,
    this.luckyNumber,
    this.set,
    this.value,
    this.modern,
    this.internet,
    this.threeDDisplayNumber,
  });

  SessionModel copyWith({
    String? betTime,
    String? betTimeStr,
    String? closTime,
    String? betDate,
    String? nextSessionDate,
    SessionStatus? status,
    String? luckyNumber,
    String? set,
    String? value,
    String? modern,
    String? internet,
    String? threeDDisplayNumber,
  }) {
    return SessionModel(
      betTime: betTime ?? this.betTime,
      betTimeStr: betTimeStr ?? this.betTimeStr,
      closTime: closTime ?? this.closTime,
      betDate: betDate ?? this.betDate,
      nextSessionDate: nextSessionDate ?? this.nextSessionDate,
      status: status ?? this.status,
      luckyNumber: luckyNumber ?? this.luckyNumber,
      set: set ?? this.set,
      value: value ?? this.value,
      modern: modern ?? this.modern,
      internet: internet ?? this.internet,
      threeDDisplayNumber: threeDDisplayNumber ?? this.threeDDisplayNumber,
    );
  }

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      betTime: json['betTime'] ?? "",
      betTimeStr: json['betTimeStr'] ?? "",
      betDate: json['betDate'] ?? "",
      closTime: json['closTime'] ?? "",
      nextSessionDate: json['nextSessionDate'] ?? "",
      status: SessionStatus.fromString(json['status'] ?? ""),
      luckyNumber: json['luckyNumber'],
      set: json['set'],
      value: json['value'],
      modern: json['modern'],
      internet: json['internet'],
      threeDDisplayNumber: json['threeDDisplayNumber'],
    );
  }
}
