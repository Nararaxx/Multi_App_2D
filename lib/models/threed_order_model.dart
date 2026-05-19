class ThreedOrderModel {
  final String? userId;
  final String? username;
  final String? phoneNumber;
  final String? betDate;
  final String? betTime;
  final String? count;
  final double? amount;
  final double? winAmount;
  final String? orderNumber;
  final String? createdAt;
  final List<OrderedBetItem>? bets;

  ThreedOrderModel({
    this.userId,
    this.username,
    this.phoneNumber,
    this.betDate,
    this.betTime,
    this.count,
    this.amount,
    this.winAmount,
    this.orderNumber,
    this.createdAt,
    this.bets,
  });

  factory ThreedOrderModel.fromJson(Map<String, dynamic> json) {
    return ThreedOrderModel(
      userId: json['userId'] as String?,
      username: json['username'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      betDate: json['betDate'] as String?,
      betTime: json['betTime'] as String?,
      count: json['count'] as String?,
      amount: json['amount']?.toDouble(),
      winAmount: json['winAmount']?.toDouble(),
      orderNumber: json['orderNumber'] as String?,
      createdAt: json['createdAt'] as String?,
      bets: json['bets'] != null
          ? (json['bets'] as List).map((i) => OrderedBetItem.fromJson(i)).toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'username': username,
      'phoneNumber': phoneNumber,
      'betDate': betDate,
      'betTime': betTime,
      'count': count,
      'amount': amount,
      'winAmount': winAmount,
      'orderNumber': orderNumber,
      'createdAt': createdAt,
      'bets': bets?.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderedBetItem {
  final int? id;
  final String? number;
  final double? amount;
  final String? status;
  final double? winAmount;

  OrderedBetItem({
    this.id,
    this.number,
    this.amount,
    this.status,
    this.winAmount,
  });

  factory OrderedBetItem.fromJson(Map<String, dynamic> json) {
    return OrderedBetItem(
      id: json['id'] as int?,
      number: json['number'] as String?,
      amount: json['amount']?.toDouble(), 
      status: json['status'] as String?,
      winAmount: json['winAmount']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'number': number,
      'amount': amount,
      'status': status,
      'winAmount': winAmount,
    };
  }
}