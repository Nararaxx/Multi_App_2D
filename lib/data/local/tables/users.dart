import 'package:drift/drift.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get username => text()();
  TextColumn get phoneNumber => text()();
  TextColumn get invitedBy => text().nullable()();
  TextColumn get status => text()();
  TextColumn get role => text()();
  TextColumn get invitationCode => text()();
  RealColumn get balance => real().withDefault(const Constant(0.0))();
  
  RealColumn get totalTwoDBetAmount => real().withDefault(const Constant(0.0))();
  RealColumn get totalTwoDRewardAmount => real().withDefault(const Constant(0.0))();
  RealColumn get twoDWinRate => real().withDefault(const Constant(0.0))();
  RealColumn get totalThreeDBetAmount => real().withDefault(const Constant(0.0))();
  RealColumn get totalThreeDRewardAmount => real().withDefault(const Constant(0.0))();
  RealColumn get threeDWinRate => real().withDefault(const Constant(0.0))();
  
  TextColumn get createdAt => text()();
  TextColumn get updatedAt => text().nullable()();
  TextColumn get agentId => text().nullable()();

  TextColumn get userAccountTypeId => text().nullable().references(UserAccountTypes, #id)();

  @override
  Set<Column> get primaryKey => {id};
}

class UserAccountTypes extends Table {
  TextColumn get id => text()();
  RealColumn get twoDWinBetMultiplier => real().nullable()();
  RealColumn get nineThirtyWinBetMultiplier => real().nullable()();
  RealColumn get twelveZeroOneWinBetMultiplier => real().nullable()();
  RealColumn get twoWinBetMultiplier => real().nullable()();
  RealColumn get fourThirtyWinBetMultiplier => real().nullable()();
  RealColumn get twelveZeroSixWinBetMultiplier => real().nullable()();
  RealColumn get threeDWinBetMultiplier => real().nullable()();
  RealColumn get twoDCommissionPercentage => real().nullable()();
  RealColumn get threeDCommissionPercentage => real().nullable()();
  RealColumn get nineThirtyPermittedBetAmount => real().nullable()();
  RealColumn get twelveZeroOnePermittedBetAmount => real().nullable()();
  RealColumn get twoPermittedBetAmount => real().nullable()();
  RealColumn get fourThirtyPermittedBetAmount => real().nullable()();
  RealColumn get twelveZeroSixPermittedBetAmount => real().nullable()();
  RealColumn get threeDPermittedBetAmount => real().nullable()();
  TextColumn get status => text()();

  @override
  Set<Column> get primaryKey => {id};
}