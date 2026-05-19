import 'package:drift/drift.dart';

class PaymentAccounts extends Table {
  IntColumn get id => integer()();
  TextColumn get paymentName => text()();
  TextColumn get imgUrl => text()();
  TextColumn get paymentNumber => text()();
  TextColumn get paymentAdminName => text()();
  TextColumn get paymentType => text()();
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}