import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/data/local/app_database.dart';
import 'package:base_2d3d_kit/models/transaction_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';

class TransactionRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  TransactionRepository(this._db, this._apiService);

  Future<List<TransactionModel>> fetchTransactions({
    int page = 0,
    int size = 10,
  }) async {
    try {
      final dateRange = DateTimeUtils.getCurrentMonthRange();
      final response = await _apiService.get(
        '/user/main-balance-transactions',
        queryParameters: {
          'page': page,
          'size': size,
          'fromDate': dateRange['fromDate'],
          'toDate': dateRange['toDate'],
        },
      );

      final List data = response.data["data"]["content"];
      final transactions = data.map((e) => _parseJsonToRecord(e)).toList();

      await _syncLocalDatabase(transactions, page: page);

      return transactions;
    } catch (e) {
      return await _fetchFromLocal(page: page, size: size);
    }
  }

  Future<void> _syncLocalDatabase(
    List<TransactionModel> transactions, {
    required int page,
  }) async {
    await _db.transaction(() async {
      if (page == 0) {
        await _db.delete(_db.transactions).go();
      }

      await _db.batch((batch) {
        for (var tx in transactions) {
          batch.insertAllOnConflictUpdate(_db.transactions, [
            TransactionsCompanion.insert(
              id: Value(tx.id),
              userId: tx.userId,
              username: tx.username,
              phoneNumber: tx.phoneNumber,
              status: tx.status,
              transactionType: tx.transactionType,
              amount: tx.amount,
              paymentName: tx.paymentName,
              paymentNumber: Value.absentIfNull(tx.paymentNumber),
              paymentAdminName: Value.absentIfNull(tx.paymentAdminName),
              transactionCode: Value.absentIfNull(tx.transactionCode),
              accountName: tx.accountName,
              accountNumber: tx.accountNumber,
              createdAt: tx.createdAt,
              updatedAt: tx.updatedAt,
              createdBy: tx.createdBy,
              updatedBy: tx.updatedBy,
              depositDateTime: Value.absentIfNull(tx.depositDateTime),
            ),
          ]);
        }
      });
    });
  }

  Future<List<TransactionModel>> _fetchFromLocal({
    required int page,
    required int size,
  }) async {
    final query = _db.select(_db.transactions)
      ..limit(size, offset: page * size);

    final localData = await query.get();
    return localData.map((dbRow) {
      return TransactionModel(
        id: dbRow.id ?? 0,
        userId: dbRow.userId,
        username: dbRow.username,
        phoneNumber: dbRow.phoneNumber,
        amount: dbRow.amount,
        paymentName: dbRow.paymentName,
        paymentNumber: dbRow.paymentNumber,
        paymentAdminName: dbRow.paymentAdminName,
        status: dbRow.status,
        transactionType: dbRow.transactionType,
        transactionCode: dbRow.transactionCode,
        accountName: dbRow.accountName,
        accountNumber: dbRow.accountNumber,
        createdAt: dbRow.createdAt,
        updatedAt: dbRow.updatedAt,
        createdBy: dbRow.createdBy,
        updatedBy: dbRow.updatedBy,
        depositDateTime: dbRow.depositDateTime,
      );
    }).toList();
  }

  TransactionModel _parseJsonToRecord(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as int,
      userId: json['userId'] as String,
      username: json['username'] as String,
      phoneNumber: json['phoneNumber'] as String,
      amount: (json['amount'] as num).toDouble(),
      paymentName: json['paymentName'] as String,
      paymentNumber: json['paymentNumber'] as String?,
      paymentAdminName: json['paymentAdminName'] as String?,
      status: json['status'] as String,
      transactionType: json['transactionType'] as String,
      transactionCode: json['transactionCode'] as String?,
      accountName: json['accountName'] as String,
      accountNumber: json['accountNumber'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      createdBy: json['createdBy'] as String,
      updatedBy: json['updatedBy'] as String,
      depositDateTime: json['depositDateTime'] != null
          ? DateTime.parse(json['depositDateTime'] as String)
          : null,
    );
  }
}
