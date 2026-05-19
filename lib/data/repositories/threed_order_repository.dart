import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/data/local/app_database.dart';
import 'package:base_2d3d_kit/models/threed_order_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';

class ThreedOrderRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  ThreedOrderRepository(this._db, this._apiService);

  Future<List<ThreedOrderModel>> fetchOrders({
    int page = 0,
    int size = 100,
  }) async {
    try {
      final dateRange = DateTimeUtils.getCurrentMonthRange();
      final response = await _apiService.get(
        '/user/bet/three-d/history/summary',
        queryParameters: {
          'page': page,
          'size': size,
          'fromDate': dateRange['fromDate'],
          'toDate': dateRange['toDate'],
        },
      );

      final List data = response.data["data"]["content"];
      final threedOrder = data
          .map((e) => ThreedOrderModel.fromJson(e))
          .toList();

      await _syncLocalDatabase(threedOrder, page: page);

      return threedOrder;
    } catch (e) {
      return await _fetchFromLocal(page: page, size: size);
    }
  }

  Future<void> _syncLocalDatabase(
    List<ThreedOrderModel> orders, {
    required int page,
  }) async {
    await _db.transaction(() async {
      // Page 0 ကနေ ပြန်စရင် Local Cache ဟောင်းတွေကို ရှင်းထုတ်မယ်
      // Cascade Delete ထည့်ထားလို့ ThreedOrder ကို ဖျက်ရင် OrderedBetItems ပါ အလိုလို ပျက်သွားပါမယ်
      if (page == 0) {
        await _db.delete(_db.threedOrders).go();
      }

      await _db.batch((batch) {
        for (var order in orders) {
          if (order.orderNumber == null) continue;

          // 1. Parent Order ကို အရင် Insert လုပ်မယ်
          batch.insert(
            _db.threedOrders,
            ThreedOrdersCompanion.insert(
              orderNumber: order.orderNumber!,
              userId: Value(order.userId),
              username: Value(order.username),
              phoneNumber: Value(order.phoneNumber),
              betDate: Value(order.betDate),
              betTime: Value(order.betTime),
              count: Value(order.count),
              amount: Value(order.amount),
              winAmount: Value(order.winAmount),
              createdAt: Value(order.createdAt),
            ),
            mode: InsertMode.insertOrReplace,
          );

          if (order.bets != null) {
            for (var bet in order.bets!) {
              batch.insert(
                _db.threedOrderedBetItems,
                ThreedOrderedBetItemsCompanion.insert(
                  id: bet.id != null ? Value(bet.id!) : const Value.absent(),
                  number: Value(bet.number),
                  amount: Value(bet.amount),
                  status: Value(bet.status),
                  winAmount: Value(bet.winAmount),
                  orderNumber: order.orderNumber!,
                ),
                mode: InsertMode.insertOrReplace,
              );
            }
          }
        }
      });
    });
  }

  Future<List<ThreedOrderModel>> _fetchFromLocal({
    required int page,
    required int size,
  }) async {
    final orderQuery = _db.select(_db.threedOrders)
      ..limit(size, offset: page * size);

    final localOrders = await orderQuery.get();
    final List<ThreedOrderModel> result = [];

    for (var orderRow in localOrders) {
      final betQuery = _db.select(_db.threedOrderedBetItems)
        ..where((tbl) => tbl.orderNumber.equals(orderRow.orderNumber));

      final localBets = await betQuery.get();
      result.add(
        ThreedOrderModel(
          orderNumber: orderRow.orderNumber,
          userId: orderRow.userId,
          username: orderRow.username,
          phoneNumber: orderRow.phoneNumber,
          betDate: orderRow.betDate,
          betTime: orderRow.betTime,
          count: orderRow.count,
          amount: orderRow.amount,
          winAmount: orderRow.winAmount,
          createdAt: orderRow.createdAt,
          bets: localBets.map((betRow) {
            return OrderedBetItem(
              id: betRow.id,
              number: betRow.number,
              amount: betRow.amount,
              status: betRow.status,
              winAmount: betRow.winAmount,
            );
          }).toList(),
        ),
      );
    }

    return result;
  }
}
