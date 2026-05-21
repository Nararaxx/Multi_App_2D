import 'dart:io';
import 'package:base_2d3d_kit/data/local/tables/app_config.dart';
import 'package:base_2d3d_kit/data/local/tables/banners.dart';
import 'package:base_2d3d_kit/data/local/tables/notifications.dart';
import 'package:base_2d3d_kit/data/local/tables/payment_accounts.dart';
import 'package:base_2d3d_kit/data/local/tables/payment_methods.dart';
import 'package:base_2d3d_kit/data/local/tables/session.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_calendar.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_number.dart';
import 'package:base_2d3d_kit/data/local/tables/threed_orders.dart';
import 'package:base_2d3d_kit/data/local/tables/transactions.dart';
import 'package:base_2d3d_kit/data/local/tables/twod_calendar_bets.dart';
import 'package:base_2d3d_kit/data/local/tables/twod_orders.dart';
import 'package:base_2d3d_kit/data/local/tables/users.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    UserAccountTypes,
    Session,
    Banners,
    ThreedNumbers,
    AppConfig,
    ThreedOrders,
    ThreedOrderedBetItems,
    TwodOrders,
    TwodOrderedBetItems,
    PaymentMethods,
    PaymentAccounts,
    Transactions,
    TwodCalendarBets,
    TwodLuckyNumbers,
    ThreedCalendarMonths,
    ThreedLuckyNumbers,
    Notifications
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
