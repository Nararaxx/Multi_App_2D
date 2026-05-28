class UserModel {
  final String id;
  final String username;
  final String phoneNumber;
  final String? invitedBy;
  final String status;
  final String role;
  final String invitationCode;
  final double balance;
  final double twoDWinRate;
  final double threeDWinRate;
  final double totalTwoDBetAmount;
  final double totalTwoDRewardAmount;
  final double totalThreeDBetAmount;
  final double totalThreeDRewardAmount;
  final String createdAt;
  final String? updatedAt;
  final String? agentId;
  final UserAccountType? userAccountType;

  UserModel({
    required this.id,
    required this.username,
    required this.phoneNumber,
    this.invitedBy,
    required this.status,
    required this.role,
    required this.invitationCode,
    required this.balance,
    required this.twoDWinRate,
    required this.threeDWinRate,
    required this.totalTwoDBetAmount,
    required this.totalThreeDBetAmount,
    required this.totalTwoDRewardAmount,
    required this.totalThreeDRewardAmount,
    required this.createdAt,
    this.agentId,
    this.userAccountType,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic value) => (value as num?)?.toDouble() ?? 0.0;

    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      invitedBy: json['invitedBy'],
      status: json['status'] ?? '',
      role: json['role'] ?? '',
      invitationCode: json['invitationCode'] ?? '',
      balance: toDouble(json['balance']),
      twoDWinRate: toDouble(json['twoDWinRate']),
      threeDWinRate: toDouble(json['threeDWinRate']), 
      totalTwoDBetAmount: toDouble(json['totalTwoDBetAmount']),
      totalThreeDBetAmount: toDouble(json['totalThreeDBetAmount']),
      totalTwoDRewardAmount: toDouble(json['totalTwoDRewardAmount']),
      totalThreeDRewardAmount: toDouble(json['totalThreeDRewardAmount']),
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'],
      agentId: json['agentId'],
      userAccountType: json['userAccountType'] != null
          ? UserAccountType.fromJson(json['userAccountType'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'phoneNumber': phoneNumber,
      'invitedBy': invitedBy,
      'status': status,
      'role': role,
      'invitationCode': invitationCode,
      'balance': balance,
      'twoDWinRate': twoDWinRate,
      'threeDWinRate': threeDWinRate,
      'totalTwoDBetAmount': totalTwoDBetAmount,
      'totalThreeDBetAmount': totalThreeDBetAmount,
      'totalTwoDRewardAmount': totalTwoDRewardAmount,
      'totalThreeDRewardAmount': totalThreeDRewardAmount,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'agentId': agentId,
      'userAccountType': userAccountType?.toJson(),
    };
  }
}

class UserAccountType {
  final String id;
  final double? twoDWinBetMultiplier;
  final double? nineThirtyWinBetMultiplier;
  final double? twelveZeroOneWinBetMultiplier;
  final double? twoDWinRate;
  final double? twoWinBetMultiplier;
  final double? fourThirtyWinBetMultiplier;
  final double? twelveZeroSixWinBetMultiplier;
  final double? threeDWinBetMultiplier;
  final double? twoDCommissionPercentage;
  final double? threeDCommissionPercentage;
  final double? nineThirtyPermittedBetAmount;
  final double? twelveZeroOnePermittedBetAmount;
  final double? twoPermittedBetAmount;
  final double? fourThirtyPermittedBetAmount;
  final double? twelveZeroSixPermittedBetAmount;
  final double? threeDPermittedBetAmount;
  final String status;
  final List<dynamic> referrals;
  final List<dynamic> blockNumbers;

  UserAccountType({
    required this.id,
    this.twoDWinRate,
    this.twoDWinBetMultiplier,
    this.nineThirtyWinBetMultiplier,
    this.twelveZeroOneWinBetMultiplier,
    this.twoWinBetMultiplier,
    this.fourThirtyWinBetMultiplier,
    this.twelveZeroSixWinBetMultiplier,
    this.threeDWinBetMultiplier,
    this.twoDCommissionPercentage,
    this.threeDCommissionPercentage,
    this.nineThirtyPermittedBetAmount,
    this.twelveZeroOnePermittedBetAmount,
    this.twoPermittedBetAmount,
    this.fourThirtyPermittedBetAmount,
    this.twelveZeroSixPermittedBetAmount,
    this.threeDPermittedBetAmount,
    required this.status,
    required this.referrals,
    required this.blockNumbers,
  });

  factory UserAccountType.fromJson(Map<String, dynamic> json) {
    double? toDouble(dynamic value) =>
        (value is num?) ? value?.toDouble() : null;

    return UserAccountType(
      id: json['id'] ?? '',
      twoDWinRate: toDouble(json['twoDWinRate']),
      twoDWinBetMultiplier: toDouble(json['twoDWinBetMultiplier']),
      nineThirtyWinBetMultiplier: toDouble(json['nineThirtyWinBetMultiplier']),
      twelveZeroOneWinBetMultiplier: toDouble(
        json['twelveZeroOneWinBetMultiplier'],
      ),
      twoWinBetMultiplier: toDouble(json['twoWinBetMultiplier']),
      fourThirtyWinBetMultiplier: toDouble(json['fourThirtyWinBetMultiplier']),
      twelveZeroSixWinBetMultiplier: toDouble(
        json['twelveZeroSixWinBetMultiplier'],
      ),
      threeDWinBetMultiplier: toDouble(json['threeDWinBetMultiplier']),
      twoDCommissionPercentage: toDouble(json['twoDCommissionPercentage']),
      threeDCommissionPercentage: toDouble(json['threeDCommissionPercentage']),
      nineThirtyPermittedBetAmount: toDouble(
        json['nineThirtyPermittedBetAmount'],
      ),
      twelveZeroOnePermittedBetAmount: toDouble(
        json['twelveZeroOnePermittedBetAmount'],
      ),
      twoPermittedBetAmount: toDouble(json['twoPermittedBetAmount']),
      fourThirtyPermittedBetAmount: toDouble(
        json['fourThirtyPermittedBetAmount'],
      ),
      twelveZeroSixPermittedBetAmount: toDouble(
        json['twelveZeroSixPermittedBetAmount'],
      ),
      threeDPermittedBetAmount: toDouble(json['threeDPermittedBetAmount']),
      status: json['status'] ?? '',
      referrals: json['referrals'] ?? [],
      blockNumbers: json['blockNumbers'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'twoDWinRate': twoDWinRate,
      'twoDWinBetMultiplier': twoDWinBetMultiplier,
      'nineThirtyWinBetMultiplier': nineThirtyWinBetMultiplier,
      'twelveZeroOneWinBetMultiplier': twelveZeroOneWinBetMultiplier,
      'twoWinBetMultiplier': twoWinBetMultiplier,
      'fourThirtyWinBetMultiplier': fourThirtyWinBetMultiplier,
      'twelveZeroSixWinBetMultiplier': twelveZeroSixWinBetMultiplier,
      'threeDWinBetMultiplier': threeDWinBetMultiplier,
      'twoDCommissionPercentage': twoDCommissionPercentage,
      'threeDCommissionPercentage': threeDCommissionPercentage,
      'nineThirtyPermittedBetAmount': nineThirtyPermittedBetAmount,
      'twelveZeroOnePermittedBetAmount': twelveZeroOnePermittedBetAmount,
      'twoPermittedBetAmount': twoPermittedBetAmount,
      'fourThirtyPermittedBetAmount': fourThirtyPermittedBetAmount,
      'twelveZeroSixPermittedBetAmount': twelveZeroSixPermittedBetAmount,
      'threeDPermittedBetAmount': threeDPermittedBetAmount,
      'status': status,
      'referrals': referrals,
      'blockNumbers': blockNumbers,
    };
  }
}