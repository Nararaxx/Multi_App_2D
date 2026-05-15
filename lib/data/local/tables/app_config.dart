import 'package:drift/drift.dart';

class AppConfig extends Table {
  IntColumn get id => integer().autoIncrement()();

  // Social & Help links
  TextColumn get viber => text().nullable()();
  TextColumn get telegram => text().nullable()();
  TextColumn get howToVideo => text().nullable()();
  TextColumn get howToPlay => text().nullable()();
  TextColumn get cashInVideo => text().nullable()();
  TextColumn get cashOutVideo => text().nullable()();

  // Localized Messages (Burmese Content)
  TextColumn get serviceTime => text().nullable()();
  TextColumn get cashInSuccessMessage => text().nullable()();
  TextColumn get cashOutSuccessMessage => text().nullable()();

  // Policies & Store links
  TextColumn get termsAndCondition => text().nullable()();
  TextColumn get privacyPolicy => text().nullable()();
  TextColumn get accountDeletion => text().nullable()();
  TextColumn get appUrl => text().nullable()();
  TextColumn get playStoreUrl => text().nullable()();

  // App Flags & Numeric limits
  BoolColumn get displayWinner => boolean().withDefault(const Constant(false))();
  IntColumn get depositMinAmount => integer().withDefault(const Constant(0))();
  IntColumn get depositMaxAmount => integer().withDefault(const Constant(0))();
  IntColumn get withdrawMinAmount => integer().withDefault(const Constant(0))();
  IntColumn get withdrawMaxAmount => integer().withDefault(const Constant(0))();
}