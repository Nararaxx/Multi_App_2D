import 'package:drift/drift.dart';
import '../local/app_database.dart';
import 'package:base_2d3d_kit/models/payment_account_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';

class PaymentAccountRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  PaymentAccountRepository(this._db, this._apiService);

  Future<List<PaymentAccountModel>> fetchPaymentAccounts(String paymentMethodId) async {
    try {
      final response = await _apiService.get('/user/main-balance-transactions/payment-methods/$paymentMethodId/details');
      final List data = response.data["data"];

      final paymentAccounts = data.map((e) => PaymentAccountModel.fromJson(e)).toList();

      await _syncLocalDatabase(paymentAccounts);

      return paymentAccounts;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(List<PaymentAccountModel> paymentAccounts) async {
    await _db.transaction(() async {
      await _db.delete(_db.paymentAccounts).go();
      
      await _db.batch((batch) {
        for (var model in paymentAccounts) {
          batch.insertAllOnConflictUpdate(_db.paymentAccounts, [
            PaymentAccountsCompanion.insert(
              id: Value(model.id),
              paymentName: model.paymentName,
              imgUrl: model.imgUrl,
              paymentNumber: model.paymentNumber,
              paymentAdminName: model.paymentAdminName,
              paymentType: model.paymentType,
              status: model.status,
            ),
          ]);
        }
      });
    });
  }

  Future<List<PaymentAccountModel>> _fetchFromLocal() async {
    final localData = await _db.select(_db.paymentAccounts).get();
    return localData.map((dbRow) {
      return PaymentAccountModel(
        id: dbRow.id,
        paymentName: dbRow.paymentName,
        imgUrl: dbRow.imgUrl,
        paymentNumber: dbRow.paymentNumber,
        paymentAdminName: dbRow.paymentAdminName,
        paymentType: dbRow.paymentType,
        status: dbRow.status,
      );
    }).toList();
  }
}