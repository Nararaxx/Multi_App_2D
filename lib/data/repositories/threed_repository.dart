import 'package:base_2d3d_kit/models/bett_item_model.dart';
import 'package:base_2d3d_kit/models/threed_number_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../local/app_database.dart';

class ThreedNumberRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  ThreedNumberRepository(this._db, this._apiService);

  Future<List<ThreedNumberModel>> fetchThreedNumbers({
    int page = 0,
    int size = 100,
  }) async {
    try {
      final response = await _apiService.get(
        '/user/bet/three-d/number',
        queryParameters: {'page': page, 'size': size},
      );

      final List data = response.data["data"]["content"];
      final threedNumbers = data
          .map((e) => ThreedNumberModel.fromJson(e))
          .toList();

      await _syncLocalDatabase(threedNumbers, page: page);

      return threedNumbers;
    } catch (e) {
      return await _fetchFromLocal(page: page, size: size);
    }
  }

  Future<Map<String, dynamic>> placeBet(
    String betDate,
    List<BetItemModel> numberRequests,
  ) async {
    try {
      final response = await _apiService.post(
        '/user/bet/three-d/create',
        data: {
          'betDate': betDate,
          'numberRequests': numberRequests.map((e) => e.toJson()).toList(), 
        },
      );
      return Map<String, dynamic>.from(response.data);
      
    } catch (e, _) {
      rethrow;
    }
  }

  Future<void> _syncLocalDatabase(
    List<ThreedNumberModel> items, {
    required int page,
  }) async {
    await _db.transaction(() async {
      if (page == 0) {
        await _db.delete(_db.threedNumbers).go();
      }

      await _db.batch((batch) {
        for (var model in items) {
          batch.insert(
            _db.threedNumbers,
            ThreedNumbersCompanion.insert(
              id: Value(model.id),
              betDate: model.betDate,
              number: model.number,
              totalBetAmount: model.totalBetAmount,
              permittedAmount: model.permittedAmount,
              status: model.status,
              betTime: model.betTime,
            ),
            mode: InsertMode.insertOrReplace,
          );
        }
      });
    });
  }

  Future<List<ThreedNumberModel>> _fetchFromLocal({
    required int page,
    required int size,
  }) async {
    final query = _db.select(_db.threedNumbers)
      ..limit(size, offset: page * size);

    final localData = await query.get();

    return localData.map((dbRow) {
      return ThreedNumberModel(
        id: dbRow.id,
        betDate: dbRow.betDate,
        number: dbRow.number,
        totalBetAmount: dbRow.totalBetAmount,
        permittedAmount: dbRow.permittedAmount,
        status: dbRow.status,
        betTime: dbRow.betTime,
      );
    }).toList();
  }
}

final threedNumberRepositoryProvider = Provider<ThreedNumberRepository>((ref) {
  final db = ref.read(databaseProvider);
  final apiService = ref.read(apiServiceProvider);
  return ThreedNumberRepository(db, apiService);
});
