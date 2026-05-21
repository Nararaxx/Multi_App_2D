import 'package:drift/drift.dart';

class ThreedCalendarMonths extends Table {
  IntColumn get month => integer()();

  @override
  Set<Column> get primaryKey => {month};
}

class ThreedLuckyNumbers extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  IntColumn get monthId => integer().references(ThreedCalendarMonths, #month, onDelete: KeyAction.cascade)();
  
  TextColumn get betDate => text().nullable()();
  TextColumn get luckyNumber => text().nullable()();
}