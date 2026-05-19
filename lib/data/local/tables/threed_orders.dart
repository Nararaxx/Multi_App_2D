import 'package:drift/drift.dart';

class ThreedOrders extends Table {
  TextColumn get orderNumber => text()();
  TextColumn get userId => text().nullable()();
  TextColumn get username => text().nullable()();
  TextColumn get phoneNumber => text().nullable()();
  TextColumn get betDate => text().nullable()();
  TextColumn get betTime => text().nullable()();
  TextColumn get count => text().nullable()();
  RealColumn get amount => real().nullable()();
  RealColumn get winAmount => real().nullable()();
  TextColumn get createdAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {orderNumber};
}

class ThreedOrderedBetItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get number => text().nullable()();
  RealColumn get amount => real().nullable()();
  TextColumn get status => text().nullable()();
  RealColumn get winAmount => real().nullable()();

  TextColumn get orderNumber => text()
      .references(ThreedOrders, #orderNumber, onDelete: KeyAction.cascade)();
}