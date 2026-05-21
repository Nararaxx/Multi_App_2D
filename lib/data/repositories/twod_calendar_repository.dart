import 'package:base_2d3d_kit/data/local/app_database.dart';
import 'package:base_2d3d_kit/models/twod_calendar_data_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';

class TwodCalendarRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  TwodCalendarRepository(this._db, this._apiService);
  Future<List<TwodCalendarDataModel>> fetchCalendarData(String month) async {
    try {
      final response = await _apiService.get(
        '/user/lucky-number/history/two-d',
        queryParameters: {'month': month},
      );

      final List data = response.data["data"];
      final calendarDataList = data
          .map((e) => TwodCalendarDataModel.fromJson(e))
          .toList();

      await _syncLocalDatabase(calendarDataList, month);

      return calendarDataList;
    } catch (e) {
      return await _fetchFromLocal(month);
    }
  }

  Future<void> _syncLocalDatabase(
    List<TwodCalendarDataModel> calendarDataList,
    String month,
  ) async {
    await _db.transaction(() async {
      await (_db.delete(_db.twodCalendarBets)
            ..where((t) => t.betDate.like('$month%')))
          .go();

      await _db.batch((batch) {
        for (var data in calendarDataList) {
          batch.insert(
            _db.twodCalendarBets,
            TwodCalendarBetsCompanion.insert(betDate: data.betDate),
            mode: InsertMode.insertOrReplace,
          );
          for (var item in data.lucyNumberList) {
            batch.insert(
              _db.twodLuckyNumbers,
              TwodLuckyNumbersCompanion.insert(
                betDate: data.betDate,
                betTime: item.betTime,
                luckyNumber: Value.absentIfNull(item.luckyNumber),
                modernNumber: Value.absentIfNull(item.modernNumber),
                internetNumber: Value.absentIfNull(item.internetNumber),
                setColumn: Value.absentIfNull(item.set),
                value: Value.absentIfNull(item.value),
              ),
              mode: InsertMode.insertOrReplace,
            );
          }
        }
      });
    });
  }

  Future<List<TwodCalendarDataModel>> _fetchFromLocal(String month) async {
    final query = _db.select(_db.twodCalendarBets).join([
      leftOuterJoin(
        _db.twodLuckyNumbers,
        _db.twodLuckyNumbers.betDate.equalsExp(_db.twodCalendarBets.betDate),
      ),
    ])..where(_db.twodCalendarBets.betDate.like('$month%'));

    final rows = await query.get();

    final Map<String, TwodCalendarDataModelBuilder> groupedData = {};

    for (final row in rows) {
      final betRow = row.readTable(_db.twodCalendarBets);
      final luckyRow = row.readTableOrNull(_db.twodLuckyNumbers);

      final dateKey = betRow.betDate;
      if (!groupedData.containsKey(dateKey)) {
        groupedData[dateKey] = TwodCalendarDataModelBuilder(
          betDate: DateTime.tryParse(betRow.betDate),
          luckyNumberList: [],
        );
      }

      if (luckyRow != null) {
        groupedData[dateKey]!.luckyNumberList.add(
          TwodLuckyNumber(
            id: luckyRow.id,
            betTime: luckyRow.betTime,
            luckyNumber: luckyRow.luckyNumber,
            modernNumber: luckyRow.modernNumber,
            internetNumber: luckyRow.internetNumber,
            setColumn: luckyRow.setColumn,
            value: luckyRow.value,
            betDate: luckyRow.betDate,
          ),
        );
      }
    }

    return groupedData.values
        .map(
          (b) => TwodCalendarDataModel(
            betDate: b.betDate.toString(),
            lucyNumberList: b.luckyNumberList.map((luckyRow) {
              return TwodLuckyNumberModel(
                betTime: luckyRow.betTime,
                luckyNumber: luckyRow.luckyNumber,
                modernNumber: luckyRow.modernNumber,
                internetNumber: luckyRow.internetNumber,
                set: luckyRow.setColumn,
                value: luckyRow.value,
              );
            }).toList(),
          ),
        )
        .toList();
  }
}

class TwodCalendarDataModelBuilder {
  final DateTime? betDate;
  final List<TwodLuckyNumber> luckyNumberList;

  TwodCalendarDataModelBuilder({this.betDate, required this.luckyNumberList});
}