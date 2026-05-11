import 'package:drift/drift.dart';

class User extends Table {
  TextColumn get id => text()();
  TextColumn get username => text()();
  TextColumn get phoneNumber => text()();
  TextColumn get invitedBy => text().nullable()();
  TextColumn get status => text()();
  TextColumn get role => text()();
  TextColumn get invitationCode => text()();
  RealColumn get balance => real().withDefault(const Constant(0.0))();
  RealColumn get twoDWinRate => real().withDefault(const Constant(0.0))();
  RealColumn get threeDWinRate => real().withDefault(const Constant(0.0))();
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get agentId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}