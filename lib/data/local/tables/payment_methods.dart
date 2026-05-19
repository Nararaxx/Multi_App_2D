import 'package:drift/drift.dart';

class PaymentMethods extends Table {
  IntColumn get id => integer()();
  IntColumn get version => integer()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get createdBy => text()();
  TextColumn get updatedBy => text()();
  TextColumn get paymentName => text()();
  TextColumn get imgUrl => text()();
  TextColumn get paymentType => text()();
  TextColumn get agentId => text()();
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}