import 'package:drift/drift.dart';

class Notifications extends Table {
  IntColumn get id => integer()();
  
  IntColumn get version => integer().nullable()();
  TextColumn get createdAt => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  TextColumn get updatedBy => text().nullable()();
  
  TextColumn get title => text().nullable()();
  TextColumn get content => text().nullable()();
  TextColumn get image => text().nullable()();
  
  TextColumn get notificationType => text().nullable()(); 
  TextColumn get userId => text().nullable()();
  TextColumn get sendNotificationId => text().nullable()();
  
  BoolColumn get read => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}