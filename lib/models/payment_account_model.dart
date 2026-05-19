class PaymentAccountModel {
  final int id;
  final String paymentName;
  final String imgUrl;
  final String paymentNumber;
  final String paymentAdminName;
  final String paymentType;
  final String status;

  PaymentAccountModel({
    required this.id,
    required this.paymentName,
    required this.imgUrl,
    required this.paymentNumber,
    required this.paymentAdminName,
    required this.paymentType,
    required this.status,
  });

  factory PaymentAccountModel.fromJson(Map<String, dynamic> json) {
    return PaymentAccountModel(
      id: json['id'] as int,
      paymentName: json['paymentName'] as String,
      imgUrl: json['imgUrl'] as String,
      paymentNumber: json['paymentNumber'] as String,
      paymentAdminName: json['paymentAdminName'] as String,
      paymentType: json['paymentType'] as String,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'paymentName': paymentName,
      'imgUrl': imgUrl,
      'paymentNumber': paymentNumber,
      'paymentAdminName': paymentAdminName,
      'paymentType': paymentType,
      'status': status,
    };
  }
}