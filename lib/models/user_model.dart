class UserModel {
  final String id;
  final String username;
  final String phoneNumber;
  final String? invitedBy;
  final String status;
  final String role;
  final String invitationCode;
  final double balance;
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
    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      invitedBy: json['invitedBy'],
      status: json['status'] ?? '',
      role: json['role'] ?? '',
      invitationCode: json['invitationCode'] ?? '',
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      totalTwoDBetAmount:
          (json['totalTwoDBetAmount'] as num?)?.toDouble() ?? 0.0,
      totalThreeDBetAmount:
          (json['totalThreeDBetAmount'] as num?)?.toDouble() ?? 0.0,
      totalTwoDRewardAmount:
          (json['totalTwoDRewardAmount'] as num?)?.toDouble() ?? 0.0,
      totalThreeDRewardAmount:
          (json['totalThreeDRewardAmount'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['createdAt'] ?? '',
      agentId: json['agentId'],
      userAccountType: json['userAccountType'] != null
          ? UserAccountType.fromJson(json['userAccountType'])
          : null,
    );
  }
}

class UserAccountType {
  final String id;
  final double? twoDWinBetMultiplier;
  final double? nineThirtyWinBetMultiplier;
  final double? twelveZeroOneWinBetMultiplier;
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
    // Double ပြောင်းလဲခြင်းကို လွယ်ကူစေရန် helper function
    double? toDouble(dynamic value) =>
        (value is num?) ? value?.toDouble() : null;

    return UserAccountType(
      id: json['id'] ?? '',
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
}
