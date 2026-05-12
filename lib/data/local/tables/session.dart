import 'package:drift/drift.dart';

class Session extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  TextColumn get betTime => text()();
  TextColumn get betTimeStr => text()();
  TextColumn get betDate => text()();
  TextColumn get closTime => text()();
  TextColumn get nextSessionDate => text()();
  TextColumn get status => text()(); // stred as string
  TextColumn get luckyNumber => text().nullable()();
  TextColumn get set => text().nullable()();
  TextColumn get value => text().nullable()();
  TextColumn get modern => text().nullable()();
  TextColumn get internet => text().nullable()();
  TextColumn get threeDDisplayNumber => text().nullable()();
}