import 'package:drift/drift.dart';
import '../local/app_database.dart';
import 'package:base_2d3d_kit/models/payment_method_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';

class PaymentMethodRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  PaymentMethodRepository(this._db, this._apiService);

  Future<List<PaymentMethodModel>> fetchPaymentMethods() async {
    try {
      final response = await _apiService.get('/user/main-balance-transactions/payment-methods');
      final List data = response.data["data"];

      final paymentMethods = data.map((e) => PaymentMethodModel.fromJson(e)).toList();

      await _syncLocalDatabase(paymentMethods);

      return paymentMethods;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(List<PaymentMethodModel> paymentMethods) async {
    await _db.transaction(() async {
      await _db.delete(_db.paymentMethods).go();
      
      await _db.batch((batch) {
        for (var model in paymentMethods) {
          batch.insertAllOnConflictUpdate(_db.paymentMethods, [
            PaymentMethodsCompanion.insert(
              id: Value(model.id),
              version: model.version,
              createdAt: model.createdAt,
              updatedAt: model.updatedAt,
              createdBy: model.createdBy,
              updatedBy: model.updatedBy,
              paymentName: model.paymentName,
              imgUrl: model.imgUrl,
              paymentType: model.paymentType,
              agentId: model.agentId,
              status: model.status,
            ),
          ]);
        }
      });
    });
  }

  Future<List<PaymentMethodModel>> _fetchFromLocal() async {
    final localData = await _db.select(_db.paymentMethods).get();
    return localData.map((dbRow) {
      return PaymentMethodModel(
        id: dbRow.id,
        version: dbRow.version,
        createdAt: dbRow.createdAt,
        updatedAt: dbRow.updatedAt,
        createdBy: dbRow.createdBy,
        updatedBy: dbRow.updatedBy,
        paymentName: dbRow.paymentName,
        imgUrl: dbRow.imgUrl,
        paymentType: dbRow.paymentType,
        agentId: dbRow.agentId,
        status: dbRow.status,
      );
    }).toList();
  }
}