class TransactionModel {
  final int id;
  final String userId;
  final String username;
  final String phoneNumber;
  final double amount;
  final String paymentName;
  final String status;
  final String transactionType;
  final String accountName;
  final String accountNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final String updatedBy;
  final String? paymentNumber;
  final String? paymentAdminName;
  final String? transactionCode;
  final DateTime? depositDateTime;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.phoneNumber,
    required this.amount,
    required this.paymentName,
    this.paymentNumber,
    this.paymentAdminName,
    required this.status,
    required this.transactionType,
    this.transactionCode,
    required this.accountName,
    required this.accountNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    this.depositDateTime,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as int? ?? 0,
      userId: json['userId'] as String? ?? '',
      username: json['username'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String? ?? '',
      amount: (json['amount'] as num? ?? 0.0).toDouble(),
      paymentName: json['paymentName'] as String? ?? '',
      status: json['status'] as String? ?? '',
      transactionType: json['transactionType'] as String? ?? '',
      accountName: json['accountName'] as String? ?? '',
      accountNumber: json['accountNumber'] as String? ?? '',
      
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt'] as String) ?? DateTime.now()
          : DateTime.now(),
          
      createdBy: json['createdBy'] as String? ?? '',
      updatedBy: json['updatedBy'] as String? ?? '',

      paymentNumber: json['paymentNumber'] as String?,
      paymentAdminName: json['paymentAdminName'] as String?,
      transactionCode: json['transactionCode'] as String?,
      depositDateTime: json['depositDateTime'] != null 
          ? DateTime.tryParse(json['depositDateTime'] as String) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'username': username,
      'phoneNumber': phoneNumber,
      'amount': amount,
      'paymentName': paymentName,
      'paymentNumber': paymentNumber,
      'paymentAdminName': paymentAdminName,
      'status': status,
      'transactionType': transactionType,
      'transactionCode': transactionCode,
      'accountName': accountName,
      'accountNumber': accountNumber,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'depositDateTime': depositDateTime?.toIso8601String(),
    };
  }
}