import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import '../local/app_database.dart';

class SessionRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  SessionRepository(this._db, this._apiService);

  Future<List<SessionModel>> fetchSessions() async {
    try {
      final response = await _apiService.get('/user/home/sessions');
      final List data = response.data["data"];

      final sessions = data.map((e) => SessionModel.fromJson(e)).toList();

      await _syncLocalDatabase(sessions);

      return sessions;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(List<SessionModel> sessions) async {
    await _db.transaction(() async {
      await _db.delete(_db.session).go();
      await _db.batch((batch) {
        for (var model in sessions) {
          batch.insertAllOnConflictUpdate(_db.session, [
            SessionCompanion.insert(
              betTime: model.betTime,
              betTimeStr: model.betTimeStr,
              betDate: model.betDate,
              closTime: model.closTime,
              nextSessionDate: model.nextSessionDate,
              status: model.status == SessionStatus.open ? "OPEN" : "CLOSED",
              luckyNumber: Value(model.luckyNumber),
              set: Value(model.set),
              value: Value(model.value),
            ),
          ]);
        }
      });
    });
  }

  Future<List<SessionModel>> _fetchFromLocal() async {
    final localData = await _db.select(_db.session).get();
    return localData.map((dbRow) {
      return SessionModel(
        betTime: dbRow.betTime,
        betTimeStr: dbRow.betTimeStr,
        betDate: dbRow.betDate,
        closTime: dbRow.closTime,
        nextSessionDate: dbRow.nextSessionDate,
        status: dbRow.status == "OPEN"
            ? SessionStatus.open
            : SessionStatus.closed,
        luckyNumber: dbRow.luckyNumber,
        set: dbRow.set,
        value: dbRow.value,
      );
    }).toList();
  }
}
