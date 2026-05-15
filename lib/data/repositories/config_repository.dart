import 'package:base_2d3d_kit/models/app_config_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import '../local/app_database.dart';

class ConfigRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  ConfigRepository(this._db, this._apiService);

  Future<AppConfigModel?> fetchConfig() async {
    try {
      final response = await _apiService.get('/user/setting/app');
      
      final configResponse = ConfigResponse.fromJson(response.data);
      final configData = configResponse.data;

      if (configData != null) {
        await _syncLocalDatabase(configData);
      }

      return configData;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(AppConfigModel config) async {
    await _db.transaction(() async {
      await _db.into(_db.appConfig).insertOnConflictUpdate(
        AppConfigCompanion(
          id: const Value(1),
          viber: Value(config.viber),
          telegram: Value(config.telegram),
          howToVideo: Value(config.howToVideo),
          howToPlay: Value(config.howToPlay),
          cashInVideo: Value(config.cashInVideo),
          cashOutVideo: Value(config.cashOutVideo),
          serviceTime: Value(config.serviceTime),
          cashInSuccessMessage: Value(config.cashInSuccessMessage),
          cashOutSuccessMessage: Value(config.cashOutSuccessMessage),
          termsAndCondition: Value(config.termsAndCondition),
          privacyPolicy: Value(config.privacyPolicy),
          accountDeletion: Value(config.accountDeletion),
          appUrl: Value(config.appUrl),
          playStoreUrl: Value(config.playStoreUrl),
          displayWinner: Value(config.displayWinner ?? false),
          depositMinAmount: Value(config.depositMinAmount ?? 0),
          depositMaxAmount: Value(config.depositMaxAmount ?? 0),
          withdrawMinAmount: Value(config.withdrawMinAmount ?? 0),
          withdrawMaxAmount: Value(config.withdrawMaxAmount ?? 0),
        ),
      );
    });
  }

  Future<AppConfigModel?> _fetchFromLocal() async {
    final localRows = await _db.select(_db.appConfig).get();
    
    if (localRows.isEmpty) return null;
    
    final dbRow = localRows.first;
    return AppConfigModel(
      viber: dbRow.viber,
      telegram: dbRow.telegram,
      howToVideo: dbRow.howToVideo,
      howToPlay: dbRow.howToPlay,
      cashInVideo: dbRow.cashInVideo,
      cashOutVideo: dbRow.cashOutVideo,
      serviceTime: dbRow.serviceTime,
      cashInSuccessMessage: dbRow.cashInSuccessMessage,
      cashOutSuccessMessage: dbRow.cashOutSuccessMessage,
      termsAndCondition: dbRow.termsAndCondition,
      privacyPolicy: dbRow.privacyPolicy,
      accountDeletion: dbRow.accountDeletion,
      appUrl: dbRow.appUrl,
      playStoreUrl: dbRow.playStoreUrl,
      displayWinner: dbRow.displayWinner,
      depositMinAmount: dbRow.depositMinAmount,
      depositMaxAmount: dbRow.depositMaxAmount,
      withdrawMinAmount: dbRow.withdrawMinAmount,
      withdrawMaxAmount: dbRow.withdrawMaxAmount,
    );
  }
}

class ConfigResponse {
  final String? timestamp;
  final String? errorCode;
  final AppConfigModel? data;
  final String? message;

  ConfigResponse({
    this.timestamp,
    this.errorCode,
    this.data,
    this.message,
  });

  factory ConfigResponse.fromJson(Map<String, dynamic> json) {
    return ConfigResponse(
      timestamp: json['timestamp'],
      errorCode: json['errorCode'],
      data: json['data'] != null ? AppConfigModel.fromJson(json['data']) : null,
      message: json['message'],
    );
  }
}