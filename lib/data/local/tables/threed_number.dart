import 'package:drift/drift.dart';

enum BetNumberStatus {
  activated,
  deactivated,
}

class ThreedNumbers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get betDate => text()();
  TextColumn get number => text().withLength(min: 3, max: 3)();
  RealColumn get totalBetAmount => real()();
  RealColumn get permittedAmount => real()();
  IntColumn get status => intEnum<BetNumberStatus>()();
  TextColumn get betTime => text()();
}