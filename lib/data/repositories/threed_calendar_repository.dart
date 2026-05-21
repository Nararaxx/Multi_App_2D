import 'package:base_2d3d_kit/models/threed_calendar_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import 'package:base_2d3d_kit/data/local/app_database.dart';

class ThreedCalendarRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  ThreedCalendarRepository(this._db, this._apiService);

  Future<List<ThreedCalendarDataModel>> fetchCalendarData(String year) async {
    try {
      final response = await _apiService.get(
        '/user/lucky-number/history/three-d',
        queryParameters: {'year': year},
      );

      final List data = response.data["data"];
      final calendarDataList = data
          .map((e) => ThreedCalendarDataModel.fromJson(e))
          .toList();

      await _syncLocalDatabase(calendarDataList, year);

      return calendarDataList;
    } catch (e) {
      return await _fetchFromLocal(year);
    }
  }

  Future<void> _syncLocalDatabase(
    List<ThreedCalendarDataModel> calendarDataList,
    String year,
  ) async {
    final intYear = int.tryParse(year) ?? DateTime.now().year;
    // ဥပမာ - ၂၀၂၆ ခုနှစ်ဆိုရင် ၂၀၂၆၀၁ ကနေ ၂၀၂၆၁၂ အထိ သတ်မှတ်ပါတယ်
    final startMonth = intYear * 100 + 1;
    final endMonth = intYear * 100 + 12;

    await _db.transaction(() async {
      await (_db.delete(
        _db.threedCalendarMonths,
      )..where((t) => t.month.isBetweenValues(startMonth, endMonth))).go();

      for (var dataModel in calendarDataList) {
        if (dataModel.month == null) continue;

        final parsedMonthValue =
            int.tryParse(dataModel.month.toString()) ?? startMonth;

        await _db
            .into(_db.threedCalendarMonths)
            .insert(
              ThreedCalendarMonthsCompanion.insert(
                month: Value(parsedMonthValue),
              ),
              mode: InsertMode.insertOrReplace,
            );

        await _db.batch((batch) {
          for (var item in dataModel.luckyNumberList) {
            batch.insert(
              _db.threedLuckyNumbers,
              ThreedLuckyNumbersCompanion.insert(
                monthId: parsedMonthValue,
                betDate: Value.absentIfNull(item.betDate),
                luckyNumber: Value.absentIfNull(item.luckyNumber),
              ),
              mode: InsertMode.insertOrReplace,
            );
          }
        });
      }
    });
  }

  Future<List<ThreedCalendarDataModel>> _fetchFromLocal(String year) async {
    final intYear = int.tryParse(year) ?? DateTime.now().year;
    final startMonth = intYear * 100 + 1;
    final endMonth = intYear * 100 + 12;

    final query =
        _db.select(_db.threedCalendarMonths).join([
          leftOuterJoin(
            _db.threedLuckyNumbers,
            _db.threedLuckyNumbers.monthId.equalsExp(
              _db.threedCalendarMonths.month,
            ),
          ),
        ])..where(
          _db.threedCalendarMonths.month.isBetweenValues(startMonth, endMonth),
        );

    final rows = await query.get();
    if (rows.isEmpty) return [];

    final Map<String, List<ThreedLuckyNumberModel>> groupedLuckyNumbers = {};

    for (final row in rows) {
      final monthRow = row.readTable(_db.threedCalendarMonths);
      final luckyRow = row.readTableOrNull(_db.threedLuckyNumbers);
      final monthKey = monthRow.month.toString();

      if (!groupedLuckyNumbers.containsKey(monthKey)) {
        groupedLuckyNumbers[monthKey] = [];
      }

      if (luckyRow != null) {
        groupedLuckyNumbers[monthKey]!.add(
          ThreedLuckyNumberModel(
            betDate: luckyRow.betDate,
            luckyNumber: luckyRow.luckyNumber,
          ),
        );
      }
    }

    return groupedLuckyNumbers.entries.map((entry) {
      return ThreedCalendarDataModel(
        month: int.parse(entry.key),
        luckyNumberList: entry.value,
      );
    }).toList();
  }
}
