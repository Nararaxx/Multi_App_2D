import 'package:drift/drift.dart';

class TwodCalendarBets extends Table {
  TextColumn get betDate => text()();

  @override
  Set<Column> get primaryKey => {betDate};
}

class TwodLuckyNumbers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get betDate => text().references(TwodCalendarBets, #betDate, onDelete: KeyAction.cascade)();
  TextColumn get betTime => text()();
  TextColumn get luckyNumber => text().nullable()();
  TextColumn get modernNumber => text().nullable()();
  TextColumn get internetNumber => text().nullable()();
  TextColumn get setColumn => text().named('set').nullable()();
  TextColumn get value => text().nullable()();
}