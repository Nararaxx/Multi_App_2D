class AppConfigModel {
  final String? viber;
  final String? telegram;
  final String? howToVideo;
  final String? howToPlay;
  final String? cashInVideo;
  final String? cashOutVideo;
  final String? serviceTime;
  final String? cashInSuccessMessage;
  final String? cashOutSuccessMessage;
  final String? termsAndCondition;
  final String? privacyPolicy;
  final String? accountDeletion;
  final String? appUrl;
  final String? playStoreUrl;
  final bool? displayWinner;
  final int? depositMinAmount;
  final int? depositMaxAmount;
  final int? withdrawMinAmount;
  final int? withdrawMaxAmount;

  AppConfigModel({
    this.viber,
    this.telegram,
    this.howToVideo,
    this.howToPlay,
    this.cashInVideo,
    this.cashOutVideo,
    this.serviceTime,
    this.cashInSuccessMessage,
    this.cashOutSuccessMessage,
    this.termsAndCondition,
    this.privacyPolicy,
    this.accountDeletion,
    this.appUrl,
    this.playStoreUrl,
    this.displayWinner,
    this.depositMinAmount,
    this.depositMaxAmount,
    this.withdrawMinAmount,
    this.withdrawMaxAmount,
  });

  factory AppConfigModel.fromJson(Map<String, dynamic> json) {
    return AppConfigModel(
      viber: json['viber'],
      telegram: json['telegram'],
      howToVideo: json['howToVideo'],
      howToPlay: json['howToPlay'],
      cashInVideo: json['cashInVideo'],
      cashOutVideo: json['cashOutVideo'],
      serviceTime: json['serviceTime'],
      cashInSuccessMessage: json['cashInSuccessMessage'],
      cashOutSuccessMessage: json['cashOutSuccessMessage'],
      termsAndCondition: json['termsAndCondition'],
      privacyPolicy: json['privacyPolicy'],
      accountDeletion: json['accountDeletion'],
      appUrl: json['appUrl'],
      playStoreUrl: json['playStoreUrl'],
      displayWinner: json['displayWinner'],
      depositMinAmount: json['depositMinAmount'],
      depositMaxAmount: json['depositMaxAmount'],
      withdrawMinAmount: json['withdrawMinAmount'],
      withdrawMaxAmount: json['withdrawMaxAmount'],
    );
  }
}