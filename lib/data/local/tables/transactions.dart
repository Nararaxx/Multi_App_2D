import 'package:drift/drift.dart';

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement().nullable()();
  TextColumn get userId => text()();
  TextColumn get username => text()();
  TextColumn get phoneNumber => text()();
  RealColumn get amount => real()();
  TextColumn get paymentName => text()();
  TextColumn get status => text()();
  TextColumn get transactionType => text()();

  TextColumn get paymentNumber => text().nullable()();
  TextColumn get paymentAdminName => text().nullable()();
  TextColumn get transactionCode => text().nullable()();

  TextColumn get accountName => text()();
  TextColumn get accountNumber => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  TextColumn get createdBy => text()();
  TextColumn get updatedBy => text()();

  DateTimeColumn get depositDateTime => dateTime().nullable()();
}
