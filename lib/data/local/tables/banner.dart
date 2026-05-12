import 'package:drift/drift.dart';

class Banner extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get imgUrl => text()();
  TextColumn get link => text()();
  TextColumn get content => text().nullable()();


  IntColumn get priority => integer().withDefault(const Constant(0))();
}