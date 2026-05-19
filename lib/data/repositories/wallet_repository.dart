import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WalletRepository {
  final ApiService _apiService;

  WalletRepository(this._apiService);

  Future<Map<String, dynamic>> cashIn({
    required int amount,
    required int paymentAccountId,
    required String transactionDateTime,
    required String transactionId,
    required String accountName,
    required String accountNumber,
  }) async {
    try {
      final response = await _apiService.post(
        '/user/main-balance-transactions/deposit',
        data: {
          'amount': amount,
          'paymentMethodDetailId': paymentAccountId,
          'depositDateTime': DateTimeUtils.formatToDatabaseStyle(
            transactionDateTime,
          ),
          'transactionCode': transactionId,
          'accountName': accountName,
          'accountNumber': accountNumber,
        },
      );
      return Map<String, dynamic>.from(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> cashOut({
    required int amount,
    required String paymentMethodId,
    required String accountName,
    required String accountNumber,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        '/user/main-balance-transactions/withdraw',
        data: {
          'amount': amount,
          'paymentMethodId': paymentMethodId,
          'accountName': accountName,
          'accountNumber': accountNumber,
          'password': password,
        },
      );
      return Map<String, dynamic>.from(response.data);
    } catch (e) {
      rethrow;
    }
  }
}

final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return WalletRepository(apiService);
});
