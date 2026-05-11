import 'package:drift/drift.dart';

class Course extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  
  @override
  Set<Column> get primaryKey => {id};
}