class PaymentMethodModel {
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final String updatedBy;
  final int id;
  final String paymentName;
  final String imgUrl;
  final String paymentType;
  final String agentId;
  final String status;

  PaymentMethodModel({
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    required this.id,
    required this.paymentName,
    required this.imgUrl,
    required this.paymentType,
    required this.agentId,
    required this.status,
  });

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
      version: json['version'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      createdBy: json['createdBy'] as String,
      updatedBy: json['updatedBy'] as String,
      id: json['id'] as int,
      paymentName: json['paymentName'] as String,
      imgUrl: json['imgUrl'] as String,
      paymentType: json['paymentType'] as String,
      agentId: json['agentId'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'id': id,
      'paymentName': paymentName,
      'imgUrl': imgUrl,
      'paymentType': paymentType,
      'agentId': agentId,
      'status': status,
    };
  }
}