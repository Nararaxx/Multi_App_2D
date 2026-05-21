// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserAccountTypesTable extends UserAccountTypes
    with TableInfo<$UserAccountTypesTable, UserAccountType> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserAccountTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _twoDWinBetMultiplierMeta =
      const VerificationMeta('twoDWinBetMultiplier');
  @override
  late final GeneratedColumn<double> twoDWinBetMultiplier =
      GeneratedColumn<double>(
        'two_d_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nineThirtyWinBetMultiplierMeta =
      const VerificationMeta('nineThirtyWinBetMultiplier');
  @override
  late final GeneratedColumn<double> nineThirtyWinBetMultiplier =
      GeneratedColumn<double>(
        'nine_thirty_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twelveZeroOneWinBetMultiplierMeta =
      const VerificationMeta('twelveZeroOneWinBetMultiplier');
  @override
  late final GeneratedColumn<double> twelveZeroOneWinBetMultiplier =
      GeneratedColumn<double>(
        'twelve_zero_one_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twoWinBetMultiplierMeta =
      const VerificationMeta('twoWinBetMultiplier');
  @override
  late final GeneratedColumn<double> twoWinBetMultiplier =
      GeneratedColumn<double>(
        'two_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fourThirtyWinBetMultiplierMeta =
      const VerificationMeta('fourThirtyWinBetMultiplier');
  @override
  late final GeneratedColumn<double> fourThirtyWinBetMultiplier =
      GeneratedColumn<double>(
        'four_thirty_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twelveZeroSixWinBetMultiplierMeta =
      const VerificationMeta('twelveZeroSixWinBetMultiplier');
  @override
  late final GeneratedColumn<double> twelveZeroSixWinBetMultiplier =
      GeneratedColumn<double>(
        'twelve_zero_six_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _threeDWinBetMultiplierMeta =
      const VerificationMeta('threeDWinBetMultiplier');
  @override
  late final GeneratedColumn<double> threeDWinBetMultiplier =
      GeneratedColumn<double>(
        'three_d_win_bet_multiplier',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twoDCommissionPercentageMeta =
      const VerificationMeta('twoDCommissionPercentage');
  @override
  late final GeneratedColumn<double> twoDCommissionPercentage =
      GeneratedColumn<double>(
        'two_d_commission_percentage',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _threeDCommissionPercentageMeta =
      const VerificationMeta('threeDCommissionPercentage');
  @override
  late final GeneratedColumn<double> threeDCommissionPercentage =
      GeneratedColumn<double>(
        'three_d_commission_percentage',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nineThirtyPermittedBetAmountMeta =
      const VerificationMeta('nineThirtyPermittedBetAmount');
  @override
  late final GeneratedColumn<double> nineThirtyPermittedBetAmount =
      GeneratedColumn<double>(
        'nine_thirty_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twelveZeroOnePermittedBetAmountMeta =
      const VerificationMeta('twelveZeroOnePermittedBetAmount');
  @override
  late final GeneratedColumn<double> twelveZeroOnePermittedBetAmount =
      GeneratedColumn<double>(
        'twelve_zero_one_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twoPermittedBetAmountMeta =
      const VerificationMeta('twoPermittedBetAmount');
  @override
  late final GeneratedColumn<double> twoPermittedBetAmount =
      GeneratedColumn<double>(
        'two_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fourThirtyPermittedBetAmountMeta =
      const VerificationMeta('fourThirtyPermittedBetAmount');
  @override
  late final GeneratedColumn<double> fourThirtyPermittedBetAmount =
      GeneratedColumn<double>(
        'four_thirty_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _twelveZeroSixPermittedBetAmountMeta =
      const VerificationMeta('twelveZeroSixPermittedBetAmount');
  @override
  late final GeneratedColumn<double> twelveZeroSixPermittedBetAmount =
      GeneratedColumn<double>(
        'twelve_zero_six_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _threeDPermittedBetAmountMeta =
      const VerificationMeta('threeDPermittedBetAmount');
  @override
  late final GeneratedColumn<double> threeDPermittedBetAmount =
      GeneratedColumn<double>(
        'three_d_permitted_bet_amount',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    twoDWinBetMultiplier,
    nineThirtyWinBetMultiplier,
    twelveZeroOneWinBetMultiplier,
    twoWinBetMultiplier,
    fourThirtyWinBetMultiplier,
    twelveZeroSixWinBetMultiplier,
    threeDWinBetMultiplier,
    twoDCommissionPercentage,
    threeDCommissionPercentage,
    nineThirtyPermittedBetAmount,
    twelveZeroOnePermittedBetAmount,
    twoPermittedBetAmount,
    fourThirtyPermittedBetAmount,
    twelveZeroSixPermittedBetAmount,
    threeDPermittedBetAmount,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_account_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserAccountType> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('two_d_win_bet_multiplier')) {
      context.handle(
        _twoDWinBetMultiplierMeta,
        twoDWinBetMultiplier.isAcceptableOrUnknown(
          data['two_d_win_bet_multiplier']!,
          _twoDWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('nine_thirty_win_bet_multiplier')) {
      context.handle(
        _nineThirtyWinBetMultiplierMeta,
        nineThirtyWinBetMultiplier.isAcceptableOrUnknown(
          data['nine_thirty_win_bet_multiplier']!,
          _nineThirtyWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('twelve_zero_one_win_bet_multiplier')) {
      context.handle(
        _twelveZeroOneWinBetMultiplierMeta,
        twelveZeroOneWinBetMultiplier.isAcceptableOrUnknown(
          data['twelve_zero_one_win_bet_multiplier']!,
          _twelveZeroOneWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('two_win_bet_multiplier')) {
      context.handle(
        _twoWinBetMultiplierMeta,
        twoWinBetMultiplier.isAcceptableOrUnknown(
          data['two_win_bet_multiplier']!,
          _twoWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('four_thirty_win_bet_multiplier')) {
      context.handle(
        _fourThirtyWinBetMultiplierMeta,
        fourThirtyWinBetMultiplier.isAcceptableOrUnknown(
          data['four_thirty_win_bet_multiplier']!,
          _fourThirtyWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('twelve_zero_six_win_bet_multiplier')) {
      context.handle(
        _twelveZeroSixWinBetMultiplierMeta,
        twelveZeroSixWinBetMultiplier.isAcceptableOrUnknown(
          data['twelve_zero_six_win_bet_multiplier']!,
          _twelveZeroSixWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('three_d_win_bet_multiplier')) {
      context.handle(
        _threeDWinBetMultiplierMeta,
        threeDWinBetMultiplier.isAcceptableOrUnknown(
          data['three_d_win_bet_multiplier']!,
          _threeDWinBetMultiplierMeta,
        ),
      );
    }
    if (data.containsKey('two_d_commission_percentage')) {
      context.handle(
        _twoDCommissionPercentageMeta,
        twoDCommissionPercentage.isAcceptableOrUnknown(
          data['two_d_commission_percentage']!,
          _twoDCommissionPercentageMeta,
        ),
      );
    }
    if (data.containsKey('three_d_commission_percentage')) {
      context.handle(
        _threeDCommissionPercentageMeta,
        threeDCommissionPercentage.isAcceptableOrUnknown(
          data['three_d_commission_percentage']!,
          _threeDCommissionPercentageMeta,
        ),
      );
    }
    if (data.containsKey('nine_thirty_permitted_bet_amount')) {
      context.handle(
        _nineThirtyPermittedBetAmountMeta,
        nineThirtyPermittedBetAmount.isAcceptableOrUnknown(
          data['nine_thirty_permitted_bet_amount']!,
          _nineThirtyPermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('twelve_zero_one_permitted_bet_amount')) {
      context.handle(
        _twelveZeroOnePermittedBetAmountMeta,
        twelveZeroOnePermittedBetAmount.isAcceptableOrUnknown(
          data['twelve_zero_one_permitted_bet_amount']!,
          _twelveZeroOnePermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('two_permitted_bet_amount')) {
      context.handle(
        _twoPermittedBetAmountMeta,
        twoPermittedBetAmount.isAcceptableOrUnknown(
          data['two_permitted_bet_amount']!,
          _twoPermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('four_thirty_permitted_bet_amount')) {
      context.handle(
        _fourThirtyPermittedBetAmountMeta,
        fourThirtyPermittedBetAmount.isAcceptableOrUnknown(
          data['four_thirty_permitted_bet_amount']!,
          _fourThirtyPermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('twelve_zero_six_permitted_bet_amount')) {
      context.handle(
        _twelveZeroSixPermittedBetAmountMeta,
        twelveZeroSixPermittedBetAmount.isAcceptableOrUnknown(
          data['twelve_zero_six_permitted_bet_amount']!,
          _twelveZeroSixPermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('three_d_permitted_bet_amount')) {
      context.handle(
        _threeDPermittedBetAmountMeta,
        threeDPermittedBetAmount.isAcceptableOrUnknown(
          data['three_d_permitted_bet_amount']!,
          _threeDPermittedBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserAccountType map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserAccountType(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      twoDWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_d_win_bet_multiplier'],
      ),
      nineThirtyWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nine_thirty_win_bet_multiplier'],
      ),
      twelveZeroOneWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}twelve_zero_one_win_bet_multiplier'],
      ),
      twoWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_win_bet_multiplier'],
      ),
      fourThirtyWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}four_thirty_win_bet_multiplier'],
      ),
      twelveZeroSixWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}twelve_zero_six_win_bet_multiplier'],
      ),
      threeDWinBetMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}three_d_win_bet_multiplier'],
      ),
      twoDCommissionPercentage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_d_commission_percentage'],
      ),
      threeDCommissionPercentage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}three_d_commission_percentage'],
      ),
      nineThirtyPermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nine_thirty_permitted_bet_amount'],
      ),
      twelveZeroOnePermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}twelve_zero_one_permitted_bet_amount'],
      ),
      twoPermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_permitted_bet_amount'],
      ),
      fourThirtyPermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}four_thirty_permitted_bet_amount'],
      ),
      twelveZeroSixPermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}twelve_zero_six_permitted_bet_amount'],
      ),
      threeDPermittedBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}three_d_permitted_bet_amount'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $UserAccountTypesTable createAlias(String alias) {
    return $UserAccountTypesTable(attachedDatabase, alias);
  }
}

class UserAccountType extends DataClass implements Insertable<UserAccountType> {
  final String id;
  final double? twoDWinBetMultiplier;
  final double? nineThirtyWinBetMultiplier;
  final double? twelveZeroOneWinBetMultiplier;
  final double? twoWinBetMultiplier;
  final double? fourThirtyWinBetMultiplier;
  final double? twelveZeroSixWinBetMultiplier;
  final double? threeDWinBetMultiplier;
  final double? twoDCommissionPercentage;
  final double? threeDCommissionPercentage;
  final double? nineThirtyPermittedBetAmount;
  final double? twelveZeroOnePermittedBetAmount;
  final double? twoPermittedBetAmount;
  final double? fourThirtyPermittedBetAmount;
  final double? twelveZeroSixPermittedBetAmount;
  final double? threeDPermittedBetAmount;
  final String status;
  const UserAccountType({
    required this.id,
    this.twoDWinBetMultiplier,
    this.nineThirtyWinBetMultiplier,
    this.twelveZeroOneWinBetMultiplier,
    this.twoWinBetMultiplier,
    this.fourThirtyWinBetMultiplier,
    this.twelveZeroSixWinBetMultiplier,
    this.threeDWinBetMultiplier,
    this.twoDCommissionPercentage,
    this.threeDCommissionPercentage,
    this.nineThirtyPermittedBetAmount,
    this.twelveZeroOnePermittedBetAmount,
    this.twoPermittedBetAmount,
    this.fourThirtyPermittedBetAmount,
    this.twelveZeroSixPermittedBetAmount,
    this.threeDPermittedBetAmount,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || twoDWinBetMultiplier != null) {
      map['two_d_win_bet_multiplier'] = Variable<double>(twoDWinBetMultiplier);
    }
    if (!nullToAbsent || nineThirtyWinBetMultiplier != null) {
      map['nine_thirty_win_bet_multiplier'] = Variable<double>(
        nineThirtyWinBetMultiplier,
      );
    }
    if (!nullToAbsent || twelveZeroOneWinBetMultiplier != null) {
      map['twelve_zero_one_win_bet_multiplier'] = Variable<double>(
        twelveZeroOneWinBetMultiplier,
      );
    }
    if (!nullToAbsent || twoWinBetMultiplier != null) {
      map['two_win_bet_multiplier'] = Variable<double>(twoWinBetMultiplier);
    }
    if (!nullToAbsent || fourThirtyWinBetMultiplier != null) {
      map['four_thirty_win_bet_multiplier'] = Variable<double>(
        fourThirtyWinBetMultiplier,
      );
    }
    if (!nullToAbsent || twelveZeroSixWinBetMultiplier != null) {
      map['twelve_zero_six_win_bet_multiplier'] = Variable<double>(
        twelveZeroSixWinBetMultiplier,
      );
    }
    if (!nullToAbsent || threeDWinBetMultiplier != null) {
      map['three_d_win_bet_multiplier'] = Variable<double>(
        threeDWinBetMultiplier,
      );
    }
    if (!nullToAbsent || twoDCommissionPercentage != null) {
      map['two_d_commission_percentage'] = Variable<double>(
        twoDCommissionPercentage,
      );
    }
    if (!nullToAbsent || threeDCommissionPercentage != null) {
      map['three_d_commission_percentage'] = Variable<double>(
        threeDCommissionPercentage,
      );
    }
    if (!nullToAbsent || nineThirtyPermittedBetAmount != null) {
      map['nine_thirty_permitted_bet_amount'] = Variable<double>(
        nineThirtyPermittedBetAmount,
      );
    }
    if (!nullToAbsent || twelveZeroOnePermittedBetAmount != null) {
      map['twelve_zero_one_permitted_bet_amount'] = Variable<double>(
        twelveZeroOnePermittedBetAmount,
      );
    }
    if (!nullToAbsent || twoPermittedBetAmount != null) {
      map['two_permitted_bet_amount'] = Variable<double>(twoPermittedBetAmount);
    }
    if (!nullToAbsent || fourThirtyPermittedBetAmount != null) {
      map['four_thirty_permitted_bet_amount'] = Variable<double>(
        fourThirtyPermittedBetAmount,
      );
    }
    if (!nullToAbsent || twelveZeroSixPermittedBetAmount != null) {
      map['twelve_zero_six_permitted_bet_amount'] = Variable<double>(
        twelveZeroSixPermittedBetAmount,
      );
    }
    if (!nullToAbsent || threeDPermittedBetAmount != null) {
      map['three_d_permitted_bet_amount'] = Variable<double>(
        threeDPermittedBetAmount,
      );
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  UserAccountTypesCompanion toCompanion(bool nullToAbsent) {
    return UserAccountTypesCompanion(
      id: Value(id),
      twoDWinBetMultiplier: twoDWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(twoDWinBetMultiplier),
      nineThirtyWinBetMultiplier:
          nineThirtyWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(nineThirtyWinBetMultiplier),
      twelveZeroOneWinBetMultiplier:
          twelveZeroOneWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(twelveZeroOneWinBetMultiplier),
      twoWinBetMultiplier: twoWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(twoWinBetMultiplier),
      fourThirtyWinBetMultiplier:
          fourThirtyWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(fourThirtyWinBetMultiplier),
      twelveZeroSixWinBetMultiplier:
          twelveZeroSixWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(twelveZeroSixWinBetMultiplier),
      threeDWinBetMultiplier: threeDWinBetMultiplier == null && nullToAbsent
          ? const Value.absent()
          : Value(threeDWinBetMultiplier),
      twoDCommissionPercentage: twoDCommissionPercentage == null && nullToAbsent
          ? const Value.absent()
          : Value(twoDCommissionPercentage),
      threeDCommissionPercentage:
          threeDCommissionPercentage == null && nullToAbsent
          ? const Value.absent()
          : Value(threeDCommissionPercentage),
      nineThirtyPermittedBetAmount:
          nineThirtyPermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(nineThirtyPermittedBetAmount),
      twelveZeroOnePermittedBetAmount:
          twelveZeroOnePermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(twelveZeroOnePermittedBetAmount),
      twoPermittedBetAmount: twoPermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(twoPermittedBetAmount),
      fourThirtyPermittedBetAmount:
          fourThirtyPermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(fourThirtyPermittedBetAmount),
      twelveZeroSixPermittedBetAmount:
          twelveZeroSixPermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(twelveZeroSixPermittedBetAmount),
      threeDPermittedBetAmount: threeDPermittedBetAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(threeDPermittedBetAmount),
      status: Value(status),
    );
  }

  factory UserAccountType.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserAccountType(
      id: serializer.fromJson<String>(json['id']),
      twoDWinBetMultiplier: serializer.fromJson<double?>(
        json['twoDWinBetMultiplier'],
      ),
      nineThirtyWinBetMultiplier: serializer.fromJson<double?>(
        json['nineThirtyWinBetMultiplier'],
      ),
      twelveZeroOneWinBetMultiplier: serializer.fromJson<double?>(
        json['twelveZeroOneWinBetMultiplier'],
      ),
      twoWinBetMultiplier: serializer.fromJson<double?>(
        json['twoWinBetMultiplier'],
      ),
      fourThirtyWinBetMultiplier: serializer.fromJson<double?>(
        json['fourThirtyWinBetMultiplier'],
      ),
      twelveZeroSixWinBetMultiplier: serializer.fromJson<double?>(
        json['twelveZeroSixWinBetMultiplier'],
      ),
      threeDWinBetMultiplier: serializer.fromJson<double?>(
        json['threeDWinBetMultiplier'],
      ),
      twoDCommissionPercentage: serializer.fromJson<double?>(
        json['twoDCommissionPercentage'],
      ),
      threeDCommissionPercentage: serializer.fromJson<double?>(
        json['threeDCommissionPercentage'],
      ),
      nineThirtyPermittedBetAmount: serializer.fromJson<double?>(
        json['nineThirtyPermittedBetAmount'],
      ),
      twelveZeroOnePermittedBetAmount: serializer.fromJson<double?>(
        json['twelveZeroOnePermittedBetAmount'],
      ),
      twoPermittedBetAmount: serializer.fromJson<double?>(
        json['twoPermittedBetAmount'],
      ),
      fourThirtyPermittedBetAmount: serializer.fromJson<double?>(
        json['fourThirtyPermittedBetAmount'],
      ),
      twelveZeroSixPermittedBetAmount: serializer.fromJson<double?>(
        json['twelveZeroSixPermittedBetAmount'],
      ),
      threeDPermittedBetAmount: serializer.fromJson<double?>(
        json['threeDPermittedBetAmount'],
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'twoDWinBetMultiplier': serializer.toJson<double?>(twoDWinBetMultiplier),
      'nineThirtyWinBetMultiplier': serializer.toJson<double?>(
        nineThirtyWinBetMultiplier,
      ),
      'twelveZeroOneWinBetMultiplier': serializer.toJson<double?>(
        twelveZeroOneWinBetMultiplier,
      ),
      'twoWinBetMultiplier': serializer.toJson<double?>(twoWinBetMultiplier),
      'fourThirtyWinBetMultiplier': serializer.toJson<double?>(
        fourThirtyWinBetMultiplier,
      ),
      'twelveZeroSixWinBetMultiplier': serializer.toJson<double?>(
        twelveZeroSixWinBetMultiplier,
      ),
      'threeDWinBetMultiplier': serializer.toJson<double?>(
        threeDWinBetMultiplier,
      ),
      'twoDCommissionPercentage': serializer.toJson<double?>(
        twoDCommissionPercentage,
      ),
      'threeDCommissionPercentage': serializer.toJson<double?>(
        threeDCommissionPercentage,
      ),
      'nineThirtyPermittedBetAmount': serializer.toJson<double?>(
        nineThirtyPermittedBetAmount,
      ),
      'twelveZeroOnePermittedBetAmount': serializer.toJson<double?>(
        twelveZeroOnePermittedBetAmount,
      ),
      'twoPermittedBetAmount': serializer.toJson<double?>(
        twoPermittedBetAmount,
      ),
      'fourThirtyPermittedBetAmount': serializer.toJson<double?>(
        fourThirtyPermittedBetAmount,
      ),
      'twelveZeroSixPermittedBetAmount': serializer.toJson<double?>(
        twelveZeroSixPermittedBetAmount,
      ),
      'threeDPermittedBetAmount': serializer.toJson<double?>(
        threeDPermittedBetAmount,
      ),
      'status': serializer.toJson<String>(status),
    };
  }

  UserAccountType copyWith({
    String? id,
    Value<double?> twoDWinBetMultiplier = const Value.absent(),
    Value<double?> nineThirtyWinBetMultiplier = const Value.absent(),
    Value<double?> twelveZeroOneWinBetMultiplier = const Value.absent(),
    Value<double?> twoWinBetMultiplier = const Value.absent(),
    Value<double?> fourThirtyWinBetMultiplier = const Value.absent(),
    Value<double?> twelveZeroSixWinBetMultiplier = const Value.absent(),
    Value<double?> threeDWinBetMultiplier = const Value.absent(),
    Value<double?> twoDCommissionPercentage = const Value.absent(),
    Value<double?> threeDCommissionPercentage = const Value.absent(),
    Value<double?> nineThirtyPermittedBetAmount = const Value.absent(),
    Value<double?> twelveZeroOnePermittedBetAmount = const Value.absent(),
    Value<double?> twoPermittedBetAmount = const Value.absent(),
    Value<double?> fourThirtyPermittedBetAmount = const Value.absent(),
    Value<double?> twelveZeroSixPermittedBetAmount = const Value.absent(),
    Value<double?> threeDPermittedBetAmount = const Value.absent(),
    String? status,
  }) => UserAccountType(
    id: id ?? this.id,
    twoDWinBetMultiplier: twoDWinBetMultiplier.present
        ? twoDWinBetMultiplier.value
        : this.twoDWinBetMultiplier,
    nineThirtyWinBetMultiplier: nineThirtyWinBetMultiplier.present
        ? nineThirtyWinBetMultiplier.value
        : this.nineThirtyWinBetMultiplier,
    twelveZeroOneWinBetMultiplier: twelveZeroOneWinBetMultiplier.present
        ? twelveZeroOneWinBetMultiplier.value
        : this.twelveZeroOneWinBetMultiplier,
    twoWinBetMultiplier: twoWinBetMultiplier.present
        ? twoWinBetMultiplier.value
        : this.twoWinBetMultiplier,
    fourThirtyWinBetMultiplier: fourThirtyWinBetMultiplier.present
        ? fourThirtyWinBetMultiplier.value
        : this.fourThirtyWinBetMultiplier,
    twelveZeroSixWinBetMultiplier: twelveZeroSixWinBetMultiplier.present
        ? twelveZeroSixWinBetMultiplier.value
        : this.twelveZeroSixWinBetMultiplier,
    threeDWinBetMultiplier: threeDWinBetMultiplier.present
        ? threeDWinBetMultiplier.value
        : this.threeDWinBetMultiplier,
    twoDCommissionPercentage: twoDCommissionPercentage.present
        ? twoDCommissionPercentage.value
        : this.twoDCommissionPercentage,
    threeDCommissionPercentage: threeDCommissionPercentage.present
        ? threeDCommissionPercentage.value
        : this.threeDCommissionPercentage,
    nineThirtyPermittedBetAmount: nineThirtyPermittedBetAmount.present
        ? nineThirtyPermittedBetAmount.value
        : this.nineThirtyPermittedBetAmount,
    twelveZeroOnePermittedBetAmount: twelveZeroOnePermittedBetAmount.present
        ? twelveZeroOnePermittedBetAmount.value
        : this.twelveZeroOnePermittedBetAmount,
    twoPermittedBetAmount: twoPermittedBetAmount.present
        ? twoPermittedBetAmount.value
        : this.twoPermittedBetAmount,
    fourThirtyPermittedBetAmount: fourThirtyPermittedBetAmount.present
        ? fourThirtyPermittedBetAmount.value
        : this.fourThirtyPermittedBetAmount,
    twelveZeroSixPermittedBetAmount: twelveZeroSixPermittedBetAmount.present
        ? twelveZeroSixPermittedBetAmount.value
        : this.twelveZeroSixPermittedBetAmount,
    threeDPermittedBetAmount: threeDPermittedBetAmount.present
        ? threeDPermittedBetAmount.value
        : this.threeDPermittedBetAmount,
    status: status ?? this.status,
  );
  UserAccountType copyWithCompanion(UserAccountTypesCompanion data) {
    return UserAccountType(
      id: data.id.present ? data.id.value : this.id,
      twoDWinBetMultiplier: data.twoDWinBetMultiplier.present
          ? data.twoDWinBetMultiplier.value
          : this.twoDWinBetMultiplier,
      nineThirtyWinBetMultiplier: data.nineThirtyWinBetMultiplier.present
          ? data.nineThirtyWinBetMultiplier.value
          : this.nineThirtyWinBetMultiplier,
      twelveZeroOneWinBetMultiplier: data.twelveZeroOneWinBetMultiplier.present
          ? data.twelveZeroOneWinBetMultiplier.value
          : this.twelveZeroOneWinBetMultiplier,
      twoWinBetMultiplier: data.twoWinBetMultiplier.present
          ? data.twoWinBetMultiplier.value
          : this.twoWinBetMultiplier,
      fourThirtyWinBetMultiplier: data.fourThirtyWinBetMultiplier.present
          ? data.fourThirtyWinBetMultiplier.value
          : this.fourThirtyWinBetMultiplier,
      twelveZeroSixWinBetMultiplier: data.twelveZeroSixWinBetMultiplier.present
          ? data.twelveZeroSixWinBetMultiplier.value
          : this.twelveZeroSixWinBetMultiplier,
      threeDWinBetMultiplier: data.threeDWinBetMultiplier.present
          ? data.threeDWinBetMultiplier.value
          : this.threeDWinBetMultiplier,
      twoDCommissionPercentage: data.twoDCommissionPercentage.present
          ? data.twoDCommissionPercentage.value
          : this.twoDCommissionPercentage,
      threeDCommissionPercentage: data.threeDCommissionPercentage.present
          ? data.threeDCommissionPercentage.value
          : this.threeDCommissionPercentage,
      nineThirtyPermittedBetAmount: data.nineThirtyPermittedBetAmount.present
          ? data.nineThirtyPermittedBetAmount.value
          : this.nineThirtyPermittedBetAmount,
      twelveZeroOnePermittedBetAmount:
          data.twelveZeroOnePermittedBetAmount.present
          ? data.twelveZeroOnePermittedBetAmount.value
          : this.twelveZeroOnePermittedBetAmount,
      twoPermittedBetAmount: data.twoPermittedBetAmount.present
          ? data.twoPermittedBetAmount.value
          : this.twoPermittedBetAmount,
      fourThirtyPermittedBetAmount: data.fourThirtyPermittedBetAmount.present
          ? data.fourThirtyPermittedBetAmount.value
          : this.fourThirtyPermittedBetAmount,
      twelveZeroSixPermittedBetAmount:
          data.twelveZeroSixPermittedBetAmount.present
          ? data.twelveZeroSixPermittedBetAmount.value
          : this.twelveZeroSixPermittedBetAmount,
      threeDPermittedBetAmount: data.threeDPermittedBetAmount.present
          ? data.threeDPermittedBetAmount.value
          : this.threeDPermittedBetAmount,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserAccountType(')
          ..write('id: $id, ')
          ..write('twoDWinBetMultiplier: $twoDWinBetMultiplier, ')
          ..write('nineThirtyWinBetMultiplier: $nineThirtyWinBetMultiplier, ')
          ..write(
            'twelveZeroOneWinBetMultiplier: $twelveZeroOneWinBetMultiplier, ',
          )
          ..write('twoWinBetMultiplier: $twoWinBetMultiplier, ')
          ..write('fourThirtyWinBetMultiplier: $fourThirtyWinBetMultiplier, ')
          ..write(
            'twelveZeroSixWinBetMultiplier: $twelveZeroSixWinBetMultiplier, ',
          )
          ..write('threeDWinBetMultiplier: $threeDWinBetMultiplier, ')
          ..write('twoDCommissionPercentage: $twoDCommissionPercentage, ')
          ..write('threeDCommissionPercentage: $threeDCommissionPercentage, ')
          ..write(
            'nineThirtyPermittedBetAmount: $nineThirtyPermittedBetAmount, ',
          )
          ..write(
            'twelveZeroOnePermittedBetAmount: $twelveZeroOnePermittedBetAmount, ',
          )
          ..write('twoPermittedBetAmount: $twoPermittedBetAmount, ')
          ..write(
            'fourThirtyPermittedBetAmount: $fourThirtyPermittedBetAmount, ',
          )
          ..write(
            'twelveZeroSixPermittedBetAmount: $twelveZeroSixPermittedBetAmount, ',
          )
          ..write('threeDPermittedBetAmount: $threeDPermittedBetAmount, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    twoDWinBetMultiplier,
    nineThirtyWinBetMultiplier,
    twelveZeroOneWinBetMultiplier,
    twoWinBetMultiplier,
    fourThirtyWinBetMultiplier,
    twelveZeroSixWinBetMultiplier,
    threeDWinBetMultiplier,
    twoDCommissionPercentage,
    threeDCommissionPercentage,
    nineThirtyPermittedBetAmount,
    twelveZeroOnePermittedBetAmount,
    twoPermittedBetAmount,
    fourThirtyPermittedBetAmount,
    twelveZeroSixPermittedBetAmount,
    threeDPermittedBetAmount,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserAccountType &&
          other.id == this.id &&
          other.twoDWinBetMultiplier == this.twoDWinBetMultiplier &&
          other.nineThirtyWinBetMultiplier == this.nineThirtyWinBetMultiplier &&
          other.twelveZeroOneWinBetMultiplier ==
              this.twelveZeroOneWinBetMultiplier &&
          other.twoWinBetMultiplier == this.twoWinBetMultiplier &&
          other.fourThirtyWinBetMultiplier == this.fourThirtyWinBetMultiplier &&
          other.twelveZeroSixWinBetMultiplier ==
              this.twelveZeroSixWinBetMultiplier &&
          other.threeDWinBetMultiplier == this.threeDWinBetMultiplier &&
          other.twoDCommissionPercentage == this.twoDCommissionPercentage &&
          other.threeDCommissionPercentage == this.threeDCommissionPercentage &&
          other.nineThirtyPermittedBetAmount ==
              this.nineThirtyPermittedBetAmount &&
          other.twelveZeroOnePermittedBetAmount ==
              this.twelveZeroOnePermittedBetAmount &&
          other.twoPermittedBetAmount == this.twoPermittedBetAmount &&
          other.fourThirtyPermittedBetAmount ==
              this.fourThirtyPermittedBetAmount &&
          other.twelveZeroSixPermittedBetAmount ==
              this.twelveZeroSixPermittedBetAmount &&
          other.threeDPermittedBetAmount == this.threeDPermittedBetAmount &&
          other.status == this.status);
}

class UserAccountTypesCompanion extends UpdateCompanion<UserAccountType> {
  final Value<String> id;
  final Value<double?> twoDWinBetMultiplier;
  final Value<double?> nineThirtyWinBetMultiplier;
  final Value<double?> twelveZeroOneWinBetMultiplier;
  final Value<double?> twoWinBetMultiplier;
  final Value<double?> fourThirtyWinBetMultiplier;
  final Value<double?> twelveZeroSixWinBetMultiplier;
  final Value<double?> threeDWinBetMultiplier;
  final Value<double?> twoDCommissionPercentage;
  final Value<double?> threeDCommissionPercentage;
  final Value<double?> nineThirtyPermittedBetAmount;
  final Value<double?> twelveZeroOnePermittedBetAmount;
  final Value<double?> twoPermittedBetAmount;
  final Value<double?> fourThirtyPermittedBetAmount;
  final Value<double?> twelveZeroSixPermittedBetAmount;
  final Value<double?> threeDPermittedBetAmount;
  final Value<String> status;
  final Value<int> rowid;
  const UserAccountTypesCompanion({
    this.id = const Value.absent(),
    this.twoDWinBetMultiplier = const Value.absent(),
    this.nineThirtyWinBetMultiplier = const Value.absent(),
    this.twelveZeroOneWinBetMultiplier = const Value.absent(),
    this.twoWinBetMultiplier = const Value.absent(),
    this.fourThirtyWinBetMultiplier = const Value.absent(),
    this.twelveZeroSixWinBetMultiplier = const Value.absent(),
    this.threeDWinBetMultiplier = const Value.absent(),
    this.twoDCommissionPercentage = const Value.absent(),
    this.threeDCommissionPercentage = const Value.absent(),
    this.nineThirtyPermittedBetAmount = const Value.absent(),
    this.twelveZeroOnePermittedBetAmount = const Value.absent(),
    this.twoPermittedBetAmount = const Value.absent(),
    this.fourThirtyPermittedBetAmount = const Value.absent(),
    this.twelveZeroSixPermittedBetAmount = const Value.absent(),
    this.threeDPermittedBetAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserAccountTypesCompanion.insert({
    required String id,
    this.twoDWinBetMultiplier = const Value.absent(),
    this.nineThirtyWinBetMultiplier = const Value.absent(),
    this.twelveZeroOneWinBetMultiplier = const Value.absent(),
    this.twoWinBetMultiplier = const Value.absent(),
    this.fourThirtyWinBetMultiplier = const Value.absent(),
    this.twelveZeroSixWinBetMultiplier = const Value.absent(),
    this.threeDWinBetMultiplier = const Value.absent(),
    this.twoDCommissionPercentage = const Value.absent(),
    this.threeDCommissionPercentage = const Value.absent(),
    this.nineThirtyPermittedBetAmount = const Value.absent(),
    this.twelveZeroOnePermittedBetAmount = const Value.absent(),
    this.twoPermittedBetAmount = const Value.absent(),
    this.fourThirtyPermittedBetAmount = const Value.absent(),
    this.twelveZeroSixPermittedBetAmount = const Value.absent(),
    this.threeDPermittedBetAmount = const Value.absent(),
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       status = Value(status);
  static Insertable<UserAccountType> custom({
    Expression<String>? id,
    Expression<double>? twoDWinBetMultiplier,
    Expression<double>? nineThirtyWinBetMultiplier,
    Expression<double>? twelveZeroOneWinBetMultiplier,
    Expression<double>? twoWinBetMultiplier,
    Expression<double>? fourThirtyWinBetMultiplier,
    Expression<double>? twelveZeroSixWinBetMultiplier,
    Expression<double>? threeDWinBetMultiplier,
    Expression<double>? twoDCommissionPercentage,
    Expression<double>? threeDCommissionPercentage,
    Expression<double>? nineThirtyPermittedBetAmount,
    Expression<double>? twelveZeroOnePermittedBetAmount,
    Expression<double>? twoPermittedBetAmount,
    Expression<double>? fourThirtyPermittedBetAmount,
    Expression<double>? twelveZeroSixPermittedBetAmount,
    Expression<double>? threeDPermittedBetAmount,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (twoDWinBetMultiplier != null)
        'two_d_win_bet_multiplier': twoDWinBetMultiplier,
      if (nineThirtyWinBetMultiplier != null)
        'nine_thirty_win_bet_multiplier': nineThirtyWinBetMultiplier,
      if (twelveZeroOneWinBetMultiplier != null)
        'twelve_zero_one_win_bet_multiplier': twelveZeroOneWinBetMultiplier,
      if (twoWinBetMultiplier != null)
        'two_win_bet_multiplier': twoWinBetMultiplier,
      if (fourThirtyWinBetMultiplier != null)
        'four_thirty_win_bet_multiplier': fourThirtyWinBetMultiplier,
      if (twelveZeroSixWinBetMultiplier != null)
        'twelve_zero_six_win_bet_multiplier': twelveZeroSixWinBetMultiplier,
      if (threeDWinBetMultiplier != null)
        'three_d_win_bet_multiplier': threeDWinBetMultiplier,
      if (twoDCommissionPercentage != null)
        'two_d_commission_percentage': twoDCommissionPercentage,
      if (threeDCommissionPercentage != null)
        'three_d_commission_percentage': threeDCommissionPercentage,
      if (nineThirtyPermittedBetAmount != null)
        'nine_thirty_permitted_bet_amount': nineThirtyPermittedBetAmount,
      if (twelveZeroOnePermittedBetAmount != null)
        'twelve_zero_one_permitted_bet_amount': twelveZeroOnePermittedBetAmount,
      if (twoPermittedBetAmount != null)
        'two_permitted_bet_amount': twoPermittedBetAmount,
      if (fourThirtyPermittedBetAmount != null)
        'four_thirty_permitted_bet_amount': fourThirtyPermittedBetAmount,
      if (twelveZeroSixPermittedBetAmount != null)
        'twelve_zero_six_permitted_bet_amount': twelveZeroSixPermittedBetAmount,
      if (threeDPermittedBetAmount != null)
        'three_d_permitted_bet_amount': threeDPermittedBetAmount,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserAccountTypesCompanion copyWith({
    Value<String>? id,
    Value<double?>? twoDWinBetMultiplier,
    Value<double?>? nineThirtyWinBetMultiplier,
    Value<double?>? twelveZeroOneWinBetMultiplier,
    Value<double?>? twoWinBetMultiplier,
    Value<double?>? fourThirtyWinBetMultiplier,
    Value<double?>? twelveZeroSixWinBetMultiplier,
    Value<double?>? threeDWinBetMultiplier,
    Value<double?>? twoDCommissionPercentage,
    Value<double?>? threeDCommissionPercentage,
    Value<double?>? nineThirtyPermittedBetAmount,
    Value<double?>? twelveZeroOnePermittedBetAmount,
    Value<double?>? twoPermittedBetAmount,
    Value<double?>? fourThirtyPermittedBetAmount,
    Value<double?>? twelveZeroSixPermittedBetAmount,
    Value<double?>? threeDPermittedBetAmount,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return UserAccountTypesCompanion(
      id: id ?? this.id,
      twoDWinBetMultiplier: twoDWinBetMultiplier ?? this.twoDWinBetMultiplier,
      nineThirtyWinBetMultiplier:
          nineThirtyWinBetMultiplier ?? this.nineThirtyWinBetMultiplier,
      twelveZeroOneWinBetMultiplier:
          twelveZeroOneWinBetMultiplier ?? this.twelveZeroOneWinBetMultiplier,
      twoWinBetMultiplier: twoWinBetMultiplier ?? this.twoWinBetMultiplier,
      fourThirtyWinBetMultiplier:
          fourThirtyWinBetMultiplier ?? this.fourThirtyWinBetMultiplier,
      twelveZeroSixWinBetMultiplier:
          twelveZeroSixWinBetMultiplier ?? this.twelveZeroSixWinBetMultiplier,
      threeDWinBetMultiplier:
          threeDWinBetMultiplier ?? this.threeDWinBetMultiplier,
      twoDCommissionPercentage:
          twoDCommissionPercentage ?? this.twoDCommissionPercentage,
      threeDCommissionPercentage:
          threeDCommissionPercentage ?? this.threeDCommissionPercentage,
      nineThirtyPermittedBetAmount:
          nineThirtyPermittedBetAmount ?? this.nineThirtyPermittedBetAmount,
      twelveZeroOnePermittedBetAmount:
          twelveZeroOnePermittedBetAmount ??
          this.twelveZeroOnePermittedBetAmount,
      twoPermittedBetAmount:
          twoPermittedBetAmount ?? this.twoPermittedBetAmount,
      fourThirtyPermittedBetAmount:
          fourThirtyPermittedBetAmount ?? this.fourThirtyPermittedBetAmount,
      twelveZeroSixPermittedBetAmount:
          twelveZeroSixPermittedBetAmount ??
          this.twelveZeroSixPermittedBetAmount,
      threeDPermittedBetAmount:
          threeDPermittedBetAmount ?? this.threeDPermittedBetAmount,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (twoDWinBetMultiplier.present) {
      map['two_d_win_bet_multiplier'] = Variable<double>(
        twoDWinBetMultiplier.value,
      );
    }
    if (nineThirtyWinBetMultiplier.present) {
      map['nine_thirty_win_bet_multiplier'] = Variable<double>(
        nineThirtyWinBetMultiplier.value,
      );
    }
    if (twelveZeroOneWinBetMultiplier.present) {
      map['twelve_zero_one_win_bet_multiplier'] = Variable<double>(
        twelveZeroOneWinBetMultiplier.value,
      );
    }
    if (twoWinBetMultiplier.present) {
      map['two_win_bet_multiplier'] = Variable<double>(
        twoWinBetMultiplier.value,
      );
    }
    if (fourThirtyWinBetMultiplier.present) {
      map['four_thirty_win_bet_multiplier'] = Variable<double>(
        fourThirtyWinBetMultiplier.value,
      );
    }
    if (twelveZeroSixWinBetMultiplier.present) {
      map['twelve_zero_six_win_bet_multiplier'] = Variable<double>(
        twelveZeroSixWinBetMultiplier.value,
      );
    }
    if (threeDWinBetMultiplier.present) {
      map['three_d_win_bet_multiplier'] = Variable<double>(
        threeDWinBetMultiplier.value,
      );
    }
    if (twoDCommissionPercentage.present) {
      map['two_d_commission_percentage'] = Variable<double>(
        twoDCommissionPercentage.value,
      );
    }
    if (threeDCommissionPercentage.present) {
      map['three_d_commission_percentage'] = Variable<double>(
        threeDCommissionPercentage.value,
      );
    }
    if (nineThirtyPermittedBetAmount.present) {
      map['nine_thirty_permitted_bet_amount'] = Variable<double>(
        nineThirtyPermittedBetAmount.value,
      );
    }
    if (twelveZeroOnePermittedBetAmount.present) {
      map['twelve_zero_one_permitted_bet_amount'] = Variable<double>(
        twelveZeroOnePermittedBetAmount.value,
      );
    }
    if (twoPermittedBetAmount.present) {
      map['two_permitted_bet_amount'] = Variable<double>(
        twoPermittedBetAmount.value,
      );
    }
    if (fourThirtyPermittedBetAmount.present) {
      map['four_thirty_permitted_bet_amount'] = Variable<double>(
        fourThirtyPermittedBetAmount.value,
      );
    }
    if (twelveZeroSixPermittedBetAmount.present) {
      map['twelve_zero_six_permitted_bet_amount'] = Variable<double>(
        twelveZeroSixPermittedBetAmount.value,
      );
    }
    if (threeDPermittedBetAmount.present) {
      map['three_d_permitted_bet_amount'] = Variable<double>(
        threeDPermittedBetAmount.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserAccountTypesCompanion(')
          ..write('id: $id, ')
          ..write('twoDWinBetMultiplier: $twoDWinBetMultiplier, ')
          ..write('nineThirtyWinBetMultiplier: $nineThirtyWinBetMultiplier, ')
          ..write(
            'twelveZeroOneWinBetMultiplier: $twelveZeroOneWinBetMultiplier, ',
          )
          ..write('twoWinBetMultiplier: $twoWinBetMultiplier, ')
          ..write('fourThirtyWinBetMultiplier: $fourThirtyWinBetMultiplier, ')
          ..write(
            'twelveZeroSixWinBetMultiplier: $twelveZeroSixWinBetMultiplier, ',
          )
          ..write('threeDWinBetMultiplier: $threeDWinBetMultiplier, ')
          ..write('twoDCommissionPercentage: $twoDCommissionPercentage, ')
          ..write('threeDCommissionPercentage: $threeDCommissionPercentage, ')
          ..write(
            'nineThirtyPermittedBetAmount: $nineThirtyPermittedBetAmount, ',
          )
          ..write(
            'twelveZeroOnePermittedBetAmount: $twelveZeroOnePermittedBetAmount, ',
          )
          ..write('twoPermittedBetAmount: $twoPermittedBetAmount, ')
          ..write(
            'fourThirtyPermittedBetAmount: $fourThirtyPermittedBetAmount, ',
          )
          ..write(
            'twelveZeroSixPermittedBetAmount: $twelveZeroSixPermittedBetAmount, ',
          )
          ..write('threeDPermittedBetAmount: $threeDPermittedBetAmount, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invitedByMeta = const VerificationMeta(
    'invitedBy',
  );
  @override
  late final GeneratedColumn<String> invitedBy = GeneratedColumn<String>(
    'invited_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invitationCodeMeta = const VerificationMeta(
    'invitationCode',
  );
  @override
  late final GeneratedColumn<String> invitationCode = GeneratedColumn<String>(
    'invitation_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  @override
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _totalTwoDBetAmountMeta =
      const VerificationMeta('totalTwoDBetAmount');
  @override
  late final GeneratedColumn<double> totalTwoDBetAmount =
      GeneratedColumn<double>(
        'total_two_d_bet_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _totalTwoDRewardAmountMeta =
      const VerificationMeta('totalTwoDRewardAmount');
  @override
  late final GeneratedColumn<double> totalTwoDRewardAmount =
      GeneratedColumn<double>(
        'total_two_d_reward_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _twoDWinRateMeta = const VerificationMeta(
    'twoDWinRate',
  );
  @override
  late final GeneratedColumn<double> twoDWinRate = GeneratedColumn<double>(
    'two_d_win_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _totalThreeDBetAmountMeta =
      const VerificationMeta('totalThreeDBetAmount');
  @override
  late final GeneratedColumn<double> totalThreeDBetAmount =
      GeneratedColumn<double>(
        'total_three_d_bet_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _totalThreeDRewardAmountMeta =
      const VerificationMeta('totalThreeDRewardAmount');
  @override
  late final GeneratedColumn<double> totalThreeDRewardAmount =
      GeneratedColumn<double>(
        'total_three_d_reward_amount',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _threeDWinRateMeta = const VerificationMeta(
    'threeDWinRate',
  );
  @override
  late final GeneratedColumn<double> threeDWinRate = GeneratedColumn<double>(
    'three_d_win_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _agentIdMeta = const VerificationMeta(
    'agentId',
  );
  @override
  late final GeneratedColumn<String> agentId = GeneratedColumn<String>(
    'agent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userAccountTypeIdMeta = const VerificationMeta(
    'userAccountTypeId',
  );
  @override
  late final GeneratedColumn<String> userAccountTypeId =
      GeneratedColumn<String>(
        'user_account_type_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES user_account_types (id)',
        ),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    phoneNumber,
    invitedBy,
    status,
    role,
    invitationCode,
    balance,
    totalTwoDBetAmount,
    totalTwoDRewardAmount,
    twoDWinRate,
    totalThreeDBetAmount,
    totalThreeDRewardAmount,
    threeDWinRate,
    createdAt,
    updatedAt,
    agentId,
    userAccountTypeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('invited_by')) {
      context.handle(
        _invitedByMeta,
        invitedBy.isAcceptableOrUnknown(data['invited_by']!, _invitedByMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('invitation_code')) {
      context.handle(
        _invitationCodeMeta,
        invitationCode.isAcceptableOrUnknown(
          data['invitation_code']!,
          _invitationCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invitationCodeMeta);
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('total_two_d_bet_amount')) {
      context.handle(
        _totalTwoDBetAmountMeta,
        totalTwoDBetAmount.isAcceptableOrUnknown(
          data['total_two_d_bet_amount']!,
          _totalTwoDBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('total_two_d_reward_amount')) {
      context.handle(
        _totalTwoDRewardAmountMeta,
        totalTwoDRewardAmount.isAcceptableOrUnknown(
          data['total_two_d_reward_amount']!,
          _totalTwoDRewardAmountMeta,
        ),
      );
    }
    if (data.containsKey('two_d_win_rate')) {
      context.handle(
        _twoDWinRateMeta,
        twoDWinRate.isAcceptableOrUnknown(
          data['two_d_win_rate']!,
          _twoDWinRateMeta,
        ),
      );
    }
    if (data.containsKey('total_three_d_bet_amount')) {
      context.handle(
        _totalThreeDBetAmountMeta,
        totalThreeDBetAmount.isAcceptableOrUnknown(
          data['total_three_d_bet_amount']!,
          _totalThreeDBetAmountMeta,
        ),
      );
    }
    if (data.containsKey('total_three_d_reward_amount')) {
      context.handle(
        _totalThreeDRewardAmountMeta,
        totalThreeDRewardAmount.isAcceptableOrUnknown(
          data['total_three_d_reward_amount']!,
          _totalThreeDRewardAmountMeta,
        ),
      );
    }
    if (data.containsKey('three_d_win_rate')) {
      context.handle(
        _threeDWinRateMeta,
        threeDWinRate.isAcceptableOrUnknown(
          data['three_d_win_rate']!,
          _threeDWinRateMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('agent_id')) {
      context.handle(
        _agentIdMeta,
        agentId.isAcceptableOrUnknown(data['agent_id']!, _agentIdMeta),
      );
    }
    if (data.containsKey('user_account_type_id')) {
      context.handle(
        _userAccountTypeIdMeta,
        userAccountTypeId.isAcceptableOrUnknown(
          data['user_account_type_id']!,
          _userAccountTypeIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      invitedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invited_by'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      invitationCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invitation_code'],
      )!,
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      )!,
      totalTwoDBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_two_d_bet_amount'],
      )!,
      totalTwoDRewardAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_two_d_reward_amount'],
      )!,
      twoDWinRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_d_win_rate'],
      )!,
      totalThreeDBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_three_d_bet_amount'],
      )!,
      totalThreeDRewardAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_three_d_reward_amount'],
      )!,
      threeDWinRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}three_d_win_rate'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      agentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agent_id'],
      ),
      userAccountTypeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_account_type_id'],
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String username;
  final String phoneNumber;
  final String? invitedBy;
  final String status;
  final String role;
  final String invitationCode;
  final double balance;
  final double totalTwoDBetAmount;
  final double totalTwoDRewardAmount;
  final double twoDWinRate;
  final double totalThreeDBetAmount;
  final double totalThreeDRewardAmount;
  final double threeDWinRate;
  final String createdAt;
  final String? updatedAt;
  final String? agentId;
  final String? userAccountTypeId;
  const User({
    required this.id,
    required this.username,
    required this.phoneNumber,
    this.invitedBy,
    required this.status,
    required this.role,
    required this.invitationCode,
    required this.balance,
    required this.totalTwoDBetAmount,
    required this.totalTwoDRewardAmount,
    required this.twoDWinRate,
    required this.totalThreeDBetAmount,
    required this.totalThreeDRewardAmount,
    required this.threeDWinRate,
    required this.createdAt,
    this.updatedAt,
    this.agentId,
    this.userAccountTypeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['username'] = Variable<String>(username);
    map['phone_number'] = Variable<String>(phoneNumber);
    if (!nullToAbsent || invitedBy != null) {
      map['invited_by'] = Variable<String>(invitedBy);
    }
    map['status'] = Variable<String>(status);
    map['role'] = Variable<String>(role);
    map['invitation_code'] = Variable<String>(invitationCode);
    map['balance'] = Variable<double>(balance);
    map['total_two_d_bet_amount'] = Variable<double>(totalTwoDBetAmount);
    map['total_two_d_reward_amount'] = Variable<double>(totalTwoDRewardAmount);
    map['two_d_win_rate'] = Variable<double>(twoDWinRate);
    map['total_three_d_bet_amount'] = Variable<double>(totalThreeDBetAmount);
    map['total_three_d_reward_amount'] = Variable<double>(
      totalThreeDRewardAmount,
    );
    map['three_d_win_rate'] = Variable<double>(threeDWinRate);
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || agentId != null) {
      map['agent_id'] = Variable<String>(agentId);
    }
    if (!nullToAbsent || userAccountTypeId != null) {
      map['user_account_type_id'] = Variable<String>(userAccountTypeId);
    }
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      username: Value(username),
      phoneNumber: Value(phoneNumber),
      invitedBy: invitedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(invitedBy),
      status: Value(status),
      role: Value(role),
      invitationCode: Value(invitationCode),
      balance: Value(balance),
      totalTwoDBetAmount: Value(totalTwoDBetAmount),
      totalTwoDRewardAmount: Value(totalTwoDRewardAmount),
      twoDWinRate: Value(twoDWinRate),
      totalThreeDBetAmount: Value(totalThreeDBetAmount),
      totalThreeDRewardAmount: Value(totalThreeDRewardAmount),
      threeDWinRate: Value(threeDWinRate),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      agentId: agentId == null && nullToAbsent
          ? const Value.absent()
          : Value(agentId),
      userAccountTypeId: userAccountTypeId == null && nullToAbsent
          ? const Value.absent()
          : Value(userAccountTypeId),
    );
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      invitedBy: serializer.fromJson<String?>(json['invitedBy']),
      status: serializer.fromJson<String>(json['status']),
      role: serializer.fromJson<String>(json['role']),
      invitationCode: serializer.fromJson<String>(json['invitationCode']),
      balance: serializer.fromJson<double>(json['balance']),
      totalTwoDBetAmount: serializer.fromJson<double>(
        json['totalTwoDBetAmount'],
      ),
      totalTwoDRewardAmount: serializer.fromJson<double>(
        json['totalTwoDRewardAmount'],
      ),
      twoDWinRate: serializer.fromJson<double>(json['twoDWinRate']),
      totalThreeDBetAmount: serializer.fromJson<double>(
        json['totalThreeDBetAmount'],
      ),
      totalThreeDRewardAmount: serializer.fromJson<double>(
        json['totalThreeDRewardAmount'],
      ),
      threeDWinRate: serializer.fromJson<double>(json['threeDWinRate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      agentId: serializer.fromJson<String?>(json['agentId']),
      userAccountTypeId: serializer.fromJson<String?>(
        json['userAccountTypeId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'username': serializer.toJson<String>(username),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'invitedBy': serializer.toJson<String?>(invitedBy),
      'status': serializer.toJson<String>(status),
      'role': serializer.toJson<String>(role),
      'invitationCode': serializer.toJson<String>(invitationCode),
      'balance': serializer.toJson<double>(balance),
      'totalTwoDBetAmount': serializer.toJson<double>(totalTwoDBetAmount),
      'totalTwoDRewardAmount': serializer.toJson<double>(totalTwoDRewardAmount),
      'twoDWinRate': serializer.toJson<double>(twoDWinRate),
      'totalThreeDBetAmount': serializer.toJson<double>(totalThreeDBetAmount),
      'totalThreeDRewardAmount': serializer.toJson<double>(
        totalThreeDRewardAmount,
      ),
      'threeDWinRate': serializer.toJson<double>(threeDWinRate),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'agentId': serializer.toJson<String?>(agentId),
      'userAccountTypeId': serializer.toJson<String?>(userAccountTypeId),
    };
  }

  User copyWith({
    String? id,
    String? username,
    String? phoneNumber,
    Value<String?> invitedBy = const Value.absent(),
    String? status,
    String? role,
    String? invitationCode,
    double? balance,
    double? totalTwoDBetAmount,
    double? totalTwoDRewardAmount,
    double? twoDWinRate,
    double? totalThreeDBetAmount,
    double? totalThreeDRewardAmount,
    double? threeDWinRate,
    String? createdAt,
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> agentId = const Value.absent(),
    Value<String?> userAccountTypeId = const Value.absent(),
  }) => User(
    id: id ?? this.id,
    username: username ?? this.username,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    invitedBy: invitedBy.present ? invitedBy.value : this.invitedBy,
    status: status ?? this.status,
    role: role ?? this.role,
    invitationCode: invitationCode ?? this.invitationCode,
    balance: balance ?? this.balance,
    totalTwoDBetAmount: totalTwoDBetAmount ?? this.totalTwoDBetAmount,
    totalTwoDRewardAmount: totalTwoDRewardAmount ?? this.totalTwoDRewardAmount,
    twoDWinRate: twoDWinRate ?? this.twoDWinRate,
    totalThreeDBetAmount: totalThreeDBetAmount ?? this.totalThreeDBetAmount,
    totalThreeDRewardAmount:
        totalThreeDRewardAmount ?? this.totalThreeDRewardAmount,
    threeDWinRate: threeDWinRate ?? this.threeDWinRate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    agentId: agentId.present ? agentId.value : this.agentId,
    userAccountTypeId: userAccountTypeId.present
        ? userAccountTypeId.value
        : this.userAccountTypeId,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      invitedBy: data.invitedBy.present ? data.invitedBy.value : this.invitedBy,
      status: data.status.present ? data.status.value : this.status,
      role: data.role.present ? data.role.value : this.role,
      invitationCode: data.invitationCode.present
          ? data.invitationCode.value
          : this.invitationCode,
      balance: data.balance.present ? data.balance.value : this.balance,
      totalTwoDBetAmount: data.totalTwoDBetAmount.present
          ? data.totalTwoDBetAmount.value
          : this.totalTwoDBetAmount,
      totalTwoDRewardAmount: data.totalTwoDRewardAmount.present
          ? data.totalTwoDRewardAmount.value
          : this.totalTwoDRewardAmount,
      twoDWinRate: data.twoDWinRate.present
          ? data.twoDWinRate.value
          : this.twoDWinRate,
      totalThreeDBetAmount: data.totalThreeDBetAmount.present
          ? data.totalThreeDBetAmount.value
          : this.totalThreeDBetAmount,
      totalThreeDRewardAmount: data.totalThreeDRewardAmount.present
          ? data.totalThreeDRewardAmount.value
          : this.totalThreeDRewardAmount,
      threeDWinRate: data.threeDWinRate.present
          ? data.threeDWinRate.value
          : this.threeDWinRate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
      userAccountTypeId: data.userAccountTypeId.present
          ? data.userAccountTypeId.value
          : this.userAccountTypeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('invitedBy: $invitedBy, ')
          ..write('status: $status, ')
          ..write('role: $role, ')
          ..write('invitationCode: $invitationCode, ')
          ..write('balance: $balance, ')
          ..write('totalTwoDBetAmount: $totalTwoDBetAmount, ')
          ..write('totalTwoDRewardAmount: $totalTwoDRewardAmount, ')
          ..write('twoDWinRate: $twoDWinRate, ')
          ..write('totalThreeDBetAmount: $totalThreeDBetAmount, ')
          ..write('totalThreeDRewardAmount: $totalThreeDRewardAmount, ')
          ..write('threeDWinRate: $threeDWinRate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('agentId: $agentId, ')
          ..write('userAccountTypeId: $userAccountTypeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    phoneNumber,
    invitedBy,
    status,
    role,
    invitationCode,
    balance,
    totalTwoDBetAmount,
    totalTwoDRewardAmount,
    twoDWinRate,
    totalThreeDBetAmount,
    totalThreeDRewardAmount,
    threeDWinRate,
    createdAt,
    updatedAt,
    agentId,
    userAccountTypeId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.username == this.username &&
          other.phoneNumber == this.phoneNumber &&
          other.invitedBy == this.invitedBy &&
          other.status == this.status &&
          other.role == this.role &&
          other.invitationCode == this.invitationCode &&
          other.balance == this.balance &&
          other.totalTwoDBetAmount == this.totalTwoDBetAmount &&
          other.totalTwoDRewardAmount == this.totalTwoDRewardAmount &&
          other.twoDWinRate == this.twoDWinRate &&
          other.totalThreeDBetAmount == this.totalThreeDBetAmount &&
          other.totalThreeDRewardAmount == this.totalThreeDRewardAmount &&
          other.threeDWinRate == this.threeDWinRate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.agentId == this.agentId &&
          other.userAccountTypeId == this.userAccountTypeId);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> username;
  final Value<String> phoneNumber;
  final Value<String?> invitedBy;
  final Value<String> status;
  final Value<String> role;
  final Value<String> invitationCode;
  final Value<double> balance;
  final Value<double> totalTwoDBetAmount;
  final Value<double> totalTwoDRewardAmount;
  final Value<double> twoDWinRate;
  final Value<double> totalThreeDBetAmount;
  final Value<double> totalThreeDRewardAmount;
  final Value<double> threeDWinRate;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> agentId;
  final Value<String?> userAccountTypeId;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.invitedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.role = const Value.absent(),
    this.invitationCode = const Value.absent(),
    this.balance = const Value.absent(),
    this.totalTwoDBetAmount = const Value.absent(),
    this.totalTwoDRewardAmount = const Value.absent(),
    this.twoDWinRate = const Value.absent(),
    this.totalThreeDBetAmount = const Value.absent(),
    this.totalThreeDRewardAmount = const Value.absent(),
    this.threeDWinRate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.agentId = const Value.absent(),
    this.userAccountTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String username,
    required String phoneNumber,
    this.invitedBy = const Value.absent(),
    required String status,
    required String role,
    required String invitationCode,
    this.balance = const Value.absent(),
    this.totalTwoDBetAmount = const Value.absent(),
    this.totalTwoDRewardAmount = const Value.absent(),
    this.twoDWinRate = const Value.absent(),
    this.totalThreeDBetAmount = const Value.absent(),
    this.totalThreeDRewardAmount = const Value.absent(),
    this.threeDWinRate = const Value.absent(),
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.agentId = const Value.absent(),
    this.userAccountTypeId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       username = Value(username),
       phoneNumber = Value(phoneNumber),
       status = Value(status),
       role = Value(role),
       invitationCode = Value(invitationCode),
       createdAt = Value(createdAt);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? username,
    Expression<String>? phoneNumber,
    Expression<String>? invitedBy,
    Expression<String>? status,
    Expression<String>? role,
    Expression<String>? invitationCode,
    Expression<double>? balance,
    Expression<double>? totalTwoDBetAmount,
    Expression<double>? totalTwoDRewardAmount,
    Expression<double>? twoDWinRate,
    Expression<double>? totalThreeDBetAmount,
    Expression<double>? totalThreeDRewardAmount,
    Expression<double>? threeDWinRate,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? agentId,
    Expression<String>? userAccountTypeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (invitedBy != null) 'invited_by': invitedBy,
      if (status != null) 'status': status,
      if (role != null) 'role': role,
      if (invitationCode != null) 'invitation_code': invitationCode,
      if (balance != null) 'balance': balance,
      if (totalTwoDBetAmount != null)
        'total_two_d_bet_amount': totalTwoDBetAmount,
      if (totalTwoDRewardAmount != null)
        'total_two_d_reward_amount': totalTwoDRewardAmount,
      if (twoDWinRate != null) 'two_d_win_rate': twoDWinRate,
      if (totalThreeDBetAmount != null)
        'total_three_d_bet_amount': totalThreeDBetAmount,
      if (totalThreeDRewardAmount != null)
        'total_three_d_reward_amount': totalThreeDRewardAmount,
      if (threeDWinRate != null) 'three_d_win_rate': threeDWinRate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (agentId != null) 'agent_id': agentId,
      if (userAccountTypeId != null) 'user_account_type_id': userAccountTypeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String>? username,
    Value<String>? phoneNumber,
    Value<String?>? invitedBy,
    Value<String>? status,
    Value<String>? role,
    Value<String>? invitationCode,
    Value<double>? balance,
    Value<double>? totalTwoDBetAmount,
    Value<double>? totalTwoDRewardAmount,
    Value<double>? twoDWinRate,
    Value<double>? totalThreeDBetAmount,
    Value<double>? totalThreeDRewardAmount,
    Value<double>? threeDWinRate,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? agentId,
    Value<String?>? userAccountTypeId,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      invitedBy: invitedBy ?? this.invitedBy,
      status: status ?? this.status,
      role: role ?? this.role,
      invitationCode: invitationCode ?? this.invitationCode,
      balance: balance ?? this.balance,
      totalTwoDBetAmount: totalTwoDBetAmount ?? this.totalTwoDBetAmount,
      totalTwoDRewardAmount:
          totalTwoDRewardAmount ?? this.totalTwoDRewardAmount,
      twoDWinRate: twoDWinRate ?? this.twoDWinRate,
      totalThreeDBetAmount: totalThreeDBetAmount ?? this.totalThreeDBetAmount,
      totalThreeDRewardAmount:
          totalThreeDRewardAmount ?? this.totalThreeDRewardAmount,
      threeDWinRate: threeDWinRate ?? this.threeDWinRate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      agentId: agentId ?? this.agentId,
      userAccountTypeId: userAccountTypeId ?? this.userAccountTypeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (invitedBy.present) {
      map['invited_by'] = Variable<String>(invitedBy.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (invitationCode.present) {
      map['invitation_code'] = Variable<String>(invitationCode.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (totalTwoDBetAmount.present) {
      map['total_two_d_bet_amount'] = Variable<double>(
        totalTwoDBetAmount.value,
      );
    }
    if (totalTwoDRewardAmount.present) {
      map['total_two_d_reward_amount'] = Variable<double>(
        totalTwoDRewardAmount.value,
      );
    }
    if (twoDWinRate.present) {
      map['two_d_win_rate'] = Variable<double>(twoDWinRate.value);
    }
    if (totalThreeDBetAmount.present) {
      map['total_three_d_bet_amount'] = Variable<double>(
        totalThreeDBetAmount.value,
      );
    }
    if (totalThreeDRewardAmount.present) {
      map['total_three_d_reward_amount'] = Variable<double>(
        totalThreeDRewardAmount.value,
      );
    }
    if (threeDWinRate.present) {
      map['three_d_win_rate'] = Variable<double>(threeDWinRate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (agentId.present) {
      map['agent_id'] = Variable<String>(agentId.value);
    }
    if (userAccountTypeId.present) {
      map['user_account_type_id'] = Variable<String>(userAccountTypeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('invitedBy: $invitedBy, ')
          ..write('status: $status, ')
          ..write('role: $role, ')
          ..write('invitationCode: $invitationCode, ')
          ..write('balance: $balance, ')
          ..write('totalTwoDBetAmount: $totalTwoDBetAmount, ')
          ..write('totalTwoDRewardAmount: $totalTwoDRewardAmount, ')
          ..write('twoDWinRate: $twoDWinRate, ')
          ..write('totalThreeDBetAmount: $totalThreeDBetAmount, ')
          ..write('totalThreeDRewardAmount: $totalThreeDRewardAmount, ')
          ..write('threeDWinRate: $threeDWinRate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('agentId: $agentId, ')
          ..write('userAccountTypeId: $userAccountTypeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionTable extends Session with TableInfo<$SessionTable, SessionData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _betTimeMeta = const VerificationMeta(
    'betTime',
  );
  @override
  late final GeneratedColumn<String> betTime = GeneratedColumn<String>(
    'bet_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _betTimeStrMeta = const VerificationMeta(
    'betTimeStr',
  );
  @override
  late final GeneratedColumn<String> betTimeStr = GeneratedColumn<String>(
    'bet_time_str',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closTimeMeta = const VerificationMeta(
    'closTime',
  );
  @override
  late final GeneratedColumn<String> closTime = GeneratedColumn<String>(
    'clos_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextSessionDateMeta = const VerificationMeta(
    'nextSessionDate',
  );
  @override
  late final GeneratedColumn<String> nextSessionDate = GeneratedColumn<String>(
    'next_session_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _luckyNumberMeta = const VerificationMeta(
    'luckyNumber',
  );
  @override
  late final GeneratedColumn<String> luckyNumber = GeneratedColumn<String>(
    'lucky_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setMeta = const VerificationMeta('set');
  @override
  late final GeneratedColumn<String> set = GeneratedColumn<String>(
    'set',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modernMeta = const VerificationMeta('modern');
  @override
  late final GeneratedColumn<String> modern = GeneratedColumn<String>(
    'modern',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _internetMeta = const VerificationMeta(
    'internet',
  );
  @override
  late final GeneratedColumn<String> internet = GeneratedColumn<String>(
    'internet',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _threeDDisplayNumberMeta =
      const VerificationMeta('threeDDisplayNumber');
  @override
  late final GeneratedColumn<String> threeDDisplayNumber =
      GeneratedColumn<String>(
        'three_d_display_number',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    betTime,
    betTimeStr,
    betDate,
    closTime,
    nextSessionDate,
    status,
    luckyNumber,
    set,
    value,
    modern,
    internet,
    threeDDisplayNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bet_time')) {
      context.handle(
        _betTimeMeta,
        betTime.isAcceptableOrUnknown(data['bet_time']!, _betTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_betTimeMeta);
    }
    if (data.containsKey('bet_time_str')) {
      context.handle(
        _betTimeStrMeta,
        betTimeStr.isAcceptableOrUnknown(
          data['bet_time_str']!,
          _betTimeStrMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_betTimeStrMeta);
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    } else if (isInserting) {
      context.missing(_betDateMeta);
    }
    if (data.containsKey('clos_time')) {
      context.handle(
        _closTimeMeta,
        closTime.isAcceptableOrUnknown(data['clos_time']!, _closTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_closTimeMeta);
    }
    if (data.containsKey('next_session_date')) {
      context.handle(
        _nextSessionDateMeta,
        nextSessionDate.isAcceptableOrUnknown(
          data['next_session_date']!,
          _nextSessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextSessionDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('lucky_number')) {
      context.handle(
        _luckyNumberMeta,
        luckyNumber.isAcceptableOrUnknown(
          data['lucky_number']!,
          _luckyNumberMeta,
        ),
      );
    }
    if (data.containsKey('set')) {
      context.handle(
        _setMeta,
        set.isAcceptableOrUnknown(data['set']!, _setMeta),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('modern')) {
      context.handle(
        _modernMeta,
        modern.isAcceptableOrUnknown(data['modern']!, _modernMeta),
      );
    }
    if (data.containsKey('internet')) {
      context.handle(
        _internetMeta,
        internet.isAcceptableOrUnknown(data['internet']!, _internetMeta),
      );
    }
    if (data.containsKey('three_d_display_number')) {
      context.handle(
        _threeDDisplayNumberMeta,
        threeDDisplayNumber.isAcceptableOrUnknown(
          data['three_d_display_number']!,
          _threeDDisplayNumberMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      betTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time'],
      )!,
      betTimeStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time_str'],
      )!,
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      )!,
      closTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clos_time'],
      )!,
      nextSessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_session_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      luckyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lucky_number'],
      ),
      set: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set'],
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      ),
      modern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modern'],
      ),
      internet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}internet'],
      ),
      threeDDisplayNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}three_d_display_number'],
      ),
    );
  }

  @override
  $SessionTable createAlias(String alias) {
    return $SessionTable(attachedDatabase, alias);
  }
}

class SessionData extends DataClass implements Insertable<SessionData> {
  final int id;
  final String betTime;
  final String betTimeStr;
  final String betDate;
  final String closTime;
  final String nextSessionDate;
  final String status;
  final String? luckyNumber;
  final String? set;
  final String? value;
  final String? modern;
  final String? internet;
  final String? threeDDisplayNumber;
  const SessionData({
    required this.id,
    required this.betTime,
    required this.betTimeStr,
    required this.betDate,
    required this.closTime,
    required this.nextSessionDate,
    required this.status,
    this.luckyNumber,
    this.set,
    this.value,
    this.modern,
    this.internet,
    this.threeDDisplayNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bet_time'] = Variable<String>(betTime);
    map['bet_time_str'] = Variable<String>(betTimeStr);
    map['bet_date'] = Variable<String>(betDate);
    map['clos_time'] = Variable<String>(closTime);
    map['next_session_date'] = Variable<String>(nextSessionDate);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || luckyNumber != null) {
      map['lucky_number'] = Variable<String>(luckyNumber);
    }
    if (!nullToAbsent || set != null) {
      map['set'] = Variable<String>(set);
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<String>(value);
    }
    if (!nullToAbsent || modern != null) {
      map['modern'] = Variable<String>(modern);
    }
    if (!nullToAbsent || internet != null) {
      map['internet'] = Variable<String>(internet);
    }
    if (!nullToAbsent || threeDDisplayNumber != null) {
      map['three_d_display_number'] = Variable<String>(threeDDisplayNumber);
    }
    return map;
  }

  SessionCompanion toCompanion(bool nullToAbsent) {
    return SessionCompanion(
      id: Value(id),
      betTime: Value(betTime),
      betTimeStr: Value(betTimeStr),
      betDate: Value(betDate),
      closTime: Value(closTime),
      nextSessionDate: Value(nextSessionDate),
      status: Value(status),
      luckyNumber: luckyNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(luckyNumber),
      set: set == null && nullToAbsent ? const Value.absent() : Value(set),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      modern: modern == null && nullToAbsent
          ? const Value.absent()
          : Value(modern),
      internet: internet == null && nullToAbsent
          ? const Value.absent()
          : Value(internet),
      threeDDisplayNumber: threeDDisplayNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(threeDDisplayNumber),
    );
  }

  factory SessionData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionData(
      id: serializer.fromJson<int>(json['id']),
      betTime: serializer.fromJson<String>(json['betTime']),
      betTimeStr: serializer.fromJson<String>(json['betTimeStr']),
      betDate: serializer.fromJson<String>(json['betDate']),
      closTime: serializer.fromJson<String>(json['closTime']),
      nextSessionDate: serializer.fromJson<String>(json['nextSessionDate']),
      status: serializer.fromJson<String>(json['status']),
      luckyNumber: serializer.fromJson<String?>(json['luckyNumber']),
      set: serializer.fromJson<String?>(json['set']),
      value: serializer.fromJson<String?>(json['value']),
      modern: serializer.fromJson<String?>(json['modern']),
      internet: serializer.fromJson<String?>(json['internet']),
      threeDDisplayNumber: serializer.fromJson<String?>(
        json['threeDDisplayNumber'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'betTime': serializer.toJson<String>(betTime),
      'betTimeStr': serializer.toJson<String>(betTimeStr),
      'betDate': serializer.toJson<String>(betDate),
      'closTime': serializer.toJson<String>(closTime),
      'nextSessionDate': serializer.toJson<String>(nextSessionDate),
      'status': serializer.toJson<String>(status),
      'luckyNumber': serializer.toJson<String?>(luckyNumber),
      'set': serializer.toJson<String?>(set),
      'value': serializer.toJson<String?>(value),
      'modern': serializer.toJson<String?>(modern),
      'internet': serializer.toJson<String?>(internet),
      'threeDDisplayNumber': serializer.toJson<String?>(threeDDisplayNumber),
    };
  }

  SessionData copyWith({
    int? id,
    String? betTime,
    String? betTimeStr,
    String? betDate,
    String? closTime,
    String? nextSessionDate,
    String? status,
    Value<String?> luckyNumber = const Value.absent(),
    Value<String?> set = const Value.absent(),
    Value<String?> value = const Value.absent(),
    Value<String?> modern = const Value.absent(),
    Value<String?> internet = const Value.absent(),
    Value<String?> threeDDisplayNumber = const Value.absent(),
  }) => SessionData(
    id: id ?? this.id,
    betTime: betTime ?? this.betTime,
    betTimeStr: betTimeStr ?? this.betTimeStr,
    betDate: betDate ?? this.betDate,
    closTime: closTime ?? this.closTime,
    nextSessionDate: nextSessionDate ?? this.nextSessionDate,
    status: status ?? this.status,
    luckyNumber: luckyNumber.present ? luckyNumber.value : this.luckyNumber,
    set: set.present ? set.value : this.set,
    value: value.present ? value.value : this.value,
    modern: modern.present ? modern.value : this.modern,
    internet: internet.present ? internet.value : this.internet,
    threeDDisplayNumber: threeDDisplayNumber.present
        ? threeDDisplayNumber.value
        : this.threeDDisplayNumber,
  );
  SessionData copyWithCompanion(SessionCompanion data) {
    return SessionData(
      id: data.id.present ? data.id.value : this.id,
      betTime: data.betTime.present ? data.betTime.value : this.betTime,
      betTimeStr: data.betTimeStr.present
          ? data.betTimeStr.value
          : this.betTimeStr,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      closTime: data.closTime.present ? data.closTime.value : this.closTime,
      nextSessionDate: data.nextSessionDate.present
          ? data.nextSessionDate.value
          : this.nextSessionDate,
      status: data.status.present ? data.status.value : this.status,
      luckyNumber: data.luckyNumber.present
          ? data.luckyNumber.value
          : this.luckyNumber,
      set: data.set.present ? data.set.value : this.set,
      value: data.value.present ? data.value.value : this.value,
      modern: data.modern.present ? data.modern.value : this.modern,
      internet: data.internet.present ? data.internet.value : this.internet,
      threeDDisplayNumber: data.threeDDisplayNumber.present
          ? data.threeDDisplayNumber.value
          : this.threeDDisplayNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionData(')
          ..write('id: $id, ')
          ..write('betTime: $betTime, ')
          ..write('betTimeStr: $betTimeStr, ')
          ..write('betDate: $betDate, ')
          ..write('closTime: $closTime, ')
          ..write('nextSessionDate: $nextSessionDate, ')
          ..write('status: $status, ')
          ..write('luckyNumber: $luckyNumber, ')
          ..write('set: $set, ')
          ..write('value: $value, ')
          ..write('modern: $modern, ')
          ..write('internet: $internet, ')
          ..write('threeDDisplayNumber: $threeDDisplayNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    betTime,
    betTimeStr,
    betDate,
    closTime,
    nextSessionDate,
    status,
    luckyNumber,
    set,
    value,
    modern,
    internet,
    threeDDisplayNumber,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionData &&
          other.id == this.id &&
          other.betTime == this.betTime &&
          other.betTimeStr == this.betTimeStr &&
          other.betDate == this.betDate &&
          other.closTime == this.closTime &&
          other.nextSessionDate == this.nextSessionDate &&
          other.status == this.status &&
          other.luckyNumber == this.luckyNumber &&
          other.set == this.set &&
          other.value == this.value &&
          other.modern == this.modern &&
          other.internet == this.internet &&
          other.threeDDisplayNumber == this.threeDDisplayNumber);
}

class SessionCompanion extends UpdateCompanion<SessionData> {
  final Value<int> id;
  final Value<String> betTime;
  final Value<String> betTimeStr;
  final Value<String> betDate;
  final Value<String> closTime;
  final Value<String> nextSessionDate;
  final Value<String> status;
  final Value<String?> luckyNumber;
  final Value<String?> set;
  final Value<String?> value;
  final Value<String?> modern;
  final Value<String?> internet;
  final Value<String?> threeDDisplayNumber;
  const SessionCompanion({
    this.id = const Value.absent(),
    this.betTime = const Value.absent(),
    this.betTimeStr = const Value.absent(),
    this.betDate = const Value.absent(),
    this.closTime = const Value.absent(),
    this.nextSessionDate = const Value.absent(),
    this.status = const Value.absent(),
    this.luckyNumber = const Value.absent(),
    this.set = const Value.absent(),
    this.value = const Value.absent(),
    this.modern = const Value.absent(),
    this.internet = const Value.absent(),
    this.threeDDisplayNumber = const Value.absent(),
  });
  SessionCompanion.insert({
    this.id = const Value.absent(),
    required String betTime,
    required String betTimeStr,
    required String betDate,
    required String closTime,
    required String nextSessionDate,
    required String status,
    this.luckyNumber = const Value.absent(),
    this.set = const Value.absent(),
    this.value = const Value.absent(),
    this.modern = const Value.absent(),
    this.internet = const Value.absent(),
    this.threeDDisplayNumber = const Value.absent(),
  }) : betTime = Value(betTime),
       betTimeStr = Value(betTimeStr),
       betDate = Value(betDate),
       closTime = Value(closTime),
       nextSessionDate = Value(nextSessionDate),
       status = Value(status);
  static Insertable<SessionData> custom({
    Expression<int>? id,
    Expression<String>? betTime,
    Expression<String>? betTimeStr,
    Expression<String>? betDate,
    Expression<String>? closTime,
    Expression<String>? nextSessionDate,
    Expression<String>? status,
    Expression<String>? luckyNumber,
    Expression<String>? set,
    Expression<String>? value,
    Expression<String>? modern,
    Expression<String>? internet,
    Expression<String>? threeDDisplayNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (betTime != null) 'bet_time': betTime,
      if (betTimeStr != null) 'bet_time_str': betTimeStr,
      if (betDate != null) 'bet_date': betDate,
      if (closTime != null) 'clos_time': closTime,
      if (nextSessionDate != null) 'next_session_date': nextSessionDate,
      if (status != null) 'status': status,
      if (luckyNumber != null) 'lucky_number': luckyNumber,
      if (set != null) 'set': set,
      if (value != null) 'value': value,
      if (modern != null) 'modern': modern,
      if (internet != null) 'internet': internet,
      if (threeDDisplayNumber != null)
        'three_d_display_number': threeDDisplayNumber,
    });
  }

  SessionCompanion copyWith({
    Value<int>? id,
    Value<String>? betTime,
    Value<String>? betTimeStr,
    Value<String>? betDate,
    Value<String>? closTime,
    Value<String>? nextSessionDate,
    Value<String>? status,
    Value<String?>? luckyNumber,
    Value<String?>? set,
    Value<String?>? value,
    Value<String?>? modern,
    Value<String?>? internet,
    Value<String?>? threeDDisplayNumber,
  }) {
    return SessionCompanion(
      id: id ?? this.id,
      betTime: betTime ?? this.betTime,
      betTimeStr: betTimeStr ?? this.betTimeStr,
      betDate: betDate ?? this.betDate,
      closTime: closTime ?? this.closTime,
      nextSessionDate: nextSessionDate ?? this.nextSessionDate,
      status: status ?? this.status,
      luckyNumber: luckyNumber ?? this.luckyNumber,
      set: set ?? this.set,
      value: value ?? this.value,
      modern: modern ?? this.modern,
      internet: internet ?? this.internet,
      threeDDisplayNumber: threeDDisplayNumber ?? this.threeDDisplayNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (betTime.present) {
      map['bet_time'] = Variable<String>(betTime.value);
    }
    if (betTimeStr.present) {
      map['bet_time_str'] = Variable<String>(betTimeStr.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (closTime.present) {
      map['clos_time'] = Variable<String>(closTime.value);
    }
    if (nextSessionDate.present) {
      map['next_session_date'] = Variable<String>(nextSessionDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (luckyNumber.present) {
      map['lucky_number'] = Variable<String>(luckyNumber.value);
    }
    if (set.present) {
      map['set'] = Variable<String>(set.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (modern.present) {
      map['modern'] = Variable<String>(modern.value);
    }
    if (internet.present) {
      map['internet'] = Variable<String>(internet.value);
    }
    if (threeDDisplayNumber.present) {
      map['three_d_display_number'] = Variable<String>(
        threeDDisplayNumber.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionCompanion(')
          ..write('id: $id, ')
          ..write('betTime: $betTime, ')
          ..write('betTimeStr: $betTimeStr, ')
          ..write('betDate: $betDate, ')
          ..write('closTime: $closTime, ')
          ..write('nextSessionDate: $nextSessionDate, ')
          ..write('status: $status, ')
          ..write('luckyNumber: $luckyNumber, ')
          ..write('set: $set, ')
          ..write('value: $value, ')
          ..write('modern: $modern, ')
          ..write('internet: $internet, ')
          ..write('threeDDisplayNumber: $threeDDisplayNumber')
          ..write(')'))
        .toString();
  }
}

class $BannersTable extends Banners with TableInfo<$BannersTable, Banner> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BannersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _imgUrlMeta = const VerificationMeta('imgUrl');
  @override
  late final GeneratedColumn<String> imgUrl = GeneratedColumn<String>(
    'img_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkMeta = const VerificationMeta('link');
  @override
  late final GeneratedColumn<String> link = GeneratedColumn<String>(
    'link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, imgUrl, link, content, priority];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banners';
  @override
  VerificationContext validateIntegrity(
    Insertable<Banner> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('img_url')) {
      context.handle(
        _imgUrlMeta,
        imgUrl.isAcceptableOrUnknown(data['img_url']!, _imgUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imgUrlMeta);
    }
    if (data.containsKey('link')) {
      context.handle(
        _linkMeta,
        link.isAcceptableOrUnknown(data['link']!, _linkMeta),
      );
    } else if (isInserting) {
      context.missing(_linkMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Banner map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Banner(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      imgUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}img_url'],
      )!,
      link: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
    );
  }

  @override
  $BannersTable createAlias(String alias) {
    return $BannersTable(attachedDatabase, alias);
  }
}

class Banner extends DataClass implements Insertable<Banner> {
  final int id;
  final String imgUrl;
  final String link;
  final String? content;
  final int priority;
  const Banner({
    required this.id,
    required this.imgUrl,
    required this.link,
    this.content,
    required this.priority,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['img_url'] = Variable<String>(imgUrl);
    map['link'] = Variable<String>(link);
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    map['priority'] = Variable<int>(priority);
    return map;
  }

  BannersCompanion toCompanion(bool nullToAbsent) {
    return BannersCompanion(
      id: Value(id),
      imgUrl: Value(imgUrl),
      link: Value(link),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      priority: Value(priority),
    );
  }

  factory Banner.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Banner(
      id: serializer.fromJson<int>(json['id']),
      imgUrl: serializer.fromJson<String>(json['imgUrl']),
      link: serializer.fromJson<String>(json['link']),
      content: serializer.fromJson<String?>(json['content']),
      priority: serializer.fromJson<int>(json['priority']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'imgUrl': serializer.toJson<String>(imgUrl),
      'link': serializer.toJson<String>(link),
      'content': serializer.toJson<String?>(content),
      'priority': serializer.toJson<int>(priority),
    };
  }

  Banner copyWith({
    int? id,
    String? imgUrl,
    String? link,
    Value<String?> content = const Value.absent(),
    int? priority,
  }) => Banner(
    id: id ?? this.id,
    imgUrl: imgUrl ?? this.imgUrl,
    link: link ?? this.link,
    content: content.present ? content.value : this.content,
    priority: priority ?? this.priority,
  );
  Banner copyWithCompanion(BannersCompanion data) {
    return Banner(
      id: data.id.present ? data.id.value : this.id,
      imgUrl: data.imgUrl.present ? data.imgUrl.value : this.imgUrl,
      link: data.link.present ? data.link.value : this.link,
      content: data.content.present ? data.content.value : this.content,
      priority: data.priority.present ? data.priority.value : this.priority,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Banner(')
          ..write('id: $id, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('link: $link, ')
          ..write('content: $content, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, imgUrl, link, content, priority);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Banner &&
          other.id == this.id &&
          other.imgUrl == this.imgUrl &&
          other.link == this.link &&
          other.content == this.content &&
          other.priority == this.priority);
}

class BannersCompanion extends UpdateCompanion<Banner> {
  final Value<int> id;
  final Value<String> imgUrl;
  final Value<String> link;
  final Value<String?> content;
  final Value<int> priority;
  const BannersCompanion({
    this.id = const Value.absent(),
    this.imgUrl = const Value.absent(),
    this.link = const Value.absent(),
    this.content = const Value.absent(),
    this.priority = const Value.absent(),
  });
  BannersCompanion.insert({
    this.id = const Value.absent(),
    required String imgUrl,
    required String link,
    this.content = const Value.absent(),
    this.priority = const Value.absent(),
  }) : imgUrl = Value(imgUrl),
       link = Value(link);
  static Insertable<Banner> custom({
    Expression<int>? id,
    Expression<String>? imgUrl,
    Expression<String>? link,
    Expression<String>? content,
    Expression<int>? priority,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (imgUrl != null) 'img_url': imgUrl,
      if (link != null) 'link': link,
      if (content != null) 'content': content,
      if (priority != null) 'priority': priority,
    });
  }

  BannersCompanion copyWith({
    Value<int>? id,
    Value<String>? imgUrl,
    Value<String>? link,
    Value<String?>? content,
    Value<int>? priority,
  }) {
    return BannersCompanion(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      link: link ?? this.link,
      content: content ?? this.content,
      priority: priority ?? this.priority,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (imgUrl.present) {
      map['img_url'] = Variable<String>(imgUrl.value);
    }
    if (link.present) {
      map['link'] = Variable<String>(link.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BannersCompanion(')
          ..write('id: $id, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('link: $link, ')
          ..write('content: $content, ')
          ..write('priority: $priority')
          ..write(')'))
        .toString();
  }
}

class $ThreedNumbersTable extends ThreedNumbers
    with TableInfo<$ThreedNumbersTable, ThreedNumber> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreedNumbersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalBetAmountMeta = const VerificationMeta(
    'totalBetAmount',
  );
  @override
  late final GeneratedColumn<double> totalBetAmount = GeneratedColumn<double>(
    'total_bet_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _permittedAmountMeta = const VerificationMeta(
    'permittedAmount',
  );
  @override
  late final GeneratedColumn<double> permittedAmount = GeneratedColumn<double>(
    'permitted_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BetNumberStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<BetNumberStatus>($ThreedNumbersTable.$converterstatus);
  static const VerificationMeta _betTimeMeta = const VerificationMeta(
    'betTime',
  );
  @override
  late final GeneratedColumn<String> betTime = GeneratedColumn<String>(
    'bet_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    betDate,
    number,
    totalBetAmount,
    permittedAmount,
    status,
    betTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'threed_numbers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThreedNumber> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    } else if (isInserting) {
      context.missing(_betDateMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('total_bet_amount')) {
      context.handle(
        _totalBetAmountMeta,
        totalBetAmount.isAcceptableOrUnknown(
          data['total_bet_amount']!,
          _totalBetAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalBetAmountMeta);
    }
    if (data.containsKey('permitted_amount')) {
      context.handle(
        _permittedAmountMeta,
        permittedAmount.isAcceptableOrUnknown(
          data['permitted_amount']!,
          _permittedAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_permittedAmountMeta);
    }
    if (data.containsKey('bet_time')) {
      context.handle(
        _betTimeMeta,
        betTime.isAcceptableOrUnknown(data['bet_time']!, _betTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_betTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ThreedNumber map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreedNumber(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      )!,
      totalBetAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_bet_amount'],
      )!,
      permittedAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}permitted_amount'],
      )!,
      status: $ThreedNumbersTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      betTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time'],
      )!,
    );
  }

  @override
  $ThreedNumbersTable createAlias(String alias) {
    return $ThreedNumbersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<BetNumberStatus, int, int> $converterstatus =
      const EnumIndexConverter<BetNumberStatus>(BetNumberStatus.values);
}

class ThreedNumber extends DataClass implements Insertable<ThreedNumber> {
  final int id;
  final String betDate;
  final String number;
  final double totalBetAmount;
  final double permittedAmount;
  final BetNumberStatus status;
  final String betTime;
  const ThreedNumber({
    required this.id,
    required this.betDate,
    required this.number,
    required this.totalBetAmount,
    required this.permittedAmount,
    required this.status,
    required this.betTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bet_date'] = Variable<String>(betDate);
    map['number'] = Variable<String>(number);
    map['total_bet_amount'] = Variable<double>(totalBetAmount);
    map['permitted_amount'] = Variable<double>(permittedAmount);
    {
      map['status'] = Variable<int>(
        $ThreedNumbersTable.$converterstatus.toSql(status),
      );
    }
    map['bet_time'] = Variable<String>(betTime);
    return map;
  }

  ThreedNumbersCompanion toCompanion(bool nullToAbsent) {
    return ThreedNumbersCompanion(
      id: Value(id),
      betDate: Value(betDate),
      number: Value(number),
      totalBetAmount: Value(totalBetAmount),
      permittedAmount: Value(permittedAmount),
      status: Value(status),
      betTime: Value(betTime),
    );
  }

  factory ThreedNumber.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreedNumber(
      id: serializer.fromJson<int>(json['id']),
      betDate: serializer.fromJson<String>(json['betDate']),
      number: serializer.fromJson<String>(json['number']),
      totalBetAmount: serializer.fromJson<double>(json['totalBetAmount']),
      permittedAmount: serializer.fromJson<double>(json['permittedAmount']),
      status: $ThreedNumbersTable.$converterstatus.fromJson(
        serializer.fromJson<int>(json['status']),
      ),
      betTime: serializer.fromJson<String>(json['betTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'betDate': serializer.toJson<String>(betDate),
      'number': serializer.toJson<String>(number),
      'totalBetAmount': serializer.toJson<double>(totalBetAmount),
      'permittedAmount': serializer.toJson<double>(permittedAmount),
      'status': serializer.toJson<int>(
        $ThreedNumbersTable.$converterstatus.toJson(status),
      ),
      'betTime': serializer.toJson<String>(betTime),
    };
  }

  ThreedNumber copyWith({
    int? id,
    String? betDate,
    String? number,
    double? totalBetAmount,
    double? permittedAmount,
    BetNumberStatus? status,
    String? betTime,
  }) => ThreedNumber(
    id: id ?? this.id,
    betDate: betDate ?? this.betDate,
    number: number ?? this.number,
    totalBetAmount: totalBetAmount ?? this.totalBetAmount,
    permittedAmount: permittedAmount ?? this.permittedAmount,
    status: status ?? this.status,
    betTime: betTime ?? this.betTime,
  );
  ThreedNumber copyWithCompanion(ThreedNumbersCompanion data) {
    return ThreedNumber(
      id: data.id.present ? data.id.value : this.id,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      number: data.number.present ? data.number.value : this.number,
      totalBetAmount: data.totalBetAmount.present
          ? data.totalBetAmount.value
          : this.totalBetAmount,
      permittedAmount: data.permittedAmount.present
          ? data.permittedAmount.value
          : this.permittedAmount,
      status: data.status.present ? data.status.value : this.status,
      betTime: data.betTime.present ? data.betTime.value : this.betTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreedNumber(')
          ..write('id: $id, ')
          ..write('betDate: $betDate, ')
          ..write('number: $number, ')
          ..write('totalBetAmount: $totalBetAmount, ')
          ..write('permittedAmount: $permittedAmount, ')
          ..write('status: $status, ')
          ..write('betTime: $betTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    betDate,
    number,
    totalBetAmount,
    permittedAmount,
    status,
    betTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreedNumber &&
          other.id == this.id &&
          other.betDate == this.betDate &&
          other.number == this.number &&
          other.totalBetAmount == this.totalBetAmount &&
          other.permittedAmount == this.permittedAmount &&
          other.status == this.status &&
          other.betTime == this.betTime);
}

class ThreedNumbersCompanion extends UpdateCompanion<ThreedNumber> {
  final Value<int> id;
  final Value<String> betDate;
  final Value<String> number;
  final Value<double> totalBetAmount;
  final Value<double> permittedAmount;
  final Value<BetNumberStatus> status;
  final Value<String> betTime;
  const ThreedNumbersCompanion({
    this.id = const Value.absent(),
    this.betDate = const Value.absent(),
    this.number = const Value.absent(),
    this.totalBetAmount = const Value.absent(),
    this.permittedAmount = const Value.absent(),
    this.status = const Value.absent(),
    this.betTime = const Value.absent(),
  });
  ThreedNumbersCompanion.insert({
    this.id = const Value.absent(),
    required String betDate,
    required String number,
    required double totalBetAmount,
    required double permittedAmount,
    required BetNumberStatus status,
    required String betTime,
  }) : betDate = Value(betDate),
       number = Value(number),
       totalBetAmount = Value(totalBetAmount),
       permittedAmount = Value(permittedAmount),
       status = Value(status),
       betTime = Value(betTime);
  static Insertable<ThreedNumber> custom({
    Expression<int>? id,
    Expression<String>? betDate,
    Expression<String>? number,
    Expression<double>? totalBetAmount,
    Expression<double>? permittedAmount,
    Expression<int>? status,
    Expression<String>? betTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (betDate != null) 'bet_date': betDate,
      if (number != null) 'number': number,
      if (totalBetAmount != null) 'total_bet_amount': totalBetAmount,
      if (permittedAmount != null) 'permitted_amount': permittedAmount,
      if (status != null) 'status': status,
      if (betTime != null) 'bet_time': betTime,
    });
  }

  ThreedNumbersCompanion copyWith({
    Value<int>? id,
    Value<String>? betDate,
    Value<String>? number,
    Value<double>? totalBetAmount,
    Value<double>? permittedAmount,
    Value<BetNumberStatus>? status,
    Value<String>? betTime,
  }) {
    return ThreedNumbersCompanion(
      id: id ?? this.id,
      betDate: betDate ?? this.betDate,
      number: number ?? this.number,
      totalBetAmount: totalBetAmount ?? this.totalBetAmount,
      permittedAmount: permittedAmount ?? this.permittedAmount,
      status: status ?? this.status,
      betTime: betTime ?? this.betTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (totalBetAmount.present) {
      map['total_bet_amount'] = Variable<double>(totalBetAmount.value);
    }
    if (permittedAmount.present) {
      map['permitted_amount'] = Variable<double>(permittedAmount.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $ThreedNumbersTable.$converterstatus.toSql(status.value),
      );
    }
    if (betTime.present) {
      map['bet_time'] = Variable<String>(betTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreedNumbersCompanion(')
          ..write('id: $id, ')
          ..write('betDate: $betDate, ')
          ..write('number: $number, ')
          ..write('totalBetAmount: $totalBetAmount, ')
          ..write('permittedAmount: $permittedAmount, ')
          ..write('status: $status, ')
          ..write('betTime: $betTime')
          ..write(')'))
        .toString();
  }
}

class $AppConfigTable extends AppConfig
    with TableInfo<$AppConfigTable, AppConfigData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppConfigTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _viberMeta = const VerificationMeta('viber');
  @override
  late final GeneratedColumn<String> viber = GeneratedColumn<String>(
    'viber',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telegramMeta = const VerificationMeta(
    'telegram',
  );
  @override
  late final GeneratedColumn<String> telegram = GeneratedColumn<String>(
    'telegram',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _howToVideoMeta = const VerificationMeta(
    'howToVideo',
  );
  @override
  late final GeneratedColumn<String> howToVideo = GeneratedColumn<String>(
    'how_to_video',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _howToPlayMeta = const VerificationMeta(
    'howToPlay',
  );
  @override
  late final GeneratedColumn<String> howToPlay = GeneratedColumn<String>(
    'how_to_play',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashInVideoMeta = const VerificationMeta(
    'cashInVideo',
  );
  @override
  late final GeneratedColumn<String> cashInVideo = GeneratedColumn<String>(
    'cash_in_video',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashOutVideoMeta = const VerificationMeta(
    'cashOutVideo',
  );
  @override
  late final GeneratedColumn<String> cashOutVideo = GeneratedColumn<String>(
    'cash_out_video',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serviceTimeMeta = const VerificationMeta(
    'serviceTime',
  );
  @override
  late final GeneratedColumn<String> serviceTime = GeneratedColumn<String>(
    'service_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashInSuccessMessageMeta =
      const VerificationMeta('cashInSuccessMessage');
  @override
  late final GeneratedColumn<String> cashInSuccessMessage =
      GeneratedColumn<String>(
        'cash_in_success_message',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _cashOutSuccessMessageMeta =
      const VerificationMeta('cashOutSuccessMessage');
  @override
  late final GeneratedColumn<String> cashOutSuccessMessage =
      GeneratedColumn<String>(
        'cash_out_success_message',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _termsAndConditionMeta = const VerificationMeta(
    'termsAndCondition',
  );
  @override
  late final GeneratedColumn<String> termsAndCondition =
      GeneratedColumn<String>(
        'terms_and_condition',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _privacyPolicyMeta = const VerificationMeta(
    'privacyPolicy',
  );
  @override
  late final GeneratedColumn<String> privacyPolicy = GeneratedColumn<String>(
    'privacy_policy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountDeletionMeta = const VerificationMeta(
    'accountDeletion',
  );
  @override
  late final GeneratedColumn<String> accountDeletion = GeneratedColumn<String>(
    'account_deletion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _appUrlMeta = const VerificationMeta('appUrl');
  @override
  late final GeneratedColumn<String> appUrl = GeneratedColumn<String>(
    'app_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _playStoreUrlMeta = const VerificationMeta(
    'playStoreUrl',
  );
  @override
  late final GeneratedColumn<String> playStoreUrl = GeneratedColumn<String>(
    'play_store_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _displayWinnerMeta = const VerificationMeta(
    'displayWinner',
  );
  @override
  late final GeneratedColumn<bool> displayWinner = GeneratedColumn<bool>(
    'display_winner',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("display_winner" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _depositMinAmountMeta = const VerificationMeta(
    'depositMinAmount',
  );
  @override
  late final GeneratedColumn<int> depositMinAmount = GeneratedColumn<int>(
    'deposit_min_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _depositMaxAmountMeta = const VerificationMeta(
    'depositMaxAmount',
  );
  @override
  late final GeneratedColumn<int> depositMaxAmount = GeneratedColumn<int>(
    'deposit_max_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _withdrawMinAmountMeta = const VerificationMeta(
    'withdrawMinAmount',
  );
  @override
  late final GeneratedColumn<int> withdrawMinAmount = GeneratedColumn<int>(
    'withdraw_min_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _withdrawMaxAmountMeta = const VerificationMeta(
    'withdrawMaxAmount',
  );
  @override
  late final GeneratedColumn<int> withdrawMaxAmount = GeneratedColumn<int>(
    'withdraw_max_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    viber,
    telegram,
    howToVideo,
    howToPlay,
    cashInVideo,
    cashOutVideo,
    serviceTime,
    cashInSuccessMessage,
    cashOutSuccessMessage,
    termsAndCondition,
    privacyPolicy,
    accountDeletion,
    appUrl,
    playStoreUrl,
    displayWinner,
    depositMinAmount,
    depositMaxAmount,
    withdrawMinAmount,
    withdrawMaxAmount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_config';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppConfigData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('viber')) {
      context.handle(
        _viberMeta,
        viber.isAcceptableOrUnknown(data['viber']!, _viberMeta),
      );
    }
    if (data.containsKey('telegram')) {
      context.handle(
        _telegramMeta,
        telegram.isAcceptableOrUnknown(data['telegram']!, _telegramMeta),
      );
    }
    if (data.containsKey('how_to_video')) {
      context.handle(
        _howToVideoMeta,
        howToVideo.isAcceptableOrUnknown(
          data['how_to_video']!,
          _howToVideoMeta,
        ),
      );
    }
    if (data.containsKey('how_to_play')) {
      context.handle(
        _howToPlayMeta,
        howToPlay.isAcceptableOrUnknown(data['how_to_play']!, _howToPlayMeta),
      );
    }
    if (data.containsKey('cash_in_video')) {
      context.handle(
        _cashInVideoMeta,
        cashInVideo.isAcceptableOrUnknown(
          data['cash_in_video']!,
          _cashInVideoMeta,
        ),
      );
    }
    if (data.containsKey('cash_out_video')) {
      context.handle(
        _cashOutVideoMeta,
        cashOutVideo.isAcceptableOrUnknown(
          data['cash_out_video']!,
          _cashOutVideoMeta,
        ),
      );
    }
    if (data.containsKey('service_time')) {
      context.handle(
        _serviceTimeMeta,
        serviceTime.isAcceptableOrUnknown(
          data['service_time']!,
          _serviceTimeMeta,
        ),
      );
    }
    if (data.containsKey('cash_in_success_message')) {
      context.handle(
        _cashInSuccessMessageMeta,
        cashInSuccessMessage.isAcceptableOrUnknown(
          data['cash_in_success_message']!,
          _cashInSuccessMessageMeta,
        ),
      );
    }
    if (data.containsKey('cash_out_success_message')) {
      context.handle(
        _cashOutSuccessMessageMeta,
        cashOutSuccessMessage.isAcceptableOrUnknown(
          data['cash_out_success_message']!,
          _cashOutSuccessMessageMeta,
        ),
      );
    }
    if (data.containsKey('terms_and_condition')) {
      context.handle(
        _termsAndConditionMeta,
        termsAndCondition.isAcceptableOrUnknown(
          data['terms_and_condition']!,
          _termsAndConditionMeta,
        ),
      );
    }
    if (data.containsKey('privacy_policy')) {
      context.handle(
        _privacyPolicyMeta,
        privacyPolicy.isAcceptableOrUnknown(
          data['privacy_policy']!,
          _privacyPolicyMeta,
        ),
      );
    }
    if (data.containsKey('account_deletion')) {
      context.handle(
        _accountDeletionMeta,
        accountDeletion.isAcceptableOrUnknown(
          data['account_deletion']!,
          _accountDeletionMeta,
        ),
      );
    }
    if (data.containsKey('app_url')) {
      context.handle(
        _appUrlMeta,
        appUrl.isAcceptableOrUnknown(data['app_url']!, _appUrlMeta),
      );
    }
    if (data.containsKey('play_store_url')) {
      context.handle(
        _playStoreUrlMeta,
        playStoreUrl.isAcceptableOrUnknown(
          data['play_store_url']!,
          _playStoreUrlMeta,
        ),
      );
    }
    if (data.containsKey('display_winner')) {
      context.handle(
        _displayWinnerMeta,
        displayWinner.isAcceptableOrUnknown(
          data['display_winner']!,
          _displayWinnerMeta,
        ),
      );
    }
    if (data.containsKey('deposit_min_amount')) {
      context.handle(
        _depositMinAmountMeta,
        depositMinAmount.isAcceptableOrUnknown(
          data['deposit_min_amount']!,
          _depositMinAmountMeta,
        ),
      );
    }
    if (data.containsKey('deposit_max_amount')) {
      context.handle(
        _depositMaxAmountMeta,
        depositMaxAmount.isAcceptableOrUnknown(
          data['deposit_max_amount']!,
          _depositMaxAmountMeta,
        ),
      );
    }
    if (data.containsKey('withdraw_min_amount')) {
      context.handle(
        _withdrawMinAmountMeta,
        withdrawMinAmount.isAcceptableOrUnknown(
          data['withdraw_min_amount']!,
          _withdrawMinAmountMeta,
        ),
      );
    }
    if (data.containsKey('withdraw_max_amount')) {
      context.handle(
        _withdrawMaxAmountMeta,
        withdrawMaxAmount.isAcceptableOrUnknown(
          data['withdraw_max_amount']!,
          _withdrawMaxAmountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppConfigData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppConfigData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      viber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}viber'],
      ),
      telegram: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telegram'],
      ),
      howToVideo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}how_to_video'],
      ),
      howToPlay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}how_to_play'],
      ),
      cashInVideo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cash_in_video'],
      ),
      cashOutVideo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cash_out_video'],
      ),
      serviceTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_time'],
      ),
      cashInSuccessMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cash_in_success_message'],
      ),
      cashOutSuccessMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cash_out_success_message'],
      ),
      termsAndCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}terms_and_condition'],
      ),
      privacyPolicy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}privacy_policy'],
      ),
      accountDeletion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_deletion'],
      ),
      appUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app_url'],
      ),
      playStoreUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}play_store_url'],
      ),
      displayWinner: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}display_winner'],
      )!,
      depositMinAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit_min_amount'],
      )!,
      depositMaxAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit_max_amount'],
      )!,
      withdrawMinAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withdraw_min_amount'],
      )!,
      withdrawMaxAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withdraw_max_amount'],
      )!,
    );
  }

  @override
  $AppConfigTable createAlias(String alias) {
    return $AppConfigTable(attachedDatabase, alias);
  }
}

class AppConfigData extends DataClass implements Insertable<AppConfigData> {
  final int id;
  final String? viber;
  final String? telegram;
  final String? howToVideo;
  final String? howToPlay;
  final String? cashInVideo;
  final String? cashOutVideo;
  final String? serviceTime;
  final String? cashInSuccessMessage;
  final String? cashOutSuccessMessage;
  final String? termsAndCondition;
  final String? privacyPolicy;
  final String? accountDeletion;
  final String? appUrl;
  final String? playStoreUrl;
  final bool displayWinner;
  final int depositMinAmount;
  final int depositMaxAmount;
  final int withdrawMinAmount;
  final int withdrawMaxAmount;
  const AppConfigData({
    required this.id,
    this.viber,
    this.telegram,
    this.howToVideo,
    this.howToPlay,
    this.cashInVideo,
    this.cashOutVideo,
    this.serviceTime,
    this.cashInSuccessMessage,
    this.cashOutSuccessMessage,
    this.termsAndCondition,
    this.privacyPolicy,
    this.accountDeletion,
    this.appUrl,
    this.playStoreUrl,
    required this.displayWinner,
    required this.depositMinAmount,
    required this.depositMaxAmount,
    required this.withdrawMinAmount,
    required this.withdrawMaxAmount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || viber != null) {
      map['viber'] = Variable<String>(viber);
    }
    if (!nullToAbsent || telegram != null) {
      map['telegram'] = Variable<String>(telegram);
    }
    if (!nullToAbsent || howToVideo != null) {
      map['how_to_video'] = Variable<String>(howToVideo);
    }
    if (!nullToAbsent || howToPlay != null) {
      map['how_to_play'] = Variable<String>(howToPlay);
    }
    if (!nullToAbsent || cashInVideo != null) {
      map['cash_in_video'] = Variable<String>(cashInVideo);
    }
    if (!nullToAbsent || cashOutVideo != null) {
      map['cash_out_video'] = Variable<String>(cashOutVideo);
    }
    if (!nullToAbsent || serviceTime != null) {
      map['service_time'] = Variable<String>(serviceTime);
    }
    if (!nullToAbsent || cashInSuccessMessage != null) {
      map['cash_in_success_message'] = Variable<String>(cashInSuccessMessage);
    }
    if (!nullToAbsent || cashOutSuccessMessage != null) {
      map['cash_out_success_message'] = Variable<String>(cashOutSuccessMessage);
    }
    if (!nullToAbsent || termsAndCondition != null) {
      map['terms_and_condition'] = Variable<String>(termsAndCondition);
    }
    if (!nullToAbsent || privacyPolicy != null) {
      map['privacy_policy'] = Variable<String>(privacyPolicy);
    }
    if (!nullToAbsent || accountDeletion != null) {
      map['account_deletion'] = Variable<String>(accountDeletion);
    }
    if (!nullToAbsent || appUrl != null) {
      map['app_url'] = Variable<String>(appUrl);
    }
    if (!nullToAbsent || playStoreUrl != null) {
      map['play_store_url'] = Variable<String>(playStoreUrl);
    }
    map['display_winner'] = Variable<bool>(displayWinner);
    map['deposit_min_amount'] = Variable<int>(depositMinAmount);
    map['deposit_max_amount'] = Variable<int>(depositMaxAmount);
    map['withdraw_min_amount'] = Variable<int>(withdrawMinAmount);
    map['withdraw_max_amount'] = Variable<int>(withdrawMaxAmount);
    return map;
  }

  AppConfigCompanion toCompanion(bool nullToAbsent) {
    return AppConfigCompanion(
      id: Value(id),
      viber: viber == null && nullToAbsent
          ? const Value.absent()
          : Value(viber),
      telegram: telegram == null && nullToAbsent
          ? const Value.absent()
          : Value(telegram),
      howToVideo: howToVideo == null && nullToAbsent
          ? const Value.absent()
          : Value(howToVideo),
      howToPlay: howToPlay == null && nullToAbsent
          ? const Value.absent()
          : Value(howToPlay),
      cashInVideo: cashInVideo == null && nullToAbsent
          ? const Value.absent()
          : Value(cashInVideo),
      cashOutVideo: cashOutVideo == null && nullToAbsent
          ? const Value.absent()
          : Value(cashOutVideo),
      serviceTime: serviceTime == null && nullToAbsent
          ? const Value.absent()
          : Value(serviceTime),
      cashInSuccessMessage: cashInSuccessMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(cashInSuccessMessage),
      cashOutSuccessMessage: cashOutSuccessMessage == null && nullToAbsent
          ? const Value.absent()
          : Value(cashOutSuccessMessage),
      termsAndCondition: termsAndCondition == null && nullToAbsent
          ? const Value.absent()
          : Value(termsAndCondition),
      privacyPolicy: privacyPolicy == null && nullToAbsent
          ? const Value.absent()
          : Value(privacyPolicy),
      accountDeletion: accountDeletion == null && nullToAbsent
          ? const Value.absent()
          : Value(accountDeletion),
      appUrl: appUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(appUrl),
      playStoreUrl: playStoreUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(playStoreUrl),
      displayWinner: Value(displayWinner),
      depositMinAmount: Value(depositMinAmount),
      depositMaxAmount: Value(depositMaxAmount),
      withdrawMinAmount: Value(withdrawMinAmount),
      withdrawMaxAmount: Value(withdrawMaxAmount),
    );
  }

  factory AppConfigData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppConfigData(
      id: serializer.fromJson<int>(json['id']),
      viber: serializer.fromJson<String?>(json['viber']),
      telegram: serializer.fromJson<String?>(json['telegram']),
      howToVideo: serializer.fromJson<String?>(json['howToVideo']),
      howToPlay: serializer.fromJson<String?>(json['howToPlay']),
      cashInVideo: serializer.fromJson<String?>(json['cashInVideo']),
      cashOutVideo: serializer.fromJson<String?>(json['cashOutVideo']),
      serviceTime: serializer.fromJson<String?>(json['serviceTime']),
      cashInSuccessMessage: serializer.fromJson<String?>(
        json['cashInSuccessMessage'],
      ),
      cashOutSuccessMessage: serializer.fromJson<String?>(
        json['cashOutSuccessMessage'],
      ),
      termsAndCondition: serializer.fromJson<String?>(
        json['termsAndCondition'],
      ),
      privacyPolicy: serializer.fromJson<String?>(json['privacyPolicy']),
      accountDeletion: serializer.fromJson<String?>(json['accountDeletion']),
      appUrl: serializer.fromJson<String?>(json['appUrl']),
      playStoreUrl: serializer.fromJson<String?>(json['playStoreUrl']),
      displayWinner: serializer.fromJson<bool>(json['displayWinner']),
      depositMinAmount: serializer.fromJson<int>(json['depositMinAmount']),
      depositMaxAmount: serializer.fromJson<int>(json['depositMaxAmount']),
      withdrawMinAmount: serializer.fromJson<int>(json['withdrawMinAmount']),
      withdrawMaxAmount: serializer.fromJson<int>(json['withdrawMaxAmount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'viber': serializer.toJson<String?>(viber),
      'telegram': serializer.toJson<String?>(telegram),
      'howToVideo': serializer.toJson<String?>(howToVideo),
      'howToPlay': serializer.toJson<String?>(howToPlay),
      'cashInVideo': serializer.toJson<String?>(cashInVideo),
      'cashOutVideo': serializer.toJson<String?>(cashOutVideo),
      'serviceTime': serializer.toJson<String?>(serviceTime),
      'cashInSuccessMessage': serializer.toJson<String?>(cashInSuccessMessage),
      'cashOutSuccessMessage': serializer.toJson<String?>(
        cashOutSuccessMessage,
      ),
      'termsAndCondition': serializer.toJson<String?>(termsAndCondition),
      'privacyPolicy': serializer.toJson<String?>(privacyPolicy),
      'accountDeletion': serializer.toJson<String?>(accountDeletion),
      'appUrl': serializer.toJson<String?>(appUrl),
      'playStoreUrl': serializer.toJson<String?>(playStoreUrl),
      'displayWinner': serializer.toJson<bool>(displayWinner),
      'depositMinAmount': serializer.toJson<int>(depositMinAmount),
      'depositMaxAmount': serializer.toJson<int>(depositMaxAmount),
      'withdrawMinAmount': serializer.toJson<int>(withdrawMinAmount),
      'withdrawMaxAmount': serializer.toJson<int>(withdrawMaxAmount),
    };
  }

  AppConfigData copyWith({
    int? id,
    Value<String?> viber = const Value.absent(),
    Value<String?> telegram = const Value.absent(),
    Value<String?> howToVideo = const Value.absent(),
    Value<String?> howToPlay = const Value.absent(),
    Value<String?> cashInVideo = const Value.absent(),
    Value<String?> cashOutVideo = const Value.absent(),
    Value<String?> serviceTime = const Value.absent(),
    Value<String?> cashInSuccessMessage = const Value.absent(),
    Value<String?> cashOutSuccessMessage = const Value.absent(),
    Value<String?> termsAndCondition = const Value.absent(),
    Value<String?> privacyPolicy = const Value.absent(),
    Value<String?> accountDeletion = const Value.absent(),
    Value<String?> appUrl = const Value.absent(),
    Value<String?> playStoreUrl = const Value.absent(),
    bool? displayWinner,
    int? depositMinAmount,
    int? depositMaxAmount,
    int? withdrawMinAmount,
    int? withdrawMaxAmount,
  }) => AppConfigData(
    id: id ?? this.id,
    viber: viber.present ? viber.value : this.viber,
    telegram: telegram.present ? telegram.value : this.telegram,
    howToVideo: howToVideo.present ? howToVideo.value : this.howToVideo,
    howToPlay: howToPlay.present ? howToPlay.value : this.howToPlay,
    cashInVideo: cashInVideo.present ? cashInVideo.value : this.cashInVideo,
    cashOutVideo: cashOutVideo.present ? cashOutVideo.value : this.cashOutVideo,
    serviceTime: serviceTime.present ? serviceTime.value : this.serviceTime,
    cashInSuccessMessage: cashInSuccessMessage.present
        ? cashInSuccessMessage.value
        : this.cashInSuccessMessage,
    cashOutSuccessMessage: cashOutSuccessMessage.present
        ? cashOutSuccessMessage.value
        : this.cashOutSuccessMessage,
    termsAndCondition: termsAndCondition.present
        ? termsAndCondition.value
        : this.termsAndCondition,
    privacyPolicy: privacyPolicy.present
        ? privacyPolicy.value
        : this.privacyPolicy,
    accountDeletion: accountDeletion.present
        ? accountDeletion.value
        : this.accountDeletion,
    appUrl: appUrl.present ? appUrl.value : this.appUrl,
    playStoreUrl: playStoreUrl.present ? playStoreUrl.value : this.playStoreUrl,
    displayWinner: displayWinner ?? this.displayWinner,
    depositMinAmount: depositMinAmount ?? this.depositMinAmount,
    depositMaxAmount: depositMaxAmount ?? this.depositMaxAmount,
    withdrawMinAmount: withdrawMinAmount ?? this.withdrawMinAmount,
    withdrawMaxAmount: withdrawMaxAmount ?? this.withdrawMaxAmount,
  );
  AppConfigData copyWithCompanion(AppConfigCompanion data) {
    return AppConfigData(
      id: data.id.present ? data.id.value : this.id,
      viber: data.viber.present ? data.viber.value : this.viber,
      telegram: data.telegram.present ? data.telegram.value : this.telegram,
      howToVideo: data.howToVideo.present
          ? data.howToVideo.value
          : this.howToVideo,
      howToPlay: data.howToPlay.present ? data.howToPlay.value : this.howToPlay,
      cashInVideo: data.cashInVideo.present
          ? data.cashInVideo.value
          : this.cashInVideo,
      cashOutVideo: data.cashOutVideo.present
          ? data.cashOutVideo.value
          : this.cashOutVideo,
      serviceTime: data.serviceTime.present
          ? data.serviceTime.value
          : this.serviceTime,
      cashInSuccessMessage: data.cashInSuccessMessage.present
          ? data.cashInSuccessMessage.value
          : this.cashInSuccessMessage,
      cashOutSuccessMessage: data.cashOutSuccessMessage.present
          ? data.cashOutSuccessMessage.value
          : this.cashOutSuccessMessage,
      termsAndCondition: data.termsAndCondition.present
          ? data.termsAndCondition.value
          : this.termsAndCondition,
      privacyPolicy: data.privacyPolicy.present
          ? data.privacyPolicy.value
          : this.privacyPolicy,
      accountDeletion: data.accountDeletion.present
          ? data.accountDeletion.value
          : this.accountDeletion,
      appUrl: data.appUrl.present ? data.appUrl.value : this.appUrl,
      playStoreUrl: data.playStoreUrl.present
          ? data.playStoreUrl.value
          : this.playStoreUrl,
      displayWinner: data.displayWinner.present
          ? data.displayWinner.value
          : this.displayWinner,
      depositMinAmount: data.depositMinAmount.present
          ? data.depositMinAmount.value
          : this.depositMinAmount,
      depositMaxAmount: data.depositMaxAmount.present
          ? data.depositMaxAmount.value
          : this.depositMaxAmount,
      withdrawMinAmount: data.withdrawMinAmount.present
          ? data.withdrawMinAmount.value
          : this.withdrawMinAmount,
      withdrawMaxAmount: data.withdrawMaxAmount.present
          ? data.withdrawMaxAmount.value
          : this.withdrawMaxAmount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppConfigData(')
          ..write('id: $id, ')
          ..write('viber: $viber, ')
          ..write('telegram: $telegram, ')
          ..write('howToVideo: $howToVideo, ')
          ..write('howToPlay: $howToPlay, ')
          ..write('cashInVideo: $cashInVideo, ')
          ..write('cashOutVideo: $cashOutVideo, ')
          ..write('serviceTime: $serviceTime, ')
          ..write('cashInSuccessMessage: $cashInSuccessMessage, ')
          ..write('cashOutSuccessMessage: $cashOutSuccessMessage, ')
          ..write('termsAndCondition: $termsAndCondition, ')
          ..write('privacyPolicy: $privacyPolicy, ')
          ..write('accountDeletion: $accountDeletion, ')
          ..write('appUrl: $appUrl, ')
          ..write('playStoreUrl: $playStoreUrl, ')
          ..write('displayWinner: $displayWinner, ')
          ..write('depositMinAmount: $depositMinAmount, ')
          ..write('depositMaxAmount: $depositMaxAmount, ')
          ..write('withdrawMinAmount: $withdrawMinAmount, ')
          ..write('withdrawMaxAmount: $withdrawMaxAmount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    viber,
    telegram,
    howToVideo,
    howToPlay,
    cashInVideo,
    cashOutVideo,
    serviceTime,
    cashInSuccessMessage,
    cashOutSuccessMessage,
    termsAndCondition,
    privacyPolicy,
    accountDeletion,
    appUrl,
    playStoreUrl,
    displayWinner,
    depositMinAmount,
    depositMaxAmount,
    withdrawMinAmount,
    withdrawMaxAmount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppConfigData &&
          other.id == this.id &&
          other.viber == this.viber &&
          other.telegram == this.telegram &&
          other.howToVideo == this.howToVideo &&
          other.howToPlay == this.howToPlay &&
          other.cashInVideo == this.cashInVideo &&
          other.cashOutVideo == this.cashOutVideo &&
          other.serviceTime == this.serviceTime &&
          other.cashInSuccessMessage == this.cashInSuccessMessage &&
          other.cashOutSuccessMessage == this.cashOutSuccessMessage &&
          other.termsAndCondition == this.termsAndCondition &&
          other.privacyPolicy == this.privacyPolicy &&
          other.accountDeletion == this.accountDeletion &&
          other.appUrl == this.appUrl &&
          other.playStoreUrl == this.playStoreUrl &&
          other.displayWinner == this.displayWinner &&
          other.depositMinAmount == this.depositMinAmount &&
          other.depositMaxAmount == this.depositMaxAmount &&
          other.withdrawMinAmount == this.withdrawMinAmount &&
          other.withdrawMaxAmount == this.withdrawMaxAmount);
}

class AppConfigCompanion extends UpdateCompanion<AppConfigData> {
  final Value<int> id;
  final Value<String?> viber;
  final Value<String?> telegram;
  final Value<String?> howToVideo;
  final Value<String?> howToPlay;
  final Value<String?> cashInVideo;
  final Value<String?> cashOutVideo;
  final Value<String?> serviceTime;
  final Value<String?> cashInSuccessMessage;
  final Value<String?> cashOutSuccessMessage;
  final Value<String?> termsAndCondition;
  final Value<String?> privacyPolicy;
  final Value<String?> accountDeletion;
  final Value<String?> appUrl;
  final Value<String?> playStoreUrl;
  final Value<bool> displayWinner;
  final Value<int> depositMinAmount;
  final Value<int> depositMaxAmount;
  final Value<int> withdrawMinAmount;
  final Value<int> withdrawMaxAmount;
  const AppConfigCompanion({
    this.id = const Value.absent(),
    this.viber = const Value.absent(),
    this.telegram = const Value.absent(),
    this.howToVideo = const Value.absent(),
    this.howToPlay = const Value.absent(),
    this.cashInVideo = const Value.absent(),
    this.cashOutVideo = const Value.absent(),
    this.serviceTime = const Value.absent(),
    this.cashInSuccessMessage = const Value.absent(),
    this.cashOutSuccessMessage = const Value.absent(),
    this.termsAndCondition = const Value.absent(),
    this.privacyPolicy = const Value.absent(),
    this.accountDeletion = const Value.absent(),
    this.appUrl = const Value.absent(),
    this.playStoreUrl = const Value.absent(),
    this.displayWinner = const Value.absent(),
    this.depositMinAmount = const Value.absent(),
    this.depositMaxAmount = const Value.absent(),
    this.withdrawMinAmount = const Value.absent(),
    this.withdrawMaxAmount = const Value.absent(),
  });
  AppConfigCompanion.insert({
    this.id = const Value.absent(),
    this.viber = const Value.absent(),
    this.telegram = const Value.absent(),
    this.howToVideo = const Value.absent(),
    this.howToPlay = const Value.absent(),
    this.cashInVideo = const Value.absent(),
    this.cashOutVideo = const Value.absent(),
    this.serviceTime = const Value.absent(),
    this.cashInSuccessMessage = const Value.absent(),
    this.cashOutSuccessMessage = const Value.absent(),
    this.termsAndCondition = const Value.absent(),
    this.privacyPolicy = const Value.absent(),
    this.accountDeletion = const Value.absent(),
    this.appUrl = const Value.absent(),
    this.playStoreUrl = const Value.absent(),
    this.displayWinner = const Value.absent(),
    this.depositMinAmount = const Value.absent(),
    this.depositMaxAmount = const Value.absent(),
    this.withdrawMinAmount = const Value.absent(),
    this.withdrawMaxAmount = const Value.absent(),
  });
  static Insertable<AppConfigData> custom({
    Expression<int>? id,
    Expression<String>? viber,
    Expression<String>? telegram,
    Expression<String>? howToVideo,
    Expression<String>? howToPlay,
    Expression<String>? cashInVideo,
    Expression<String>? cashOutVideo,
    Expression<String>? serviceTime,
    Expression<String>? cashInSuccessMessage,
    Expression<String>? cashOutSuccessMessage,
    Expression<String>? termsAndCondition,
    Expression<String>? privacyPolicy,
    Expression<String>? accountDeletion,
    Expression<String>? appUrl,
    Expression<String>? playStoreUrl,
    Expression<bool>? displayWinner,
    Expression<int>? depositMinAmount,
    Expression<int>? depositMaxAmount,
    Expression<int>? withdrawMinAmount,
    Expression<int>? withdrawMaxAmount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (viber != null) 'viber': viber,
      if (telegram != null) 'telegram': telegram,
      if (howToVideo != null) 'how_to_video': howToVideo,
      if (howToPlay != null) 'how_to_play': howToPlay,
      if (cashInVideo != null) 'cash_in_video': cashInVideo,
      if (cashOutVideo != null) 'cash_out_video': cashOutVideo,
      if (serviceTime != null) 'service_time': serviceTime,
      if (cashInSuccessMessage != null)
        'cash_in_success_message': cashInSuccessMessage,
      if (cashOutSuccessMessage != null)
        'cash_out_success_message': cashOutSuccessMessage,
      if (termsAndCondition != null) 'terms_and_condition': termsAndCondition,
      if (privacyPolicy != null) 'privacy_policy': privacyPolicy,
      if (accountDeletion != null) 'account_deletion': accountDeletion,
      if (appUrl != null) 'app_url': appUrl,
      if (playStoreUrl != null) 'play_store_url': playStoreUrl,
      if (displayWinner != null) 'display_winner': displayWinner,
      if (depositMinAmount != null) 'deposit_min_amount': depositMinAmount,
      if (depositMaxAmount != null) 'deposit_max_amount': depositMaxAmount,
      if (withdrawMinAmount != null) 'withdraw_min_amount': withdrawMinAmount,
      if (withdrawMaxAmount != null) 'withdraw_max_amount': withdrawMaxAmount,
    });
  }

  AppConfigCompanion copyWith({
    Value<int>? id,
    Value<String?>? viber,
    Value<String?>? telegram,
    Value<String?>? howToVideo,
    Value<String?>? howToPlay,
    Value<String?>? cashInVideo,
    Value<String?>? cashOutVideo,
    Value<String?>? serviceTime,
    Value<String?>? cashInSuccessMessage,
    Value<String?>? cashOutSuccessMessage,
    Value<String?>? termsAndCondition,
    Value<String?>? privacyPolicy,
    Value<String?>? accountDeletion,
    Value<String?>? appUrl,
    Value<String?>? playStoreUrl,
    Value<bool>? displayWinner,
    Value<int>? depositMinAmount,
    Value<int>? depositMaxAmount,
    Value<int>? withdrawMinAmount,
    Value<int>? withdrawMaxAmount,
  }) {
    return AppConfigCompanion(
      id: id ?? this.id,
      viber: viber ?? this.viber,
      telegram: telegram ?? this.telegram,
      howToVideo: howToVideo ?? this.howToVideo,
      howToPlay: howToPlay ?? this.howToPlay,
      cashInVideo: cashInVideo ?? this.cashInVideo,
      cashOutVideo: cashOutVideo ?? this.cashOutVideo,
      serviceTime: serviceTime ?? this.serviceTime,
      cashInSuccessMessage: cashInSuccessMessage ?? this.cashInSuccessMessage,
      cashOutSuccessMessage:
          cashOutSuccessMessage ?? this.cashOutSuccessMessage,
      termsAndCondition: termsAndCondition ?? this.termsAndCondition,
      privacyPolicy: privacyPolicy ?? this.privacyPolicy,
      accountDeletion: accountDeletion ?? this.accountDeletion,
      appUrl: appUrl ?? this.appUrl,
      playStoreUrl: playStoreUrl ?? this.playStoreUrl,
      displayWinner: displayWinner ?? this.displayWinner,
      depositMinAmount: depositMinAmount ?? this.depositMinAmount,
      depositMaxAmount: depositMaxAmount ?? this.depositMaxAmount,
      withdrawMinAmount: withdrawMinAmount ?? this.withdrawMinAmount,
      withdrawMaxAmount: withdrawMaxAmount ?? this.withdrawMaxAmount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (viber.present) {
      map['viber'] = Variable<String>(viber.value);
    }
    if (telegram.present) {
      map['telegram'] = Variable<String>(telegram.value);
    }
    if (howToVideo.present) {
      map['how_to_video'] = Variable<String>(howToVideo.value);
    }
    if (howToPlay.present) {
      map['how_to_play'] = Variable<String>(howToPlay.value);
    }
    if (cashInVideo.present) {
      map['cash_in_video'] = Variable<String>(cashInVideo.value);
    }
    if (cashOutVideo.present) {
      map['cash_out_video'] = Variable<String>(cashOutVideo.value);
    }
    if (serviceTime.present) {
      map['service_time'] = Variable<String>(serviceTime.value);
    }
    if (cashInSuccessMessage.present) {
      map['cash_in_success_message'] = Variable<String>(
        cashInSuccessMessage.value,
      );
    }
    if (cashOutSuccessMessage.present) {
      map['cash_out_success_message'] = Variable<String>(
        cashOutSuccessMessage.value,
      );
    }
    if (termsAndCondition.present) {
      map['terms_and_condition'] = Variable<String>(termsAndCondition.value);
    }
    if (privacyPolicy.present) {
      map['privacy_policy'] = Variable<String>(privacyPolicy.value);
    }
    if (accountDeletion.present) {
      map['account_deletion'] = Variable<String>(accountDeletion.value);
    }
    if (appUrl.present) {
      map['app_url'] = Variable<String>(appUrl.value);
    }
    if (playStoreUrl.present) {
      map['play_store_url'] = Variable<String>(playStoreUrl.value);
    }
    if (displayWinner.present) {
      map['display_winner'] = Variable<bool>(displayWinner.value);
    }
    if (depositMinAmount.present) {
      map['deposit_min_amount'] = Variable<int>(depositMinAmount.value);
    }
    if (depositMaxAmount.present) {
      map['deposit_max_amount'] = Variable<int>(depositMaxAmount.value);
    }
    if (withdrawMinAmount.present) {
      map['withdraw_min_amount'] = Variable<int>(withdrawMinAmount.value);
    }
    if (withdrawMaxAmount.present) {
      map['withdraw_max_amount'] = Variable<int>(withdrawMaxAmount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppConfigCompanion(')
          ..write('id: $id, ')
          ..write('viber: $viber, ')
          ..write('telegram: $telegram, ')
          ..write('howToVideo: $howToVideo, ')
          ..write('howToPlay: $howToPlay, ')
          ..write('cashInVideo: $cashInVideo, ')
          ..write('cashOutVideo: $cashOutVideo, ')
          ..write('serviceTime: $serviceTime, ')
          ..write('cashInSuccessMessage: $cashInSuccessMessage, ')
          ..write('cashOutSuccessMessage: $cashOutSuccessMessage, ')
          ..write('termsAndCondition: $termsAndCondition, ')
          ..write('privacyPolicy: $privacyPolicy, ')
          ..write('accountDeletion: $accountDeletion, ')
          ..write('appUrl: $appUrl, ')
          ..write('playStoreUrl: $playStoreUrl, ')
          ..write('displayWinner: $displayWinner, ')
          ..write('depositMinAmount: $depositMinAmount, ')
          ..write('depositMaxAmount: $depositMaxAmount, ')
          ..write('withdrawMinAmount: $withdrawMinAmount, ')
          ..write('withdrawMaxAmount: $withdrawMaxAmount')
          ..write(')'))
        .toString();
  }
}

class $ThreedOrdersTable extends ThreedOrders
    with TableInfo<$ThreedOrdersTable, ThreedOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreedOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _betTimeMeta = const VerificationMeta(
    'betTime',
  );
  @override
  late final GeneratedColumn<String> betTime = GeneratedColumn<String>(
    'bet_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<String> count = GeneratedColumn<String>(
    'count',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _winAmountMeta = const VerificationMeta(
    'winAmount',
  );
  @override
  late final GeneratedColumn<double> winAmount = GeneratedColumn<double>(
    'win_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    orderNumber,
    userId,
    username,
    phoneNumber,
    betDate,
    betTime,
    count,
    amount,
    winAmount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'threed_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThreedOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    }
    if (data.containsKey('bet_time')) {
      context.handle(
        _betTimeMeta,
        betTime.isAcceptableOrUnknown(data['bet_time']!, _betTimeMeta),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('win_amount')) {
      context.handle(
        _winAmountMeta,
        winAmount.isAcceptableOrUnknown(data['win_amount']!, _winAmountMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {orderNumber};
  @override
  ThreedOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreedOrder(
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      ),
      betTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time'],
      ),
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}count'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      winAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}win_amount'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $ThreedOrdersTable createAlias(String alias) {
    return $ThreedOrdersTable(attachedDatabase, alias);
  }
}

class ThreedOrder extends DataClass implements Insertable<ThreedOrder> {
  final String orderNumber;
  final String? userId;
  final String? username;
  final String? phoneNumber;
  final String? betDate;
  final String? betTime;
  final String? count;
  final double? amount;
  final double? winAmount;
  final String? createdAt;
  const ThreedOrder({
    required this.orderNumber,
    this.userId,
    this.username,
    this.phoneNumber,
    this.betDate,
    this.betTime,
    this.count,
    this.amount,
    this.winAmount,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['order_number'] = Variable<String>(orderNumber);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || betDate != null) {
      map['bet_date'] = Variable<String>(betDate);
    }
    if (!nullToAbsent || betTime != null) {
      map['bet_time'] = Variable<String>(betTime);
    }
    if (!nullToAbsent || count != null) {
      map['count'] = Variable<String>(count);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || winAmount != null) {
      map['win_amount'] = Variable<double>(winAmount);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  ThreedOrdersCompanion toCompanion(bool nullToAbsent) {
    return ThreedOrdersCompanion(
      orderNumber: Value(orderNumber),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      betDate: betDate == null && nullToAbsent
          ? const Value.absent()
          : Value(betDate),
      betTime: betTime == null && nullToAbsent
          ? const Value.absent()
          : Value(betTime),
      count: count == null && nullToAbsent
          ? const Value.absent()
          : Value(count),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      winAmount: winAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(winAmount),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory ThreedOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreedOrder(
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
      userId: serializer.fromJson<String?>(json['userId']),
      username: serializer.fromJson<String?>(json['username']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      betDate: serializer.fromJson<String?>(json['betDate']),
      betTime: serializer.fromJson<String?>(json['betTime']),
      count: serializer.fromJson<String?>(json['count']),
      amount: serializer.fromJson<double?>(json['amount']),
      winAmount: serializer.fromJson<double?>(json['winAmount']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'orderNumber': serializer.toJson<String>(orderNumber),
      'userId': serializer.toJson<String?>(userId),
      'username': serializer.toJson<String?>(username),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'betDate': serializer.toJson<String?>(betDate),
      'betTime': serializer.toJson<String?>(betTime),
      'count': serializer.toJson<String?>(count),
      'amount': serializer.toJson<double?>(amount),
      'winAmount': serializer.toJson<double?>(winAmount),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  ThreedOrder copyWith({
    String? orderNumber,
    Value<String?> userId = const Value.absent(),
    Value<String?> username = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> betDate = const Value.absent(),
    Value<String?> betTime = const Value.absent(),
    Value<String?> count = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<double?> winAmount = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
  }) => ThreedOrder(
    orderNumber: orderNumber ?? this.orderNumber,
    userId: userId.present ? userId.value : this.userId,
    username: username.present ? username.value : this.username,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    betDate: betDate.present ? betDate.value : this.betDate,
    betTime: betTime.present ? betTime.value : this.betTime,
    count: count.present ? count.value : this.count,
    amount: amount.present ? amount.value : this.amount,
    winAmount: winAmount.present ? winAmount.value : this.winAmount,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  ThreedOrder copyWithCompanion(ThreedOrdersCompanion data) {
    return ThreedOrder(
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
      userId: data.userId.present ? data.userId.value : this.userId,
      username: data.username.present ? data.username.value : this.username,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      betTime: data.betTime.present ? data.betTime.value : this.betTime,
      count: data.count.present ? data.count.value : this.count,
      amount: data.amount.present ? data.amount.value : this.amount,
      winAmount: data.winAmount.present ? data.winAmount.value : this.winAmount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreedOrder(')
          ..write('orderNumber: $orderNumber, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('count: $count, ')
          ..write('amount: $amount, ')
          ..write('winAmount: $winAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    orderNumber,
    userId,
    username,
    phoneNumber,
    betDate,
    betTime,
    count,
    amount,
    winAmount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreedOrder &&
          other.orderNumber == this.orderNumber &&
          other.userId == this.userId &&
          other.username == this.username &&
          other.phoneNumber == this.phoneNumber &&
          other.betDate == this.betDate &&
          other.betTime == this.betTime &&
          other.count == this.count &&
          other.amount == this.amount &&
          other.winAmount == this.winAmount &&
          other.createdAt == this.createdAt);
}

class ThreedOrdersCompanion extends UpdateCompanion<ThreedOrder> {
  final Value<String> orderNumber;
  final Value<String?> userId;
  final Value<String?> username;
  final Value<String?> phoneNumber;
  final Value<String?> betDate;
  final Value<String?> betTime;
  final Value<String?> count;
  final Value<double?> amount;
  final Value<double?> winAmount;
  final Value<String?> createdAt;
  final Value<int> rowid;
  const ThreedOrdersCompanion({
    this.orderNumber = const Value.absent(),
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.betDate = const Value.absent(),
    this.betTime = const Value.absent(),
    this.count = const Value.absent(),
    this.amount = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ThreedOrdersCompanion.insert({
    required String orderNumber,
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.betDate = const Value.absent(),
    this.betTime = const Value.absent(),
    this.count = const Value.absent(),
    this.amount = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderNumber = Value(orderNumber);
  static Insertable<ThreedOrder> custom({
    Expression<String>? orderNumber,
    Expression<String>? userId,
    Expression<String>? username,
    Expression<String>? phoneNumber,
    Expression<String>? betDate,
    Expression<String>? betTime,
    Expression<String>? count,
    Expression<double>? amount,
    Expression<double>? winAmount,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (orderNumber != null) 'order_number': orderNumber,
      if (userId != null) 'user_id': userId,
      if (username != null) 'username': username,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (betDate != null) 'bet_date': betDate,
      if (betTime != null) 'bet_time': betTime,
      if (count != null) 'count': count,
      if (amount != null) 'amount': amount,
      if (winAmount != null) 'win_amount': winAmount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ThreedOrdersCompanion copyWith({
    Value<String>? orderNumber,
    Value<String?>? userId,
    Value<String?>? username,
    Value<String?>? phoneNumber,
    Value<String?>? betDate,
    Value<String?>? betTime,
    Value<String?>? count,
    Value<double?>? amount,
    Value<double?>? winAmount,
    Value<String?>? createdAt,
    Value<int>? rowid,
  }) {
    return ThreedOrdersCompanion(
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      betDate: betDate ?? this.betDate,
      betTime: betTime ?? this.betTime,
      count: count ?? this.count,
      amount: amount ?? this.amount,
      winAmount: winAmount ?? this.winAmount,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (betTime.present) {
      map['bet_time'] = Variable<String>(betTime.value);
    }
    if (count.present) {
      map['count'] = Variable<String>(count.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (winAmount.present) {
      map['win_amount'] = Variable<double>(winAmount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreedOrdersCompanion(')
          ..write('orderNumber: $orderNumber, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('count: $count, ')
          ..write('amount: $amount, ')
          ..write('winAmount: $winAmount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ThreedOrderedBetItemsTable extends ThreedOrderedBetItems
    with TableInfo<$ThreedOrderedBetItemsTable, ThreedOrderedBetItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreedOrderedBetItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _winAmountMeta = const VerificationMeta(
    'winAmount',
  );
  @override
  late final GeneratedColumn<double> winAmount = GeneratedColumn<double>(
    'win_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES threed_orders (order_number) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    number,
    amount,
    status,
    winAmount,
    orderNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'threed_ordered_bet_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThreedOrderedBetItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('win_amount')) {
      context.handle(
        _winAmountMeta,
        winAmount.isAcceptableOrUnknown(data['win_amount']!, _winAmountMeta),
      );
    }
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ThreedOrderedBetItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreedOrderedBetItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      winAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}win_amount'],
      ),
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
    );
  }

  @override
  $ThreedOrderedBetItemsTable createAlias(String alias) {
    return $ThreedOrderedBetItemsTable(attachedDatabase, alias);
  }
}

class ThreedOrderedBetItem extends DataClass
    implements Insertable<ThreedOrderedBetItem> {
  final int id;
  final String? number;
  final double? amount;
  final String? status;
  final double? winAmount;
  final String orderNumber;
  const ThreedOrderedBetItem({
    required this.id,
    this.number,
    this.amount,
    this.status,
    this.winAmount,
    required this.orderNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<String>(number);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || winAmount != null) {
      map['win_amount'] = Variable<double>(winAmount);
    }
    map['order_number'] = Variable<String>(orderNumber);
    return map;
  }

  ThreedOrderedBetItemsCompanion toCompanion(bool nullToAbsent) {
    return ThreedOrderedBetItemsCompanion(
      id: Value(id),
      number: number == null && nullToAbsent
          ? const Value.absent()
          : Value(number),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      winAmount: winAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(winAmount),
      orderNumber: Value(orderNumber),
    );
  }

  factory ThreedOrderedBetItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreedOrderedBetItem(
      id: serializer.fromJson<int>(json['id']),
      number: serializer.fromJson<String?>(json['number']),
      amount: serializer.fromJson<double?>(json['amount']),
      status: serializer.fromJson<String?>(json['status']),
      winAmount: serializer.fromJson<double?>(json['winAmount']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'number': serializer.toJson<String?>(number),
      'amount': serializer.toJson<double?>(amount),
      'status': serializer.toJson<String?>(status),
      'winAmount': serializer.toJson<double?>(winAmount),
      'orderNumber': serializer.toJson<String>(orderNumber),
    };
  }

  ThreedOrderedBetItem copyWith({
    int? id,
    Value<String?> number = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<double?> winAmount = const Value.absent(),
    String? orderNumber,
  }) => ThreedOrderedBetItem(
    id: id ?? this.id,
    number: number.present ? number.value : this.number,
    amount: amount.present ? amount.value : this.amount,
    status: status.present ? status.value : this.status,
    winAmount: winAmount.present ? winAmount.value : this.winAmount,
    orderNumber: orderNumber ?? this.orderNumber,
  );
  ThreedOrderedBetItem copyWithCompanion(ThreedOrderedBetItemsCompanion data) {
    return ThreedOrderedBetItem(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      amount: data.amount.present ? data.amount.value : this.amount,
      status: data.status.present ? data.status.value : this.status,
      winAmount: data.winAmount.present ? data.winAmount.value : this.winAmount,
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreedOrderedBetItem(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('winAmount: $winAmount, ')
          ..write('orderNumber: $orderNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, number, amount, status, winAmount, orderNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreedOrderedBetItem &&
          other.id == this.id &&
          other.number == this.number &&
          other.amount == this.amount &&
          other.status == this.status &&
          other.winAmount == this.winAmount &&
          other.orderNumber == this.orderNumber);
}

class ThreedOrderedBetItemsCompanion
    extends UpdateCompanion<ThreedOrderedBetItem> {
  final Value<int> id;
  final Value<String?> number;
  final Value<double?> amount;
  final Value<String?> status;
  final Value<double?> winAmount;
  final Value<String> orderNumber;
  const ThreedOrderedBetItemsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.orderNumber = const Value.absent(),
  });
  ThreedOrderedBetItemsCompanion.insert({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.winAmount = const Value.absent(),
    required String orderNumber,
  }) : orderNumber = Value(orderNumber);
  static Insertable<ThreedOrderedBetItem> custom({
    Expression<int>? id,
    Expression<String>? number,
    Expression<double>? amount,
    Expression<String>? status,
    Expression<double>? winAmount,
    Expression<String>? orderNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (amount != null) 'amount': amount,
      if (status != null) 'status': status,
      if (winAmount != null) 'win_amount': winAmount,
      if (orderNumber != null) 'order_number': orderNumber,
    });
  }

  ThreedOrderedBetItemsCompanion copyWith({
    Value<int>? id,
    Value<String?>? number,
    Value<double?>? amount,
    Value<String?>? status,
    Value<double?>? winAmount,
    Value<String>? orderNumber,
  }) {
    return ThreedOrderedBetItemsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      winAmount: winAmount ?? this.winAmount,
      orderNumber: orderNumber ?? this.orderNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (winAmount.present) {
      map['win_amount'] = Variable<double>(winAmount.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreedOrderedBetItemsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('winAmount: $winAmount, ')
          ..write('orderNumber: $orderNumber')
          ..write(')'))
        .toString();
  }
}

class $TwodOrdersTable extends TwodOrders
    with TableInfo<$TwodOrdersTable, TwodOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TwodOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _betTimeMeta = const VerificationMeta(
    'betTime',
  );
  @override
  late final GeneratedColumn<String> betTime = GeneratedColumn<String>(
    'bet_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<String> count = GeneratedColumn<String>(
    'count',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _winAmountMeta = const VerificationMeta(
    'winAmount',
  );
  @override
  late final GeneratedColumn<double> winAmount = GeneratedColumn<double>(
    'win_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    orderNumber,
    userId,
    username,
    phoneNumber,
    betDate,
    betTime,
    count,
    amount,
    winAmount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'twod_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<TwodOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    }
    if (data.containsKey('bet_time')) {
      context.handle(
        _betTimeMeta,
        betTime.isAcceptableOrUnknown(data['bet_time']!, _betTimeMeta),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('win_amount')) {
      context.handle(
        _winAmountMeta,
        winAmount.isAcceptableOrUnknown(data['win_amount']!, _winAmountMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {orderNumber};
  @override
  TwodOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TwodOrder(
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      ),
      betTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time'],
      ),
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}count'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      winAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}win_amount'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
    );
  }

  @override
  $TwodOrdersTable createAlias(String alias) {
    return $TwodOrdersTable(attachedDatabase, alias);
  }
}

class TwodOrder extends DataClass implements Insertable<TwodOrder> {
  final String orderNumber;
  final String? userId;
  final String? username;
  final String? phoneNumber;
  final String? betDate;
  final String? betTime;
  final String? count;
  final double? amount;
  final double? winAmount;
  final String? createdAt;
  const TwodOrder({
    required this.orderNumber,
    this.userId,
    this.username,
    this.phoneNumber,
    this.betDate,
    this.betTime,
    this.count,
    this.amount,
    this.winAmount,
    this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['order_number'] = Variable<String>(orderNumber);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || betDate != null) {
      map['bet_date'] = Variable<String>(betDate);
    }
    if (!nullToAbsent || betTime != null) {
      map['bet_time'] = Variable<String>(betTime);
    }
    if (!nullToAbsent || count != null) {
      map['count'] = Variable<String>(count);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || winAmount != null) {
      map['win_amount'] = Variable<double>(winAmount);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    return map;
  }

  TwodOrdersCompanion toCompanion(bool nullToAbsent) {
    return TwodOrdersCompanion(
      orderNumber: Value(orderNumber),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      betDate: betDate == null && nullToAbsent
          ? const Value.absent()
          : Value(betDate),
      betTime: betTime == null && nullToAbsent
          ? const Value.absent()
          : Value(betTime),
      count: count == null && nullToAbsent
          ? const Value.absent()
          : Value(count),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      winAmount: winAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(winAmount),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
    );
  }

  factory TwodOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TwodOrder(
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
      userId: serializer.fromJson<String?>(json['userId']),
      username: serializer.fromJson<String?>(json['username']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      betDate: serializer.fromJson<String?>(json['betDate']),
      betTime: serializer.fromJson<String?>(json['betTime']),
      count: serializer.fromJson<String?>(json['count']),
      amount: serializer.fromJson<double?>(json['amount']),
      winAmount: serializer.fromJson<double?>(json['winAmount']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'orderNumber': serializer.toJson<String>(orderNumber),
      'userId': serializer.toJson<String?>(userId),
      'username': serializer.toJson<String?>(username),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'betDate': serializer.toJson<String?>(betDate),
      'betTime': serializer.toJson<String?>(betTime),
      'count': serializer.toJson<String?>(count),
      'amount': serializer.toJson<double?>(amount),
      'winAmount': serializer.toJson<double?>(winAmount),
      'createdAt': serializer.toJson<String?>(createdAt),
    };
  }

  TwodOrder copyWith({
    String? orderNumber,
    Value<String?> userId = const Value.absent(),
    Value<String?> username = const Value.absent(),
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> betDate = const Value.absent(),
    Value<String?> betTime = const Value.absent(),
    Value<String?> count = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<double?> winAmount = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
  }) => TwodOrder(
    orderNumber: orderNumber ?? this.orderNumber,
    userId: userId.present ? userId.value : this.userId,
    username: username.present ? username.value : this.username,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    betDate: betDate.present ? betDate.value : this.betDate,
    betTime: betTime.present ? betTime.value : this.betTime,
    count: count.present ? count.value : this.count,
    amount: amount.present ? amount.value : this.amount,
    winAmount: winAmount.present ? winAmount.value : this.winAmount,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
  );
  TwodOrder copyWithCompanion(TwodOrdersCompanion data) {
    return TwodOrder(
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
      userId: data.userId.present ? data.userId.value : this.userId,
      username: data.username.present ? data.username.value : this.username,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      betTime: data.betTime.present ? data.betTime.value : this.betTime,
      count: data.count.present ? data.count.value : this.count,
      amount: data.amount.present ? data.amount.value : this.amount,
      winAmount: data.winAmount.present ? data.winAmount.value : this.winAmount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TwodOrder(')
          ..write('orderNumber: $orderNumber, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('count: $count, ')
          ..write('amount: $amount, ')
          ..write('winAmount: $winAmount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    orderNumber,
    userId,
    username,
    phoneNumber,
    betDate,
    betTime,
    count,
    amount,
    winAmount,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TwodOrder &&
          other.orderNumber == this.orderNumber &&
          other.userId == this.userId &&
          other.username == this.username &&
          other.phoneNumber == this.phoneNumber &&
          other.betDate == this.betDate &&
          other.betTime == this.betTime &&
          other.count == this.count &&
          other.amount == this.amount &&
          other.winAmount == this.winAmount &&
          other.createdAt == this.createdAt);
}

class TwodOrdersCompanion extends UpdateCompanion<TwodOrder> {
  final Value<String> orderNumber;
  final Value<String?> userId;
  final Value<String?> username;
  final Value<String?> phoneNumber;
  final Value<String?> betDate;
  final Value<String?> betTime;
  final Value<String?> count;
  final Value<double?> amount;
  final Value<double?> winAmount;
  final Value<String?> createdAt;
  final Value<int> rowid;
  const TwodOrdersCompanion({
    this.orderNumber = const Value.absent(),
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.betDate = const Value.absent(),
    this.betTime = const Value.absent(),
    this.count = const Value.absent(),
    this.amount = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TwodOrdersCompanion.insert({
    required String orderNumber,
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.betDate = const Value.absent(),
    this.betTime = const Value.absent(),
    this.count = const Value.absent(),
    this.amount = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : orderNumber = Value(orderNumber);
  static Insertable<TwodOrder> custom({
    Expression<String>? orderNumber,
    Expression<String>? userId,
    Expression<String>? username,
    Expression<String>? phoneNumber,
    Expression<String>? betDate,
    Expression<String>? betTime,
    Expression<String>? count,
    Expression<double>? amount,
    Expression<double>? winAmount,
    Expression<String>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (orderNumber != null) 'order_number': orderNumber,
      if (userId != null) 'user_id': userId,
      if (username != null) 'username': username,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (betDate != null) 'bet_date': betDate,
      if (betTime != null) 'bet_time': betTime,
      if (count != null) 'count': count,
      if (amount != null) 'amount': amount,
      if (winAmount != null) 'win_amount': winAmount,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TwodOrdersCompanion copyWith({
    Value<String>? orderNumber,
    Value<String?>? userId,
    Value<String?>? username,
    Value<String?>? phoneNumber,
    Value<String?>? betDate,
    Value<String?>? betTime,
    Value<String?>? count,
    Value<double?>? amount,
    Value<double?>? winAmount,
    Value<String?>? createdAt,
    Value<int>? rowid,
  }) {
    return TwodOrdersCompanion(
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      betDate: betDate ?? this.betDate,
      betTime: betTime ?? this.betTime,
      count: count ?? this.count,
      amount: amount ?? this.amount,
      winAmount: winAmount ?? this.winAmount,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (betTime.present) {
      map['bet_time'] = Variable<String>(betTime.value);
    }
    if (count.present) {
      map['count'] = Variable<String>(count.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (winAmount.present) {
      map['win_amount'] = Variable<double>(winAmount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TwodOrdersCompanion(')
          ..write('orderNumber: $orderNumber, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('count: $count, ')
          ..write('amount: $amount, ')
          ..write('winAmount: $winAmount, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TwodOrderedBetItemsTable extends TwodOrderedBetItems
    with TableInfo<$TwodOrderedBetItemsTable, TwodOrderedBetItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TwodOrderedBetItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _winAmountMeta = const VerificationMeta(
    'winAmount',
  );
  @override
  late final GeneratedColumn<double> winAmount = GeneratedColumn<double>(
    'win_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderNumberMeta = const VerificationMeta(
    'orderNumber',
  );
  @override
  late final GeneratedColumn<String> orderNumber = GeneratedColumn<String>(
    'order_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES twod_orders (order_number) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    number,
    amount,
    status,
    winAmount,
    orderNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'twod_ordered_bet_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TwodOrderedBetItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('win_amount')) {
      context.handle(
        _winAmountMeta,
        winAmount.isAcceptableOrUnknown(data['win_amount']!, _winAmountMeta),
      );
    }
    if (data.containsKey('order_number')) {
      context.handle(
        _orderNumberMeta,
        orderNumber.isAcceptableOrUnknown(
          data['order_number']!,
          _orderNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderNumberMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TwodOrderedBetItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TwodOrderedBetItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      ),
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      winAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}win_amount'],
      ),
      orderNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_number'],
      )!,
    );
  }

  @override
  $TwodOrderedBetItemsTable createAlias(String alias) {
    return $TwodOrderedBetItemsTable(attachedDatabase, alias);
  }
}

class TwodOrderedBetItem extends DataClass
    implements Insertable<TwodOrderedBetItem> {
  final int id;
  final String? number;
  final double? amount;
  final String? status;
  final double? winAmount;
  final String orderNumber;
  const TwodOrderedBetItem({
    required this.id,
    this.number,
    this.amount,
    this.status,
    this.winAmount,
    required this.orderNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || number != null) {
      map['number'] = Variable<String>(number);
    }
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || winAmount != null) {
      map['win_amount'] = Variable<double>(winAmount);
    }
    map['order_number'] = Variable<String>(orderNumber);
    return map;
  }

  TwodOrderedBetItemsCompanion toCompanion(bool nullToAbsent) {
    return TwodOrderedBetItemsCompanion(
      id: Value(id),
      number: number == null && nullToAbsent
          ? const Value.absent()
          : Value(number),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      winAmount: winAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(winAmount),
      orderNumber: Value(orderNumber),
    );
  }

  factory TwodOrderedBetItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TwodOrderedBetItem(
      id: serializer.fromJson<int>(json['id']),
      number: serializer.fromJson<String?>(json['number']),
      amount: serializer.fromJson<double?>(json['amount']),
      status: serializer.fromJson<String?>(json['status']),
      winAmount: serializer.fromJson<double?>(json['winAmount']),
      orderNumber: serializer.fromJson<String>(json['orderNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'number': serializer.toJson<String?>(number),
      'amount': serializer.toJson<double?>(amount),
      'status': serializer.toJson<String?>(status),
      'winAmount': serializer.toJson<double?>(winAmount),
      'orderNumber': serializer.toJson<String>(orderNumber),
    };
  }

  TwodOrderedBetItem copyWith({
    int? id,
    Value<String?> number = const Value.absent(),
    Value<double?> amount = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<double?> winAmount = const Value.absent(),
    String? orderNumber,
  }) => TwodOrderedBetItem(
    id: id ?? this.id,
    number: number.present ? number.value : this.number,
    amount: amount.present ? amount.value : this.amount,
    status: status.present ? status.value : this.status,
    winAmount: winAmount.present ? winAmount.value : this.winAmount,
    orderNumber: orderNumber ?? this.orderNumber,
  );
  TwodOrderedBetItem copyWithCompanion(TwodOrderedBetItemsCompanion data) {
    return TwodOrderedBetItem(
      id: data.id.present ? data.id.value : this.id,
      number: data.number.present ? data.number.value : this.number,
      amount: data.amount.present ? data.amount.value : this.amount,
      status: data.status.present ? data.status.value : this.status,
      winAmount: data.winAmount.present ? data.winAmount.value : this.winAmount,
      orderNumber: data.orderNumber.present
          ? data.orderNumber.value
          : this.orderNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TwodOrderedBetItem(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('winAmount: $winAmount, ')
          ..write('orderNumber: $orderNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, number, amount, status, winAmount, orderNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TwodOrderedBetItem &&
          other.id == this.id &&
          other.number == this.number &&
          other.amount == this.amount &&
          other.status == this.status &&
          other.winAmount == this.winAmount &&
          other.orderNumber == this.orderNumber);
}

class TwodOrderedBetItemsCompanion extends UpdateCompanion<TwodOrderedBetItem> {
  final Value<int> id;
  final Value<String?> number;
  final Value<double?> amount;
  final Value<String?> status;
  final Value<double?> winAmount;
  final Value<String> orderNumber;
  const TwodOrderedBetItemsCompanion({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.winAmount = const Value.absent(),
    this.orderNumber = const Value.absent(),
  });
  TwodOrderedBetItemsCompanion.insert({
    this.id = const Value.absent(),
    this.number = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.winAmount = const Value.absent(),
    required String orderNumber,
  }) : orderNumber = Value(orderNumber);
  static Insertable<TwodOrderedBetItem> custom({
    Expression<int>? id,
    Expression<String>? number,
    Expression<double>? amount,
    Expression<String>? status,
    Expression<double>? winAmount,
    Expression<String>? orderNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (number != null) 'number': number,
      if (amount != null) 'amount': amount,
      if (status != null) 'status': status,
      if (winAmount != null) 'win_amount': winAmount,
      if (orderNumber != null) 'order_number': orderNumber,
    });
  }

  TwodOrderedBetItemsCompanion copyWith({
    Value<int>? id,
    Value<String?>? number,
    Value<double?>? amount,
    Value<String?>? status,
    Value<double?>? winAmount,
    Value<String>? orderNumber,
  }) {
    return TwodOrderedBetItemsCompanion(
      id: id ?? this.id,
      number: number ?? this.number,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      winAmount: winAmount ?? this.winAmount,
      orderNumber: orderNumber ?? this.orderNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (winAmount.present) {
      map['win_amount'] = Variable<double>(winAmount.value);
    }
    if (orderNumber.present) {
      map['order_number'] = Variable<String>(orderNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TwodOrderedBetItemsCompanion(')
          ..write('id: $id, ')
          ..write('number: $number, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('winAmount: $winAmount, ')
          ..write('orderNumber: $orderNumber')
          ..write(')'))
        .toString();
  }
}

class $PaymentMethodsTable extends PaymentMethods
    with TableInfo<$PaymentMethodsTable, PaymentMethod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentMethodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentNameMeta = const VerificationMeta(
    'paymentName',
  );
  @override
  late final GeneratedColumn<String> paymentName = GeneratedColumn<String>(
    'payment_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imgUrlMeta = const VerificationMeta('imgUrl');
  @override
  late final GeneratedColumn<String> imgUrl = GeneratedColumn<String>(
    'img_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentTypeMeta = const VerificationMeta(
    'paymentType',
  );
  @override
  late final GeneratedColumn<String> paymentType = GeneratedColumn<String>(
    'payment_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _agentIdMeta = const VerificationMeta(
    'agentId',
  );
  @override
  late final GeneratedColumn<String> agentId = GeneratedColumn<String>(
    'agent_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    version,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    paymentName,
    imgUrl,
    paymentType,
    agentId,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_methods';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentMethod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedByMeta);
    }
    if (data.containsKey('payment_name')) {
      context.handle(
        _paymentNameMeta,
        paymentName.isAcceptableOrUnknown(
          data['payment_name']!,
          _paymentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentNameMeta);
    }
    if (data.containsKey('img_url')) {
      context.handle(
        _imgUrlMeta,
        imgUrl.isAcceptableOrUnknown(data['img_url']!, _imgUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imgUrlMeta);
    }
    if (data.containsKey('payment_type')) {
      context.handle(
        _paymentTypeMeta,
        paymentType.isAcceptableOrUnknown(
          data['payment_type']!,
          _paymentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentTypeMeta);
    }
    if (data.containsKey('agent_id')) {
      context.handle(
        _agentIdMeta,
        agentId.isAcceptableOrUnknown(data['agent_id']!, _agentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_agentIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentMethod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentMethod(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      paymentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_name'],
      )!,
      imgUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}img_url'],
      )!,
      paymentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_type'],
      )!,
      agentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}agent_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $PaymentMethodsTable createAlias(String alias) {
    return $PaymentMethodsTable(attachedDatabase, alias);
  }
}

class PaymentMethod extends DataClass implements Insertable<PaymentMethod> {
  final int id;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final String updatedBy;
  final String paymentName;
  final String imgUrl;
  final String paymentType;
  final String agentId;
  final String status;
  const PaymentMethod({
    required this.id,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    required this.paymentName,
    required this.imgUrl,
    required this.paymentType,
    required this.agentId,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['version'] = Variable<int>(version);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['created_by'] = Variable<String>(createdBy);
    map['updated_by'] = Variable<String>(updatedBy);
    map['payment_name'] = Variable<String>(paymentName);
    map['img_url'] = Variable<String>(imgUrl);
    map['payment_type'] = Variable<String>(paymentType);
    map['agent_id'] = Variable<String>(agentId);
    map['status'] = Variable<String>(status);
    return map;
  }

  PaymentMethodsCompanion toCompanion(bool nullToAbsent) {
    return PaymentMethodsCompanion(
      id: Value(id),
      version: Value(version),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: Value(createdBy),
      updatedBy: Value(updatedBy),
      paymentName: Value(paymentName),
      imgUrl: Value(imgUrl),
      paymentType: Value(paymentType),
      agentId: Value(agentId),
      status: Value(status),
    );
  }

  factory PaymentMethod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentMethod(
      id: serializer.fromJson<int>(json['id']),
      version: serializer.fromJson<int>(json['version']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String>(json['createdBy']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      paymentName: serializer.fromJson<String>(json['paymentName']),
      imgUrl: serializer.fromJson<String>(json['imgUrl']),
      paymentType: serializer.fromJson<String>(json['paymentType']),
      agentId: serializer.fromJson<String>(json['agentId']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'version': serializer.toJson<int>(version),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String>(createdBy),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'paymentName': serializer.toJson<String>(paymentName),
      'imgUrl': serializer.toJson<String>(imgUrl),
      'paymentType': serializer.toJson<String>(paymentType),
      'agentId': serializer.toJson<String>(agentId),
      'status': serializer.toJson<String>(status),
    };
  }

  PaymentMethod copyWith({
    int? id,
    int? version,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    String? paymentName,
    String? imgUrl,
    String? paymentType,
    String? agentId,
    String? status,
  }) => PaymentMethod(
    id: id ?? this.id,
    version: version ?? this.version,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdBy: createdBy ?? this.createdBy,
    updatedBy: updatedBy ?? this.updatedBy,
    paymentName: paymentName ?? this.paymentName,
    imgUrl: imgUrl ?? this.imgUrl,
    paymentType: paymentType ?? this.paymentType,
    agentId: agentId ?? this.agentId,
    status: status ?? this.status,
  );
  PaymentMethod copyWithCompanion(PaymentMethodsCompanion data) {
    return PaymentMethod(
      id: data.id.present ? data.id.value : this.id,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      paymentName: data.paymentName.present
          ? data.paymentName.value
          : this.paymentName,
      imgUrl: data.imgUrl.present ? data.imgUrl.value : this.imgUrl,
      paymentType: data.paymentType.present
          ? data.paymentType.value
          : this.paymentType,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethod(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('paymentName: $paymentName, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('paymentType: $paymentType, ')
          ..write('agentId: $agentId, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    version,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    paymentName,
    imgUrl,
    paymentType,
    agentId,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentMethod &&
          other.id == this.id &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.paymentName == this.paymentName &&
          other.imgUrl == this.imgUrl &&
          other.paymentType == this.paymentType &&
          other.agentId == this.agentId &&
          other.status == this.status);
}

class PaymentMethodsCompanion extends UpdateCompanion<PaymentMethod> {
  final Value<int> id;
  final Value<int> version;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> createdBy;
  final Value<String> updatedBy;
  final Value<String> paymentName;
  final Value<String> imgUrl;
  final Value<String> paymentType;
  final Value<String> agentId;
  final Value<String> status;
  const PaymentMethodsCompanion({
    this.id = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.paymentName = const Value.absent(),
    this.imgUrl = const Value.absent(),
    this.paymentType = const Value.absent(),
    this.agentId = const Value.absent(),
    this.status = const Value.absent(),
  });
  PaymentMethodsCompanion.insert({
    this.id = const Value.absent(),
    required int version,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String createdBy,
    required String updatedBy,
    required String paymentName,
    required String imgUrl,
    required String paymentType,
    required String agentId,
    required String status,
  }) : version = Value(version),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdBy = Value(createdBy),
       updatedBy = Value(updatedBy),
       paymentName = Value(paymentName),
       imgUrl = Value(imgUrl),
       paymentType = Value(paymentType),
       agentId = Value(agentId),
       status = Value(status);
  static Insertable<PaymentMethod> custom({
    Expression<int>? id,
    Expression<int>? version,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? paymentName,
    Expression<String>? imgUrl,
    Expression<String>? paymentType,
    Expression<String>? agentId,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (paymentName != null) 'payment_name': paymentName,
      if (imgUrl != null) 'img_url': imgUrl,
      if (paymentType != null) 'payment_type': paymentType,
      if (agentId != null) 'agent_id': agentId,
      if (status != null) 'status': status,
    });
  }

  PaymentMethodsCompanion copyWith({
    Value<int>? id,
    Value<int>? version,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? createdBy,
    Value<String>? updatedBy,
    Value<String>? paymentName,
    Value<String>? imgUrl,
    Value<String>? paymentType,
    Value<String>? agentId,
    Value<String>? status,
  }) {
    return PaymentMethodsCompanion(
      id: id ?? this.id,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      paymentName: paymentName ?? this.paymentName,
      imgUrl: imgUrl ?? this.imgUrl,
      paymentType: paymentType ?? this.paymentType,
      agentId: agentId ?? this.agentId,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (paymentName.present) {
      map['payment_name'] = Variable<String>(paymentName.value);
    }
    if (imgUrl.present) {
      map['img_url'] = Variable<String>(imgUrl.value);
    }
    if (paymentType.present) {
      map['payment_type'] = Variable<String>(paymentType.value);
    }
    if (agentId.present) {
      map['agent_id'] = Variable<String>(agentId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodsCompanion(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('paymentName: $paymentName, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('paymentType: $paymentType, ')
          ..write('agentId: $agentId, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $PaymentAccountsTable extends PaymentAccounts
    with TableInfo<$PaymentAccountsTable, PaymentAccount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentAccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentNameMeta = const VerificationMeta(
    'paymentName',
  );
  @override
  late final GeneratedColumn<String> paymentName = GeneratedColumn<String>(
    'payment_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imgUrlMeta = const VerificationMeta('imgUrl');
  @override
  late final GeneratedColumn<String> imgUrl = GeneratedColumn<String>(
    'img_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentNumberMeta = const VerificationMeta(
    'paymentNumber',
  );
  @override
  late final GeneratedColumn<String> paymentNumber = GeneratedColumn<String>(
    'payment_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentAdminNameMeta = const VerificationMeta(
    'paymentAdminName',
  );
  @override
  late final GeneratedColumn<String> paymentAdminName = GeneratedColumn<String>(
    'payment_admin_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentTypeMeta = const VerificationMeta(
    'paymentType',
  );
  @override
  late final GeneratedColumn<String> paymentType = GeneratedColumn<String>(
    'payment_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    paymentName,
    imgUrl,
    paymentNumber,
    paymentAdminName,
    paymentType,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentAccount> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payment_name')) {
      context.handle(
        _paymentNameMeta,
        paymentName.isAcceptableOrUnknown(
          data['payment_name']!,
          _paymentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentNameMeta);
    }
    if (data.containsKey('img_url')) {
      context.handle(
        _imgUrlMeta,
        imgUrl.isAcceptableOrUnknown(data['img_url']!, _imgUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_imgUrlMeta);
    }
    if (data.containsKey('payment_number')) {
      context.handle(
        _paymentNumberMeta,
        paymentNumber.isAcceptableOrUnknown(
          data['payment_number']!,
          _paymentNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentNumberMeta);
    }
    if (data.containsKey('payment_admin_name')) {
      context.handle(
        _paymentAdminNameMeta,
        paymentAdminName.isAcceptableOrUnknown(
          data['payment_admin_name']!,
          _paymentAdminNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentAdminNameMeta);
    }
    if (data.containsKey('payment_type')) {
      context.handle(
        _paymentTypeMeta,
        paymentType.isAcceptableOrUnknown(
          data['payment_type']!,
          _paymentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentTypeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentAccount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentAccount(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      paymentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_name'],
      )!,
      imgUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}img_url'],
      )!,
      paymentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_number'],
      )!,
      paymentAdminName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_admin_name'],
      )!,
      paymentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_type'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $PaymentAccountsTable createAlias(String alias) {
    return $PaymentAccountsTable(attachedDatabase, alias);
  }
}

class PaymentAccount extends DataClass implements Insertable<PaymentAccount> {
  final int id;
  final String paymentName;
  final String imgUrl;
  final String paymentNumber;
  final String paymentAdminName;
  final String paymentType;
  final String status;
  const PaymentAccount({
    required this.id,
    required this.paymentName,
    required this.imgUrl,
    required this.paymentNumber,
    required this.paymentAdminName,
    required this.paymentType,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payment_name'] = Variable<String>(paymentName);
    map['img_url'] = Variable<String>(imgUrl);
    map['payment_number'] = Variable<String>(paymentNumber);
    map['payment_admin_name'] = Variable<String>(paymentAdminName);
    map['payment_type'] = Variable<String>(paymentType);
    map['status'] = Variable<String>(status);
    return map;
  }

  PaymentAccountsCompanion toCompanion(bool nullToAbsent) {
    return PaymentAccountsCompanion(
      id: Value(id),
      paymentName: Value(paymentName),
      imgUrl: Value(imgUrl),
      paymentNumber: Value(paymentNumber),
      paymentAdminName: Value(paymentAdminName),
      paymentType: Value(paymentType),
      status: Value(status),
    );
  }

  factory PaymentAccount.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentAccount(
      id: serializer.fromJson<int>(json['id']),
      paymentName: serializer.fromJson<String>(json['paymentName']),
      imgUrl: serializer.fromJson<String>(json['imgUrl']),
      paymentNumber: serializer.fromJson<String>(json['paymentNumber']),
      paymentAdminName: serializer.fromJson<String>(json['paymentAdminName']),
      paymentType: serializer.fromJson<String>(json['paymentType']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'paymentName': serializer.toJson<String>(paymentName),
      'imgUrl': serializer.toJson<String>(imgUrl),
      'paymentNumber': serializer.toJson<String>(paymentNumber),
      'paymentAdminName': serializer.toJson<String>(paymentAdminName),
      'paymentType': serializer.toJson<String>(paymentType),
      'status': serializer.toJson<String>(status),
    };
  }

  PaymentAccount copyWith({
    int? id,
    String? paymentName,
    String? imgUrl,
    String? paymentNumber,
    String? paymentAdminName,
    String? paymentType,
    String? status,
  }) => PaymentAccount(
    id: id ?? this.id,
    paymentName: paymentName ?? this.paymentName,
    imgUrl: imgUrl ?? this.imgUrl,
    paymentNumber: paymentNumber ?? this.paymentNumber,
    paymentAdminName: paymentAdminName ?? this.paymentAdminName,
    paymentType: paymentType ?? this.paymentType,
    status: status ?? this.status,
  );
  PaymentAccount copyWithCompanion(PaymentAccountsCompanion data) {
    return PaymentAccount(
      id: data.id.present ? data.id.value : this.id,
      paymentName: data.paymentName.present
          ? data.paymentName.value
          : this.paymentName,
      imgUrl: data.imgUrl.present ? data.imgUrl.value : this.imgUrl,
      paymentNumber: data.paymentNumber.present
          ? data.paymentNumber.value
          : this.paymentNumber,
      paymentAdminName: data.paymentAdminName.present
          ? data.paymentAdminName.value
          : this.paymentAdminName,
      paymentType: data.paymentType.present
          ? data.paymentType.value
          : this.paymentType,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentAccount(')
          ..write('id: $id, ')
          ..write('paymentName: $paymentName, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('paymentNumber: $paymentNumber, ')
          ..write('paymentAdminName: $paymentAdminName, ')
          ..write('paymentType: $paymentType, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    paymentName,
    imgUrl,
    paymentNumber,
    paymentAdminName,
    paymentType,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentAccount &&
          other.id == this.id &&
          other.paymentName == this.paymentName &&
          other.imgUrl == this.imgUrl &&
          other.paymentNumber == this.paymentNumber &&
          other.paymentAdminName == this.paymentAdminName &&
          other.paymentType == this.paymentType &&
          other.status == this.status);
}

class PaymentAccountsCompanion extends UpdateCompanion<PaymentAccount> {
  final Value<int> id;
  final Value<String> paymentName;
  final Value<String> imgUrl;
  final Value<String> paymentNumber;
  final Value<String> paymentAdminName;
  final Value<String> paymentType;
  final Value<String> status;
  const PaymentAccountsCompanion({
    this.id = const Value.absent(),
    this.paymentName = const Value.absent(),
    this.imgUrl = const Value.absent(),
    this.paymentNumber = const Value.absent(),
    this.paymentAdminName = const Value.absent(),
    this.paymentType = const Value.absent(),
    this.status = const Value.absent(),
  });
  PaymentAccountsCompanion.insert({
    this.id = const Value.absent(),
    required String paymentName,
    required String imgUrl,
    required String paymentNumber,
    required String paymentAdminName,
    required String paymentType,
    required String status,
  }) : paymentName = Value(paymentName),
       imgUrl = Value(imgUrl),
       paymentNumber = Value(paymentNumber),
       paymentAdminName = Value(paymentAdminName),
       paymentType = Value(paymentType),
       status = Value(status);
  static Insertable<PaymentAccount> custom({
    Expression<int>? id,
    Expression<String>? paymentName,
    Expression<String>? imgUrl,
    Expression<String>? paymentNumber,
    Expression<String>? paymentAdminName,
    Expression<String>? paymentType,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (paymentName != null) 'payment_name': paymentName,
      if (imgUrl != null) 'img_url': imgUrl,
      if (paymentNumber != null) 'payment_number': paymentNumber,
      if (paymentAdminName != null) 'payment_admin_name': paymentAdminName,
      if (paymentType != null) 'payment_type': paymentType,
      if (status != null) 'status': status,
    });
  }

  PaymentAccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? paymentName,
    Value<String>? imgUrl,
    Value<String>? paymentNumber,
    Value<String>? paymentAdminName,
    Value<String>? paymentType,
    Value<String>? status,
  }) {
    return PaymentAccountsCompanion(
      id: id ?? this.id,
      paymentName: paymentName ?? this.paymentName,
      imgUrl: imgUrl ?? this.imgUrl,
      paymentNumber: paymentNumber ?? this.paymentNumber,
      paymentAdminName: paymentAdminName ?? this.paymentAdminName,
      paymentType: paymentType ?? this.paymentType,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (paymentName.present) {
      map['payment_name'] = Variable<String>(paymentName.value);
    }
    if (imgUrl.present) {
      map['img_url'] = Variable<String>(imgUrl.value);
    }
    if (paymentNumber.present) {
      map['payment_number'] = Variable<String>(paymentNumber.value);
    }
    if (paymentAdminName.present) {
      map['payment_admin_name'] = Variable<String>(paymentAdminName.value);
    }
    if (paymentType.present) {
      map['payment_type'] = Variable<String>(paymentType.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentAccountsCompanion(')
          ..write('id: $id, ')
          ..write('paymentName: $paymentName, ')
          ..write('imgUrl: $imgUrl, ')
          ..write('paymentNumber: $paymentNumber, ')
          ..write('paymentAdminName: $paymentAdminName, ')
          ..write('paymentType: $paymentType, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    true,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentNameMeta = const VerificationMeta(
    'paymentName',
  );
  @override
  late final GeneratedColumn<String> paymentName = GeneratedColumn<String>(
    'payment_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionTypeMeta = const VerificationMeta(
    'transactionType',
  );
  @override
  late final GeneratedColumn<String> transactionType = GeneratedColumn<String>(
    'transaction_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentNumberMeta = const VerificationMeta(
    'paymentNumber',
  );
  @override
  late final GeneratedColumn<String> paymentNumber = GeneratedColumn<String>(
    'payment_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentAdminNameMeta = const VerificationMeta(
    'paymentAdminName',
  );
  @override
  late final GeneratedColumn<String> paymentAdminName = GeneratedColumn<String>(
    'payment_admin_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transactionCodeMeta = const VerificationMeta(
    'transactionCode',
  );
  @override
  late final GeneratedColumn<String> transactionCode = GeneratedColumn<String>(
    'transaction_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accountNameMeta = const VerificationMeta(
    'accountName',
  );
  @override
  late final GeneratedColumn<String> accountName = GeneratedColumn<String>(
    'account_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _depositDateTimeMeta = const VerificationMeta(
    'depositDateTime',
  );
  @override
  late final GeneratedColumn<DateTime> depositDateTime =
      GeneratedColumn<DateTime>(
        'deposit_date_time',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    username,
    phoneNumber,
    amount,
    paymentName,
    status,
    transactionType,
    paymentNumber,
    paymentAdminName,
    transactionCode,
    accountName,
    accountNumber,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    depositDateTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('payment_name')) {
      context.handle(
        _paymentNameMeta,
        paymentName.isAcceptableOrUnknown(
          data['payment_name']!,
          _paymentNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('transaction_type')) {
      context.handle(
        _transactionTypeMeta,
        transactionType.isAcceptableOrUnknown(
          data['transaction_type']!,
          _transactionTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionTypeMeta);
    }
    if (data.containsKey('payment_number')) {
      context.handle(
        _paymentNumberMeta,
        paymentNumber.isAcceptableOrUnknown(
          data['payment_number']!,
          _paymentNumberMeta,
        ),
      );
    }
    if (data.containsKey('payment_admin_name')) {
      context.handle(
        _paymentAdminNameMeta,
        paymentAdminName.isAcceptableOrUnknown(
          data['payment_admin_name']!,
          _paymentAdminNameMeta,
        ),
      );
    }
    if (data.containsKey('transaction_code')) {
      context.handle(
        _transactionCodeMeta,
        transactionCode.isAcceptableOrUnknown(
          data['transaction_code']!,
          _transactionCodeMeta,
        ),
      );
    }
    if (data.containsKey('account_name')) {
      context.handle(
        _accountNameMeta,
        accountName.isAcceptableOrUnknown(
          data['account_name']!,
          _accountNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNameMeta);
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedByMeta);
    }
    if (data.containsKey('deposit_date_time')) {
      context.handle(
        _depositDateTimeMeta,
        depositDateTime.isAcceptableOrUnknown(
          data['deposit_date_time']!,
          _depositDateTimeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      paymentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_name'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      transactionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_type'],
      )!,
      paymentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_number'],
      ),
      paymentAdminName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_admin_name'],
      ),
      transactionCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaction_code'],
      ),
      accountName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_name'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      )!,
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      )!,
      depositDateTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deposit_date_time'],
      ),
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int? id;
  final String userId;
  final String username;
  final String phoneNumber;
  final double amount;
  final String paymentName;
  final String status;
  final String transactionType;
  final String? paymentNumber;
  final String? paymentAdminName;
  final String? transactionCode;
  final String accountName;
  final String accountNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String createdBy;
  final String updatedBy;
  final DateTime? depositDateTime;
  const Transaction({
    this.id,
    required this.userId,
    required this.username,
    required this.phoneNumber,
    required this.amount,
    required this.paymentName,
    required this.status,
    required this.transactionType,
    this.paymentNumber,
    this.paymentAdminName,
    this.transactionCode,
    required this.accountName,
    required this.accountNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.createdBy,
    required this.updatedBy,
    this.depositDateTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    map['user_id'] = Variable<String>(userId);
    map['username'] = Variable<String>(username);
    map['phone_number'] = Variable<String>(phoneNumber);
    map['amount'] = Variable<double>(amount);
    map['payment_name'] = Variable<String>(paymentName);
    map['status'] = Variable<String>(status);
    map['transaction_type'] = Variable<String>(transactionType);
    if (!nullToAbsent || paymentNumber != null) {
      map['payment_number'] = Variable<String>(paymentNumber);
    }
    if (!nullToAbsent || paymentAdminName != null) {
      map['payment_admin_name'] = Variable<String>(paymentAdminName);
    }
    if (!nullToAbsent || transactionCode != null) {
      map['transaction_code'] = Variable<String>(transactionCode);
    }
    map['account_name'] = Variable<String>(accountName);
    map['account_number'] = Variable<String>(accountNumber);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['created_by'] = Variable<String>(createdBy);
    map['updated_by'] = Variable<String>(updatedBy);
    if (!nullToAbsent || depositDateTime != null) {
      map['deposit_date_time'] = Variable<DateTime>(depositDateTime);
    }
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      userId: Value(userId),
      username: Value(username),
      phoneNumber: Value(phoneNumber),
      amount: Value(amount),
      paymentName: Value(paymentName),
      status: Value(status),
      transactionType: Value(transactionType),
      paymentNumber: paymentNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentNumber),
      paymentAdminName: paymentAdminName == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentAdminName),
      transactionCode: transactionCode == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionCode),
      accountName: Value(accountName),
      accountNumber: Value(accountNumber),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      createdBy: Value(createdBy),
      updatedBy: Value(updatedBy),
      depositDateTime: depositDateTime == null && nullToAbsent
          ? const Value.absent()
          : Value(depositDateTime),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int?>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      username: serializer.fromJson<String>(json['username']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      amount: serializer.fromJson<double>(json['amount']),
      paymentName: serializer.fromJson<String>(json['paymentName']),
      status: serializer.fromJson<String>(json['status']),
      transactionType: serializer.fromJson<String>(json['transactionType']),
      paymentNumber: serializer.fromJson<String?>(json['paymentNumber']),
      paymentAdminName: serializer.fromJson<String?>(json['paymentAdminName']),
      transactionCode: serializer.fromJson<String?>(json['transactionCode']),
      accountName: serializer.fromJson<String>(json['accountName']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      createdBy: serializer.fromJson<String>(json['createdBy']),
      updatedBy: serializer.fromJson<String>(json['updatedBy']),
      depositDateTime: serializer.fromJson<DateTime?>(json['depositDateTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int?>(id),
      'userId': serializer.toJson<String>(userId),
      'username': serializer.toJson<String>(username),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'amount': serializer.toJson<double>(amount),
      'paymentName': serializer.toJson<String>(paymentName),
      'status': serializer.toJson<String>(status),
      'transactionType': serializer.toJson<String>(transactionType),
      'paymentNumber': serializer.toJson<String?>(paymentNumber),
      'paymentAdminName': serializer.toJson<String?>(paymentAdminName),
      'transactionCode': serializer.toJson<String?>(transactionCode),
      'accountName': serializer.toJson<String>(accountName),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'createdBy': serializer.toJson<String>(createdBy),
      'updatedBy': serializer.toJson<String>(updatedBy),
      'depositDateTime': serializer.toJson<DateTime?>(depositDateTime),
    };
  }

  Transaction copyWith({
    Value<int?> id = const Value.absent(),
    String? userId,
    String? username,
    String? phoneNumber,
    double? amount,
    String? paymentName,
    String? status,
    String? transactionType,
    Value<String?> paymentNumber = const Value.absent(),
    Value<String?> paymentAdminName = const Value.absent(),
    Value<String?> transactionCode = const Value.absent(),
    String? accountName,
    String? accountNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
    Value<DateTime?> depositDateTime = const Value.absent(),
  }) => Transaction(
    id: id.present ? id.value : this.id,
    userId: userId ?? this.userId,
    username: username ?? this.username,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    amount: amount ?? this.amount,
    paymentName: paymentName ?? this.paymentName,
    status: status ?? this.status,
    transactionType: transactionType ?? this.transactionType,
    paymentNumber: paymentNumber.present
        ? paymentNumber.value
        : this.paymentNumber,
    paymentAdminName: paymentAdminName.present
        ? paymentAdminName.value
        : this.paymentAdminName,
    transactionCode: transactionCode.present
        ? transactionCode.value
        : this.transactionCode,
    accountName: accountName ?? this.accountName,
    accountNumber: accountNumber ?? this.accountNumber,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    createdBy: createdBy ?? this.createdBy,
    updatedBy: updatedBy ?? this.updatedBy,
    depositDateTime: depositDateTime.present
        ? depositDateTime.value
        : this.depositDateTime,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      username: data.username.present ? data.username.value : this.username,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      amount: data.amount.present ? data.amount.value : this.amount,
      paymentName: data.paymentName.present
          ? data.paymentName.value
          : this.paymentName,
      status: data.status.present ? data.status.value : this.status,
      transactionType: data.transactionType.present
          ? data.transactionType.value
          : this.transactionType,
      paymentNumber: data.paymentNumber.present
          ? data.paymentNumber.value
          : this.paymentNumber,
      paymentAdminName: data.paymentAdminName.present
          ? data.paymentAdminName.value
          : this.paymentAdminName,
      transactionCode: data.transactionCode.present
          ? data.transactionCode.value
          : this.transactionCode,
      accountName: data.accountName.present
          ? data.accountName.value
          : this.accountName,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      depositDateTime: data.depositDateTime.present
          ? data.depositDateTime.value
          : this.depositDateTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('amount: $amount, ')
          ..write('paymentName: $paymentName, ')
          ..write('status: $status, ')
          ..write('transactionType: $transactionType, ')
          ..write('paymentNumber: $paymentNumber, ')
          ..write('paymentAdminName: $paymentAdminName, ')
          ..write('transactionCode: $transactionCode, ')
          ..write('accountName: $accountName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('depositDateTime: $depositDateTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    username,
    phoneNumber,
    amount,
    paymentName,
    status,
    transactionType,
    paymentNumber,
    paymentAdminName,
    transactionCode,
    accountName,
    accountNumber,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    depositDateTime,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.username == this.username &&
          other.phoneNumber == this.phoneNumber &&
          other.amount == this.amount &&
          other.paymentName == this.paymentName &&
          other.status == this.status &&
          other.transactionType == this.transactionType &&
          other.paymentNumber == this.paymentNumber &&
          other.paymentAdminName == this.paymentAdminName &&
          other.transactionCode == this.transactionCode &&
          other.accountName == this.accountName &&
          other.accountNumber == this.accountNumber &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.depositDateTime == this.depositDateTime);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int?> id;
  final Value<String> userId;
  final Value<String> username;
  final Value<String> phoneNumber;
  final Value<double> amount;
  final Value<String> paymentName;
  final Value<String> status;
  final Value<String> transactionType;
  final Value<String?> paymentNumber;
  final Value<String?> paymentAdminName;
  final Value<String?> transactionCode;
  final Value<String> accountName;
  final Value<String> accountNumber;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> createdBy;
  final Value<String> updatedBy;
  final Value<DateTime?> depositDateTime;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.amount = const Value.absent(),
    this.paymentName = const Value.absent(),
    this.status = const Value.absent(),
    this.transactionType = const Value.absent(),
    this.paymentNumber = const Value.absent(),
    this.paymentAdminName = const Value.absent(),
    this.transactionCode = const Value.absent(),
    this.accountName = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.depositDateTime = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required String userId,
    required String username,
    required String phoneNumber,
    required double amount,
    required String paymentName,
    required String status,
    required String transactionType,
    this.paymentNumber = const Value.absent(),
    this.paymentAdminName = const Value.absent(),
    this.transactionCode = const Value.absent(),
    required String accountName,
    required String accountNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String createdBy,
    required String updatedBy,
    this.depositDateTime = const Value.absent(),
  }) : userId = Value(userId),
       username = Value(username),
       phoneNumber = Value(phoneNumber),
       amount = Value(amount),
       paymentName = Value(paymentName),
       status = Value(status),
       transactionType = Value(transactionType),
       accountName = Value(accountName),
       accountNumber = Value(accountNumber),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       createdBy = Value(createdBy),
       updatedBy = Value(updatedBy);
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<String>? userId,
    Expression<String>? username,
    Expression<String>? phoneNumber,
    Expression<double>? amount,
    Expression<String>? paymentName,
    Expression<String>? status,
    Expression<String>? transactionType,
    Expression<String>? paymentNumber,
    Expression<String>? paymentAdminName,
    Expression<String>? transactionCode,
    Expression<String>? accountName,
    Expression<String>? accountNumber,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<DateTime>? depositDateTime,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (username != null) 'username': username,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (amount != null) 'amount': amount,
      if (paymentName != null) 'payment_name': paymentName,
      if (status != null) 'status': status,
      if (transactionType != null) 'transaction_type': transactionType,
      if (paymentNumber != null) 'payment_number': paymentNumber,
      if (paymentAdminName != null) 'payment_admin_name': paymentAdminName,
      if (transactionCode != null) 'transaction_code': transactionCode,
      if (accountName != null) 'account_name': accountName,
      if (accountNumber != null) 'account_number': accountNumber,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (depositDateTime != null) 'deposit_date_time': depositDateTime,
    });
  }

  TransactionsCompanion copyWith({
    Value<int?>? id,
    Value<String>? userId,
    Value<String>? username,
    Value<String>? phoneNumber,
    Value<double>? amount,
    Value<String>? paymentName,
    Value<String>? status,
    Value<String>? transactionType,
    Value<String?>? paymentNumber,
    Value<String?>? paymentAdminName,
    Value<String?>? transactionCode,
    Value<String>? accountName,
    Value<String>? accountNumber,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? createdBy,
    Value<String>? updatedBy,
    Value<DateTime?>? depositDateTime,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      amount: amount ?? this.amount,
      paymentName: paymentName ?? this.paymentName,
      status: status ?? this.status,
      transactionType: transactionType ?? this.transactionType,
      paymentNumber: paymentNumber ?? this.paymentNumber,
      paymentAdminName: paymentAdminName ?? this.paymentAdminName,
      transactionCode: transactionCode ?? this.transactionCode,
      accountName: accountName ?? this.accountName,
      accountNumber: accountNumber ?? this.accountNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      depositDateTime: depositDateTime ?? this.depositDateTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (paymentName.present) {
      map['payment_name'] = Variable<String>(paymentName.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (transactionType.present) {
      map['transaction_type'] = Variable<String>(transactionType.value);
    }
    if (paymentNumber.present) {
      map['payment_number'] = Variable<String>(paymentNumber.value);
    }
    if (paymentAdminName.present) {
      map['payment_admin_name'] = Variable<String>(paymentAdminName.value);
    }
    if (transactionCode.present) {
      map['transaction_code'] = Variable<String>(transactionCode.value);
    }
    if (accountName.present) {
      map['account_name'] = Variable<String>(accountName.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (depositDateTime.present) {
      map['deposit_date_time'] = Variable<DateTime>(depositDateTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('amount: $amount, ')
          ..write('paymentName: $paymentName, ')
          ..write('status: $status, ')
          ..write('transactionType: $transactionType, ')
          ..write('paymentNumber: $paymentNumber, ')
          ..write('paymentAdminName: $paymentAdminName, ')
          ..write('transactionCode: $transactionCode, ')
          ..write('accountName: $accountName, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('depositDateTime: $depositDateTime')
          ..write(')'))
        .toString();
  }
}

class $TwodCalendarBetsTable extends TwodCalendarBets
    with TableInfo<$TwodCalendarBetsTable, TwodCalendarBet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TwodCalendarBetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [betDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'twod_calendar_bets';
  @override
  VerificationContext validateIntegrity(
    Insertable<TwodCalendarBet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    } else if (isInserting) {
      context.missing(_betDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {betDate};
  @override
  TwodCalendarBet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TwodCalendarBet(
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      )!,
    );
  }

  @override
  $TwodCalendarBetsTable createAlias(String alias) {
    return $TwodCalendarBetsTable(attachedDatabase, alias);
  }
}

class TwodCalendarBet extends DataClass implements Insertable<TwodCalendarBet> {
  final String betDate;
  const TwodCalendarBet({required this.betDate});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['bet_date'] = Variable<String>(betDate);
    return map;
  }

  TwodCalendarBetsCompanion toCompanion(bool nullToAbsent) {
    return TwodCalendarBetsCompanion(betDate: Value(betDate));
  }

  factory TwodCalendarBet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TwodCalendarBet(
      betDate: serializer.fromJson<String>(json['betDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'betDate': serializer.toJson<String>(betDate)};
  }

  TwodCalendarBet copyWith({String? betDate}) =>
      TwodCalendarBet(betDate: betDate ?? this.betDate);
  TwodCalendarBet copyWithCompanion(TwodCalendarBetsCompanion data) {
    return TwodCalendarBet(
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TwodCalendarBet(')
          ..write('betDate: $betDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => betDate.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TwodCalendarBet && other.betDate == this.betDate);
}

class TwodCalendarBetsCompanion extends UpdateCompanion<TwodCalendarBet> {
  final Value<String> betDate;
  final Value<int> rowid;
  const TwodCalendarBetsCompanion({
    this.betDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TwodCalendarBetsCompanion.insert({
    required String betDate,
    this.rowid = const Value.absent(),
  }) : betDate = Value(betDate);
  static Insertable<TwodCalendarBet> custom({
    Expression<String>? betDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (betDate != null) 'bet_date': betDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TwodCalendarBetsCompanion copyWith({
    Value<String>? betDate,
    Value<int>? rowid,
  }) {
    return TwodCalendarBetsCompanion(
      betDate: betDate ?? this.betDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TwodCalendarBetsCompanion(')
          ..write('betDate: $betDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TwodLuckyNumbersTable extends TwodLuckyNumbers
    with TableInfo<$TwodLuckyNumbersTable, TwodLuckyNumber> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TwodLuckyNumbersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES twod_calendar_bets (bet_date) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _betTimeMeta = const VerificationMeta(
    'betTime',
  );
  @override
  late final GeneratedColumn<String> betTime = GeneratedColumn<String>(
    'bet_time',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _luckyNumberMeta = const VerificationMeta(
    'luckyNumber',
  );
  @override
  late final GeneratedColumn<String> luckyNumber = GeneratedColumn<String>(
    'lucky_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modernNumberMeta = const VerificationMeta(
    'modernNumber',
  );
  @override
  late final GeneratedColumn<String> modernNumber = GeneratedColumn<String>(
    'modern_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _internetNumberMeta = const VerificationMeta(
    'internetNumber',
  );
  @override
  late final GeneratedColumn<String> internetNumber = GeneratedColumn<String>(
    'internet_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setColumnMeta = const VerificationMeta(
    'setColumn',
  );
  @override
  late final GeneratedColumn<String> setColumn = GeneratedColumn<String>(
    'set',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    betDate,
    betTime,
    luckyNumber,
    modernNumber,
    internetNumber,
    setColumn,
    value,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'twod_lucky_numbers';
  @override
  VerificationContext validateIntegrity(
    Insertable<TwodLuckyNumber> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    } else if (isInserting) {
      context.missing(_betDateMeta);
    }
    if (data.containsKey('bet_time')) {
      context.handle(
        _betTimeMeta,
        betTime.isAcceptableOrUnknown(data['bet_time']!, _betTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_betTimeMeta);
    }
    if (data.containsKey('lucky_number')) {
      context.handle(
        _luckyNumberMeta,
        luckyNumber.isAcceptableOrUnknown(
          data['lucky_number']!,
          _luckyNumberMeta,
        ),
      );
    }
    if (data.containsKey('modern_number')) {
      context.handle(
        _modernNumberMeta,
        modernNumber.isAcceptableOrUnknown(
          data['modern_number']!,
          _modernNumberMeta,
        ),
      );
    }
    if (data.containsKey('internet_number')) {
      context.handle(
        _internetNumberMeta,
        internetNumber.isAcceptableOrUnknown(
          data['internet_number']!,
          _internetNumberMeta,
        ),
      );
    }
    if (data.containsKey('set')) {
      context.handle(
        _setColumnMeta,
        setColumn.isAcceptableOrUnknown(data['set']!, _setColumnMeta),
      );
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TwodLuckyNumber map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TwodLuckyNumber(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      )!,
      betTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_time'],
      )!,
      luckyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lucky_number'],
      ),
      modernNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modern_number'],
      ),
      internetNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}internet_number'],
      ),
      setColumn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}set'],
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      ),
    );
  }

  @override
  $TwodLuckyNumbersTable createAlias(String alias) {
    return $TwodLuckyNumbersTable(attachedDatabase, alias);
  }
}

class TwodLuckyNumber extends DataClass implements Insertable<TwodLuckyNumber> {
  final int id;
  final String betDate;
  final String betTime;
  final String? luckyNumber;
  final String? modernNumber;
  final String? internetNumber;
  final String? setColumn;
  final String? value;
  const TwodLuckyNumber({
    required this.id,
    required this.betDate,
    required this.betTime,
    this.luckyNumber,
    this.modernNumber,
    this.internetNumber,
    this.setColumn,
    this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bet_date'] = Variable<String>(betDate);
    map['bet_time'] = Variable<String>(betTime);
    if (!nullToAbsent || luckyNumber != null) {
      map['lucky_number'] = Variable<String>(luckyNumber);
    }
    if (!nullToAbsent || modernNumber != null) {
      map['modern_number'] = Variable<String>(modernNumber);
    }
    if (!nullToAbsent || internetNumber != null) {
      map['internet_number'] = Variable<String>(internetNumber);
    }
    if (!nullToAbsent || setColumn != null) {
      map['set'] = Variable<String>(setColumn);
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<String>(value);
    }
    return map;
  }

  TwodLuckyNumbersCompanion toCompanion(bool nullToAbsent) {
    return TwodLuckyNumbersCompanion(
      id: Value(id),
      betDate: Value(betDate),
      betTime: Value(betTime),
      luckyNumber: luckyNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(luckyNumber),
      modernNumber: modernNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(modernNumber),
      internetNumber: internetNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(internetNumber),
      setColumn: setColumn == null && nullToAbsent
          ? const Value.absent()
          : Value(setColumn),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
    );
  }

  factory TwodLuckyNumber.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TwodLuckyNumber(
      id: serializer.fromJson<int>(json['id']),
      betDate: serializer.fromJson<String>(json['betDate']),
      betTime: serializer.fromJson<String>(json['betTime']),
      luckyNumber: serializer.fromJson<String?>(json['luckyNumber']),
      modernNumber: serializer.fromJson<String?>(json['modernNumber']),
      internetNumber: serializer.fromJson<String?>(json['internetNumber']),
      setColumn: serializer.fromJson<String?>(json['setColumn']),
      value: serializer.fromJson<String?>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'betDate': serializer.toJson<String>(betDate),
      'betTime': serializer.toJson<String>(betTime),
      'luckyNumber': serializer.toJson<String?>(luckyNumber),
      'modernNumber': serializer.toJson<String?>(modernNumber),
      'internetNumber': serializer.toJson<String?>(internetNumber),
      'setColumn': serializer.toJson<String?>(setColumn),
      'value': serializer.toJson<String?>(value),
    };
  }

  TwodLuckyNumber copyWith({
    int? id,
    String? betDate,
    String? betTime,
    Value<String?> luckyNumber = const Value.absent(),
    Value<String?> modernNumber = const Value.absent(),
    Value<String?> internetNumber = const Value.absent(),
    Value<String?> setColumn = const Value.absent(),
    Value<String?> value = const Value.absent(),
  }) => TwodLuckyNumber(
    id: id ?? this.id,
    betDate: betDate ?? this.betDate,
    betTime: betTime ?? this.betTime,
    luckyNumber: luckyNumber.present ? luckyNumber.value : this.luckyNumber,
    modernNumber: modernNumber.present ? modernNumber.value : this.modernNumber,
    internetNumber: internetNumber.present
        ? internetNumber.value
        : this.internetNumber,
    setColumn: setColumn.present ? setColumn.value : this.setColumn,
    value: value.present ? value.value : this.value,
  );
  TwodLuckyNumber copyWithCompanion(TwodLuckyNumbersCompanion data) {
    return TwodLuckyNumber(
      id: data.id.present ? data.id.value : this.id,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      betTime: data.betTime.present ? data.betTime.value : this.betTime,
      luckyNumber: data.luckyNumber.present
          ? data.luckyNumber.value
          : this.luckyNumber,
      modernNumber: data.modernNumber.present
          ? data.modernNumber.value
          : this.modernNumber,
      internetNumber: data.internetNumber.present
          ? data.internetNumber.value
          : this.internetNumber,
      setColumn: data.setColumn.present ? data.setColumn.value : this.setColumn,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TwodLuckyNumber(')
          ..write('id: $id, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('luckyNumber: $luckyNumber, ')
          ..write('modernNumber: $modernNumber, ')
          ..write('internetNumber: $internetNumber, ')
          ..write('setColumn: $setColumn, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    betDate,
    betTime,
    luckyNumber,
    modernNumber,
    internetNumber,
    setColumn,
    value,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TwodLuckyNumber &&
          other.id == this.id &&
          other.betDate == this.betDate &&
          other.betTime == this.betTime &&
          other.luckyNumber == this.luckyNumber &&
          other.modernNumber == this.modernNumber &&
          other.internetNumber == this.internetNumber &&
          other.setColumn == this.setColumn &&
          other.value == this.value);
}

class TwodLuckyNumbersCompanion extends UpdateCompanion<TwodLuckyNumber> {
  final Value<int> id;
  final Value<String> betDate;
  final Value<String> betTime;
  final Value<String?> luckyNumber;
  final Value<String?> modernNumber;
  final Value<String?> internetNumber;
  final Value<String?> setColumn;
  final Value<String?> value;
  const TwodLuckyNumbersCompanion({
    this.id = const Value.absent(),
    this.betDate = const Value.absent(),
    this.betTime = const Value.absent(),
    this.luckyNumber = const Value.absent(),
    this.modernNumber = const Value.absent(),
    this.internetNumber = const Value.absent(),
    this.setColumn = const Value.absent(),
    this.value = const Value.absent(),
  });
  TwodLuckyNumbersCompanion.insert({
    this.id = const Value.absent(),
    required String betDate,
    required String betTime,
    this.luckyNumber = const Value.absent(),
    this.modernNumber = const Value.absent(),
    this.internetNumber = const Value.absent(),
    this.setColumn = const Value.absent(),
    this.value = const Value.absent(),
  }) : betDate = Value(betDate),
       betTime = Value(betTime);
  static Insertable<TwodLuckyNumber> custom({
    Expression<int>? id,
    Expression<String>? betDate,
    Expression<String>? betTime,
    Expression<String>? luckyNumber,
    Expression<String>? modernNumber,
    Expression<String>? internetNumber,
    Expression<String>? setColumn,
    Expression<String>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (betDate != null) 'bet_date': betDate,
      if (betTime != null) 'bet_time': betTime,
      if (luckyNumber != null) 'lucky_number': luckyNumber,
      if (modernNumber != null) 'modern_number': modernNumber,
      if (internetNumber != null) 'internet_number': internetNumber,
      if (setColumn != null) 'set': setColumn,
      if (value != null) 'value': value,
    });
  }

  TwodLuckyNumbersCompanion copyWith({
    Value<int>? id,
    Value<String>? betDate,
    Value<String>? betTime,
    Value<String?>? luckyNumber,
    Value<String?>? modernNumber,
    Value<String?>? internetNumber,
    Value<String?>? setColumn,
    Value<String?>? value,
  }) {
    return TwodLuckyNumbersCompanion(
      id: id ?? this.id,
      betDate: betDate ?? this.betDate,
      betTime: betTime ?? this.betTime,
      luckyNumber: luckyNumber ?? this.luckyNumber,
      modernNumber: modernNumber ?? this.modernNumber,
      internetNumber: internetNumber ?? this.internetNumber,
      setColumn: setColumn ?? this.setColumn,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (betTime.present) {
      map['bet_time'] = Variable<String>(betTime.value);
    }
    if (luckyNumber.present) {
      map['lucky_number'] = Variable<String>(luckyNumber.value);
    }
    if (modernNumber.present) {
      map['modern_number'] = Variable<String>(modernNumber.value);
    }
    if (internetNumber.present) {
      map['internet_number'] = Variable<String>(internetNumber.value);
    }
    if (setColumn.present) {
      map['set'] = Variable<String>(setColumn.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TwodLuckyNumbersCompanion(')
          ..write('id: $id, ')
          ..write('betDate: $betDate, ')
          ..write('betTime: $betTime, ')
          ..write('luckyNumber: $luckyNumber, ')
          ..write('modernNumber: $modernNumber, ')
          ..write('internetNumber: $internetNumber, ')
          ..write('setColumn: $setColumn, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $ThreedCalendarMonthsTable extends ThreedCalendarMonths
    with TableInfo<$ThreedCalendarMonthsTable, ThreedCalendarMonth> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreedCalendarMonthsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [month];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'threed_calendar_months';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThreedCalendarMonth> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {month};
  @override
  ThreedCalendarMonth map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreedCalendarMonth(
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
    );
  }

  @override
  $ThreedCalendarMonthsTable createAlias(String alias) {
    return $ThreedCalendarMonthsTable(attachedDatabase, alias);
  }
}

class ThreedCalendarMonth extends DataClass
    implements Insertable<ThreedCalendarMonth> {
  final int month;
  const ThreedCalendarMonth({required this.month});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['month'] = Variable<int>(month);
    return map;
  }

  ThreedCalendarMonthsCompanion toCompanion(bool nullToAbsent) {
    return ThreedCalendarMonthsCompanion(month: Value(month));
  }

  factory ThreedCalendarMonth.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreedCalendarMonth(month: serializer.fromJson<int>(json['month']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'month': serializer.toJson<int>(month)};
  }

  ThreedCalendarMonth copyWith({int? month}) =>
      ThreedCalendarMonth(month: month ?? this.month);
  ThreedCalendarMonth copyWithCompanion(ThreedCalendarMonthsCompanion data) {
    return ThreedCalendarMonth(
      month: data.month.present ? data.month.value : this.month,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreedCalendarMonth(')
          ..write('month: $month')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => month.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreedCalendarMonth && other.month == this.month);
}

class ThreedCalendarMonthsCompanion
    extends UpdateCompanion<ThreedCalendarMonth> {
  final Value<int> month;
  const ThreedCalendarMonthsCompanion({this.month = const Value.absent()});
  ThreedCalendarMonthsCompanion.insert({this.month = const Value.absent()});
  static Insertable<ThreedCalendarMonth> custom({Expression<int>? month}) {
    return RawValuesInsertable({if (month != null) 'month': month});
  }

  ThreedCalendarMonthsCompanion copyWith({Value<int>? month}) {
    return ThreedCalendarMonthsCompanion(month: month ?? this.month);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreedCalendarMonthsCompanion(')
          ..write('month: $month')
          ..write(')'))
        .toString();
  }
}

class $ThreedLuckyNumbersTable extends ThreedLuckyNumbers
    with TableInfo<$ThreedLuckyNumbersTable, ThreedLuckyNumber> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThreedLuckyNumbersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _monthIdMeta = const VerificationMeta(
    'monthId',
  );
  @override
  late final GeneratedColumn<int> monthId = GeneratedColumn<int>(
    'month_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES threed_calendar_months (month) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _betDateMeta = const VerificationMeta(
    'betDate',
  );
  @override
  late final GeneratedColumn<String> betDate = GeneratedColumn<String>(
    'bet_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _luckyNumberMeta = const VerificationMeta(
    'luckyNumber',
  );
  @override
  late final GeneratedColumn<String> luckyNumber = GeneratedColumn<String>(
    'lucky_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, monthId, betDate, luckyNumber];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'threed_lucky_numbers';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThreedLuckyNumber> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('month_id')) {
      context.handle(
        _monthIdMeta,
        monthId.isAcceptableOrUnknown(data['month_id']!, _monthIdMeta),
      );
    } else if (isInserting) {
      context.missing(_monthIdMeta);
    }
    if (data.containsKey('bet_date')) {
      context.handle(
        _betDateMeta,
        betDate.isAcceptableOrUnknown(data['bet_date']!, _betDateMeta),
      );
    }
    if (data.containsKey('lucky_number')) {
      context.handle(
        _luckyNumberMeta,
        luckyNumber.isAcceptableOrUnknown(
          data['lucky_number']!,
          _luckyNumberMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ThreedLuckyNumber map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThreedLuckyNumber(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_id'],
      )!,
      betDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bet_date'],
      ),
      luckyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lucky_number'],
      ),
    );
  }

  @override
  $ThreedLuckyNumbersTable createAlias(String alias) {
    return $ThreedLuckyNumbersTable(attachedDatabase, alias);
  }
}

class ThreedLuckyNumber extends DataClass
    implements Insertable<ThreedLuckyNumber> {
  final int id;
  final int monthId;
  final String? betDate;
  final String? luckyNumber;
  const ThreedLuckyNumber({
    required this.id,
    required this.monthId,
    this.betDate,
    this.luckyNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['month_id'] = Variable<int>(monthId);
    if (!nullToAbsent || betDate != null) {
      map['bet_date'] = Variable<String>(betDate);
    }
    if (!nullToAbsent || luckyNumber != null) {
      map['lucky_number'] = Variable<String>(luckyNumber);
    }
    return map;
  }

  ThreedLuckyNumbersCompanion toCompanion(bool nullToAbsent) {
    return ThreedLuckyNumbersCompanion(
      id: Value(id),
      monthId: Value(monthId),
      betDate: betDate == null && nullToAbsent
          ? const Value.absent()
          : Value(betDate),
      luckyNumber: luckyNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(luckyNumber),
    );
  }

  factory ThreedLuckyNumber.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThreedLuckyNumber(
      id: serializer.fromJson<int>(json['id']),
      monthId: serializer.fromJson<int>(json['monthId']),
      betDate: serializer.fromJson<String?>(json['betDate']),
      luckyNumber: serializer.fromJson<String?>(json['luckyNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthId': serializer.toJson<int>(monthId),
      'betDate': serializer.toJson<String?>(betDate),
      'luckyNumber': serializer.toJson<String?>(luckyNumber),
    };
  }

  ThreedLuckyNumber copyWith({
    int? id,
    int? monthId,
    Value<String?> betDate = const Value.absent(),
    Value<String?> luckyNumber = const Value.absent(),
  }) => ThreedLuckyNumber(
    id: id ?? this.id,
    monthId: monthId ?? this.monthId,
    betDate: betDate.present ? betDate.value : this.betDate,
    luckyNumber: luckyNumber.present ? luckyNumber.value : this.luckyNumber,
  );
  ThreedLuckyNumber copyWithCompanion(ThreedLuckyNumbersCompanion data) {
    return ThreedLuckyNumber(
      id: data.id.present ? data.id.value : this.id,
      monthId: data.monthId.present ? data.monthId.value : this.monthId,
      betDate: data.betDate.present ? data.betDate.value : this.betDate,
      luckyNumber: data.luckyNumber.present
          ? data.luckyNumber.value
          : this.luckyNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThreedLuckyNumber(')
          ..write('id: $id, ')
          ..write('monthId: $monthId, ')
          ..write('betDate: $betDate, ')
          ..write('luckyNumber: $luckyNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, monthId, betDate, luckyNumber);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThreedLuckyNumber &&
          other.id == this.id &&
          other.monthId == this.monthId &&
          other.betDate == this.betDate &&
          other.luckyNumber == this.luckyNumber);
}

class ThreedLuckyNumbersCompanion extends UpdateCompanion<ThreedLuckyNumber> {
  final Value<int> id;
  final Value<int> monthId;
  final Value<String?> betDate;
  final Value<String?> luckyNumber;
  const ThreedLuckyNumbersCompanion({
    this.id = const Value.absent(),
    this.monthId = const Value.absent(),
    this.betDate = const Value.absent(),
    this.luckyNumber = const Value.absent(),
  });
  ThreedLuckyNumbersCompanion.insert({
    this.id = const Value.absent(),
    required int monthId,
    this.betDate = const Value.absent(),
    this.luckyNumber = const Value.absent(),
  }) : monthId = Value(monthId);
  static Insertable<ThreedLuckyNumber> custom({
    Expression<int>? id,
    Expression<int>? monthId,
    Expression<String>? betDate,
    Expression<String>? luckyNumber,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthId != null) 'month_id': monthId,
      if (betDate != null) 'bet_date': betDate,
      if (luckyNumber != null) 'lucky_number': luckyNumber,
    });
  }

  ThreedLuckyNumbersCompanion copyWith({
    Value<int>? id,
    Value<int>? monthId,
    Value<String?>? betDate,
    Value<String?>? luckyNumber,
  }) {
    return ThreedLuckyNumbersCompanion(
      id: id ?? this.id,
      monthId: monthId ?? this.monthId,
      betDate: betDate ?? this.betDate,
      luckyNumber: luckyNumber ?? this.luckyNumber,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthId.present) {
      map['month_id'] = Variable<int>(monthId.value);
    }
    if (betDate.present) {
      map['bet_date'] = Variable<String>(betDate.value);
    }
    if (luckyNumber.present) {
      map['lucky_number'] = Variable<String>(luckyNumber.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThreedLuckyNumbersCompanion(')
          ..write('id: $id, ')
          ..write('monthId: $monthId, ')
          ..write('betDate: $betDate, ')
          ..write('luckyNumber: $luckyNumber')
          ..write(')'))
        .toString();
  }
}

class $NotificationsTable extends Notifications
    with TableInfo<$NotificationsTable, Notification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notificationTypeMeta = const VerificationMeta(
    'notificationType',
  );
  @override
  late final GeneratedColumn<String> notificationType = GeneratedColumn<String>(
    'notification_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sendNotificationIdMeta =
      const VerificationMeta('sendNotificationId');
  @override
  late final GeneratedColumn<String> sendNotificationId =
      GeneratedColumn<String>(
        'send_notification_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _readMeta = const VerificationMeta('read');
  @override
  late final GeneratedColumn<bool> read = GeneratedColumn<bool>(
    'read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    version,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    title,
    content,
    image,
    notificationType,
    userId,
    sendNotificationId,
    read,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Notification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    }
    if (data.containsKey('notification_type')) {
      context.handle(
        _notificationTypeMeta,
        notificationType.isAcceptableOrUnknown(
          data['notification_type']!,
          _notificationTypeMeta,
        ),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('send_notification_id')) {
      context.handle(
        _sendNotificationIdMeta,
        sendNotificationId.isAcceptableOrUnknown(
          data['send_notification_id']!,
          _sendNotificationIdMeta,
        ),
      );
    }
    if (data.containsKey('read')) {
      context.handle(
        _readMeta,
        read.isAcceptableOrUnknown(data['read']!, _readMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Notification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Notification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      ),
      notificationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notification_type'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      sendNotificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}send_notification_id'],
      ),
      read: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}read'],
      )!,
    );
  }

  @override
  $NotificationsTable createAlias(String alias) {
    return $NotificationsTable(attachedDatabase, alias);
  }
}

class Notification extends DataClass implements Insertable<Notification> {
  final int id;
  final int? version;
  final String? createdAt;
  final String? updatedAt;
  final String? createdBy;
  final String? updatedBy;
  final String? title;
  final String? content;
  final String? image;
  final String? notificationType;
  final String? userId;
  final String? sendNotificationId;
  final bool read;
  const Notification({
    required this.id,
    this.version,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
    this.title,
    this.content,
    this.image,
    this.notificationType,
    this.userId,
    this.sendNotificationId,
    required this.read,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || version != null) {
      map['version'] = Variable<int>(version);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<String>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    if (!nullToAbsent || notificationType != null) {
      map['notification_type'] = Variable<String>(notificationType);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || sendNotificationId != null) {
      map['send_notification_id'] = Variable<String>(sendNotificationId);
    }
    map['read'] = Variable<bool>(read);
    return map;
  }

  NotificationsCompanion toCompanion(bool nullToAbsent) {
    return NotificationsCompanion(
      id: Value(id),
      version: version == null && nullToAbsent
          ? const Value.absent()
          : Value(version),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      image: image == null && nullToAbsent
          ? const Value.absent()
          : Value(image),
      notificationType: notificationType == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationType),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      sendNotificationId: sendNotificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(sendNotificationId),
      read: Value(read),
    );
  }

  factory Notification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Notification(
      id: serializer.fromJson<int>(json['id']),
      version: serializer.fromJson<int?>(json['version']),
      createdAt: serializer.fromJson<String?>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      title: serializer.fromJson<String?>(json['title']),
      content: serializer.fromJson<String?>(json['content']),
      image: serializer.fromJson<String?>(json['image']),
      notificationType: serializer.fromJson<String?>(json['notificationType']),
      userId: serializer.fromJson<String?>(json['userId']),
      sendNotificationId: serializer.fromJson<String?>(
        json['sendNotificationId'],
      ),
      read: serializer.fromJson<bool>(json['read']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'version': serializer.toJson<int?>(version),
      'createdAt': serializer.toJson<String?>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'title': serializer.toJson<String?>(title),
      'content': serializer.toJson<String?>(content),
      'image': serializer.toJson<String?>(image),
      'notificationType': serializer.toJson<String?>(notificationType),
      'userId': serializer.toJson<String?>(userId),
      'sendNotificationId': serializer.toJson<String?>(sendNotificationId),
      'read': serializer.toJson<bool>(read),
    };
  }

  Notification copyWith({
    int? id,
    Value<int?> version = const Value.absent(),
    Value<String?> createdAt = const Value.absent(),
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    Value<String?> updatedBy = const Value.absent(),
    Value<String?> title = const Value.absent(),
    Value<String?> content = const Value.absent(),
    Value<String?> image = const Value.absent(),
    Value<String?> notificationType = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    Value<String?> sendNotificationId = const Value.absent(),
    bool? read,
  }) => Notification(
    id: id ?? this.id,
    version: version.present ? version.value : this.version,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
    title: title.present ? title.value : this.title,
    content: content.present ? content.value : this.content,
    image: image.present ? image.value : this.image,
    notificationType: notificationType.present
        ? notificationType.value
        : this.notificationType,
    userId: userId.present ? userId.value : this.userId,
    sendNotificationId: sendNotificationId.present
        ? sendNotificationId.value
        : this.sendNotificationId,
    read: read ?? this.read,
  );
  Notification copyWithCompanion(NotificationsCompanion data) {
    return Notification(
      id: data.id.present ? data.id.value : this.id,
      version: data.version.present ? data.version.value : this.version,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      image: data.image.present ? data.image.value : this.image,
      notificationType: data.notificationType.present
          ? data.notificationType.value
          : this.notificationType,
      userId: data.userId.present ? data.userId.value : this.userId,
      sendNotificationId: data.sendNotificationId.present
          ? data.sendNotificationId.value
          : this.sendNotificationId,
      read: data.read.present ? data.read.value : this.read,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Notification(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('image: $image, ')
          ..write('notificationType: $notificationType, ')
          ..write('userId: $userId, ')
          ..write('sendNotificationId: $sendNotificationId, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    version,
    createdAt,
    updatedAt,
    createdBy,
    updatedBy,
    title,
    content,
    image,
    notificationType,
    userId,
    sendNotificationId,
    read,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Notification &&
          other.id == this.id &&
          other.version == this.version &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.createdBy == this.createdBy &&
          other.updatedBy == this.updatedBy &&
          other.title == this.title &&
          other.content == this.content &&
          other.image == this.image &&
          other.notificationType == this.notificationType &&
          other.userId == this.userId &&
          other.sendNotificationId == this.sendNotificationId &&
          other.read == this.read);
}

class NotificationsCompanion extends UpdateCompanion<Notification> {
  final Value<int> id;
  final Value<int?> version;
  final Value<String?> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> createdBy;
  final Value<String?> updatedBy;
  final Value<String?> title;
  final Value<String?> content;
  final Value<String?> image;
  final Value<String?> notificationType;
  final Value<String?> userId;
  final Value<String?> sendNotificationId;
  final Value<bool> read;
  const NotificationsCompanion({
    this.id = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.image = const Value.absent(),
    this.notificationType = const Value.absent(),
    this.userId = const Value.absent(),
    this.sendNotificationId = const Value.absent(),
    this.read = const Value.absent(),
  });
  NotificationsCompanion.insert({
    this.id = const Value.absent(),
    this.version = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.image = const Value.absent(),
    this.notificationType = const Value.absent(),
    this.userId = const Value.absent(),
    this.sendNotificationId = const Value.absent(),
    this.read = const Value.absent(),
  });
  static Insertable<Notification> custom({
    Expression<int>? id,
    Expression<int>? version,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? createdBy,
    Expression<String>? updatedBy,
    Expression<String>? title,
    Expression<String>? content,
    Expression<String>? image,
    Expression<String>? notificationType,
    Expression<String>? userId,
    Expression<String>? sendNotificationId,
    Expression<bool>? read,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (version != null) 'version': version,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (image != null) 'image': image,
      if (notificationType != null) 'notification_type': notificationType,
      if (userId != null) 'user_id': userId,
      if (sendNotificationId != null)
        'send_notification_id': sendNotificationId,
      if (read != null) 'read': read,
    });
  }

  NotificationsCompanion copyWith({
    Value<int>? id,
    Value<int?>? version,
    Value<String?>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? createdBy,
    Value<String?>? updatedBy,
    Value<String?>? title,
    Value<String?>? content,
    Value<String?>? image,
    Value<String?>? notificationType,
    Value<String?>? userId,
    Value<String?>? sendNotificationId,
    Value<bool>? read,
  }) {
    return NotificationsCompanion(
      id: id ?? this.id,
      version: version ?? this.version,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      title: title ?? this.title,
      content: content ?? this.content,
      image: image ?? this.image,
      notificationType: notificationType ?? this.notificationType,
      userId: userId ?? this.userId,
      sendNotificationId: sendNotificationId ?? this.sendNotificationId,
      read: read ?? this.read,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (notificationType.present) {
      map['notification_type'] = Variable<String>(notificationType.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (sendNotificationId.present) {
      map['send_notification_id'] = Variable<String>(sendNotificationId.value);
    }
    if (read.present) {
      map['read'] = Variable<bool>(read.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotificationsCompanion(')
          ..write('id: $id, ')
          ..write('version: $version, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('image: $image, ')
          ..write('notificationType: $notificationType, ')
          ..write('userId: $userId, ')
          ..write('sendNotificationId: $sendNotificationId, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserAccountTypesTable userAccountTypes = $UserAccountTypesTable(
    this,
  );
  late final $UsersTable users = $UsersTable(this);
  late final $SessionTable session = $SessionTable(this);
  late final $BannersTable banners = $BannersTable(this);
  late final $ThreedNumbersTable threedNumbers = $ThreedNumbersTable(this);
  late final $AppConfigTable appConfig = $AppConfigTable(this);
  late final $ThreedOrdersTable threedOrders = $ThreedOrdersTable(this);
  late final $ThreedOrderedBetItemsTable threedOrderedBetItems =
      $ThreedOrderedBetItemsTable(this);
  late final $TwodOrdersTable twodOrders = $TwodOrdersTable(this);
  late final $TwodOrderedBetItemsTable twodOrderedBetItems =
      $TwodOrderedBetItemsTable(this);
  late final $PaymentMethodsTable paymentMethods = $PaymentMethodsTable(this);
  late final $PaymentAccountsTable paymentAccounts = $PaymentAccountsTable(
    this,
  );
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $TwodCalendarBetsTable twodCalendarBets = $TwodCalendarBetsTable(
    this,
  );
  late final $TwodLuckyNumbersTable twodLuckyNumbers = $TwodLuckyNumbersTable(
    this,
  );
  late final $ThreedCalendarMonthsTable threedCalendarMonths =
      $ThreedCalendarMonthsTable(this);
  late final $ThreedLuckyNumbersTable threedLuckyNumbers =
      $ThreedLuckyNumbersTable(this);
  late final $NotificationsTable notifications = $NotificationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userAccountTypes,
    users,
    session,
    banners,
    threedNumbers,
    appConfig,
    threedOrders,
    threedOrderedBetItems,
    twodOrders,
    twodOrderedBetItems,
    paymentMethods,
    paymentAccounts,
    transactions,
    twodCalendarBets,
    twodLuckyNumbers,
    threedCalendarMonths,
    threedLuckyNumbers,
    notifications,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'threed_orders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('threed_ordered_bet_items', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'twod_orders',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('twod_ordered_bet_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'twod_calendar_bets',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('twod_lucky_numbers', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'threed_calendar_months',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('threed_lucky_numbers', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UserAccountTypesTableCreateCompanionBuilder =
    UserAccountTypesCompanion Function({
      required String id,
      Value<double?> twoDWinBetMultiplier,
      Value<double?> nineThirtyWinBetMultiplier,
      Value<double?> twelveZeroOneWinBetMultiplier,
      Value<double?> twoWinBetMultiplier,
      Value<double?> fourThirtyWinBetMultiplier,
      Value<double?> twelveZeroSixWinBetMultiplier,
      Value<double?> threeDWinBetMultiplier,
      Value<double?> twoDCommissionPercentage,
      Value<double?> threeDCommissionPercentage,
      Value<double?> nineThirtyPermittedBetAmount,
      Value<double?> twelveZeroOnePermittedBetAmount,
      Value<double?> twoPermittedBetAmount,
      Value<double?> fourThirtyPermittedBetAmount,
      Value<double?> twelveZeroSixPermittedBetAmount,
      Value<double?> threeDPermittedBetAmount,
      required String status,
      Value<int> rowid,
    });
typedef $$UserAccountTypesTableUpdateCompanionBuilder =
    UserAccountTypesCompanion Function({
      Value<String> id,
      Value<double?> twoDWinBetMultiplier,
      Value<double?> nineThirtyWinBetMultiplier,
      Value<double?> twelveZeroOneWinBetMultiplier,
      Value<double?> twoWinBetMultiplier,
      Value<double?> fourThirtyWinBetMultiplier,
      Value<double?> twelveZeroSixWinBetMultiplier,
      Value<double?> threeDWinBetMultiplier,
      Value<double?> twoDCommissionPercentage,
      Value<double?> threeDCommissionPercentage,
      Value<double?> nineThirtyPermittedBetAmount,
      Value<double?> twelveZeroOnePermittedBetAmount,
      Value<double?> twoPermittedBetAmount,
      Value<double?> fourThirtyPermittedBetAmount,
      Value<double?> twelveZeroSixPermittedBetAmount,
      Value<double?> threeDPermittedBetAmount,
      Value<String> status,
      Value<int> rowid,
    });

final class $$UserAccountTypesTableReferences
    extends
        BaseReferences<_$AppDatabase, $UserAccountTypesTable, UserAccountType> {
  $$UserAccountTypesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$UsersTable, List<User>> _usersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.users,
    aliasName: $_aliasNameGenerator(
      db.userAccountTypes.id,
      db.users.userAccountTypeId,
    ),
  );

  $$UsersTableProcessedTableManager get usersRefs {
    final manager = $$UsersTableTableManager($_db, $_db.users).filter(
      (f) => f.userAccountTypeId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_usersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UserAccountTypesTableFilterComposer
    extends Composer<_$AppDatabase, $UserAccountTypesTable> {
  $$UserAccountTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twoDWinBetMultiplier => $composableBuilder(
    column: $table.twoDWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nineThirtyWinBetMultiplier => $composableBuilder(
    column: $table.nineThirtyWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twelveZeroOneWinBetMultiplier => $composableBuilder(
    column: $table.twelveZeroOneWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twoWinBetMultiplier => $composableBuilder(
    column: $table.twoWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fourThirtyWinBetMultiplier => $composableBuilder(
    column: $table.fourThirtyWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twelveZeroSixWinBetMultiplier => $composableBuilder(
    column: $table.twelveZeroSixWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get threeDWinBetMultiplier => $composableBuilder(
    column: $table.threeDWinBetMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twoDCommissionPercentage => $composableBuilder(
    column: $table.twoDCommissionPercentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get threeDCommissionPercentage => $composableBuilder(
    column: $table.threeDCommissionPercentage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nineThirtyPermittedBetAmount => $composableBuilder(
    column: $table.nineThirtyPermittedBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twelveZeroOnePermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroOnePermittedBetAmount,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<double> get twoPermittedBetAmount => $composableBuilder(
    column: $table.twoPermittedBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fourThirtyPermittedBetAmount => $composableBuilder(
    column: $table.fourThirtyPermittedBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twelveZeroSixPermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroSixPermittedBetAmount,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<double> get threeDPermittedBetAmount => $composableBuilder(
    column: $table.threeDPermittedBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> usersRefs(
    Expression<bool> Function($$UsersTableFilterComposer f) f,
  ) {
    final $$UsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.userAccountTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableFilterComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserAccountTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserAccountTypesTable> {
  $$UserAccountTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twoDWinBetMultiplier => $composableBuilder(
    column: $table.twoDWinBetMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nineThirtyWinBetMultiplier => $composableBuilder(
    column: $table.nineThirtyWinBetMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twelveZeroOneWinBetMultiplier =>
      $composableBuilder(
        column: $table.twelveZeroOneWinBetMultiplier,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get twoWinBetMultiplier => $composableBuilder(
    column: $table.twoWinBetMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fourThirtyWinBetMultiplier => $composableBuilder(
    column: $table.fourThirtyWinBetMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twelveZeroSixWinBetMultiplier =>
      $composableBuilder(
        column: $table.twelveZeroSixWinBetMultiplier,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get threeDWinBetMultiplier => $composableBuilder(
    column: $table.threeDWinBetMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twoDCommissionPercentage => $composableBuilder(
    column: $table.twoDCommissionPercentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get threeDCommissionPercentage => $composableBuilder(
    column: $table.threeDCommissionPercentage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nineThirtyPermittedBetAmount =>
      $composableBuilder(
        column: $table.nineThirtyPermittedBetAmount,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get twelveZeroOnePermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroOnePermittedBetAmount,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get twoPermittedBetAmount => $composableBuilder(
    column: $table.twoPermittedBetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fourThirtyPermittedBetAmount =>
      $composableBuilder(
        column: $table.fourThirtyPermittedBetAmount,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get twelveZeroSixPermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroSixPermittedBetAmount,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<double> get threeDPermittedBetAmount => $composableBuilder(
    column: $table.threeDPermittedBetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserAccountTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserAccountTypesTable> {
  $$UserAccountTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get twoDWinBetMultiplier => $composableBuilder(
    column: $table.twoDWinBetMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nineThirtyWinBetMultiplier => $composableBuilder(
    column: $table.nineThirtyWinBetMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get twelveZeroOneWinBetMultiplier =>
      $composableBuilder(
        column: $table.twelveZeroOneWinBetMultiplier,
        builder: (column) => column,
      );

  GeneratedColumn<double> get twoWinBetMultiplier => $composableBuilder(
    column: $table.twoWinBetMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fourThirtyWinBetMultiplier => $composableBuilder(
    column: $table.fourThirtyWinBetMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get twelveZeroSixWinBetMultiplier =>
      $composableBuilder(
        column: $table.twelveZeroSixWinBetMultiplier,
        builder: (column) => column,
      );

  GeneratedColumn<double> get threeDWinBetMultiplier => $composableBuilder(
    column: $table.threeDWinBetMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<double> get twoDCommissionPercentage => $composableBuilder(
    column: $table.twoDCommissionPercentage,
    builder: (column) => column,
  );

  GeneratedColumn<double> get threeDCommissionPercentage => $composableBuilder(
    column: $table.threeDCommissionPercentage,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nineThirtyPermittedBetAmount =>
      $composableBuilder(
        column: $table.nineThirtyPermittedBetAmount,
        builder: (column) => column,
      );

  GeneratedColumn<double> get twelveZeroOnePermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroOnePermittedBetAmount,
        builder: (column) => column,
      );

  GeneratedColumn<double> get twoPermittedBetAmount => $composableBuilder(
    column: $table.twoPermittedBetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fourThirtyPermittedBetAmount =>
      $composableBuilder(
        column: $table.fourThirtyPermittedBetAmount,
        builder: (column) => column,
      );

  GeneratedColumn<double> get twelveZeroSixPermittedBetAmount =>
      $composableBuilder(
        column: $table.twelveZeroSixPermittedBetAmount,
        builder: (column) => column,
      );

  GeneratedColumn<double> get threeDPermittedBetAmount => $composableBuilder(
    column: $table.threeDPermittedBetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  Expression<T> usersRefs<T extends Object>(
    Expression<T> Function($$UsersTableAnnotationComposer a) f,
  ) {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.users,
      getReferencedColumn: (t) => t.userAccountTypeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsersTableAnnotationComposer(
            $db: $db,
            $table: $db.users,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UserAccountTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserAccountTypesTable,
          UserAccountType,
          $$UserAccountTypesTableFilterComposer,
          $$UserAccountTypesTableOrderingComposer,
          $$UserAccountTypesTableAnnotationComposer,
          $$UserAccountTypesTableCreateCompanionBuilder,
          $$UserAccountTypesTableUpdateCompanionBuilder,
          (UserAccountType, $$UserAccountTypesTableReferences),
          UserAccountType,
          PrefetchHooks Function({bool usersRefs})
        > {
  $$UserAccountTypesTableTableManager(
    _$AppDatabase db,
    $UserAccountTypesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserAccountTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserAccountTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserAccountTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<double?> twoDWinBetMultiplier = const Value.absent(),
                Value<double?> nineThirtyWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twelveZeroOneWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twoWinBetMultiplier = const Value.absent(),
                Value<double?> fourThirtyWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twelveZeroSixWinBetMultiplier =
                    const Value.absent(),
                Value<double?> threeDWinBetMultiplier = const Value.absent(),
                Value<double?> twoDCommissionPercentage = const Value.absent(),
                Value<double?> threeDCommissionPercentage =
                    const Value.absent(),
                Value<double?> nineThirtyPermittedBetAmount =
                    const Value.absent(),
                Value<double?> twelveZeroOnePermittedBetAmount =
                    const Value.absent(),
                Value<double?> twoPermittedBetAmount = const Value.absent(),
                Value<double?> fourThirtyPermittedBetAmount =
                    const Value.absent(),
                Value<double?> twelveZeroSixPermittedBetAmount =
                    const Value.absent(),
                Value<double?> threeDPermittedBetAmount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserAccountTypesCompanion(
                id: id,
                twoDWinBetMultiplier: twoDWinBetMultiplier,
                nineThirtyWinBetMultiplier: nineThirtyWinBetMultiplier,
                twelveZeroOneWinBetMultiplier: twelveZeroOneWinBetMultiplier,
                twoWinBetMultiplier: twoWinBetMultiplier,
                fourThirtyWinBetMultiplier: fourThirtyWinBetMultiplier,
                twelveZeroSixWinBetMultiplier: twelveZeroSixWinBetMultiplier,
                threeDWinBetMultiplier: threeDWinBetMultiplier,
                twoDCommissionPercentage: twoDCommissionPercentage,
                threeDCommissionPercentage: threeDCommissionPercentage,
                nineThirtyPermittedBetAmount: nineThirtyPermittedBetAmount,
                twelveZeroOnePermittedBetAmount:
                    twelveZeroOnePermittedBetAmount,
                twoPermittedBetAmount: twoPermittedBetAmount,
                fourThirtyPermittedBetAmount: fourThirtyPermittedBetAmount,
                twelveZeroSixPermittedBetAmount:
                    twelveZeroSixPermittedBetAmount,
                threeDPermittedBetAmount: threeDPermittedBetAmount,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<double?> twoDWinBetMultiplier = const Value.absent(),
                Value<double?> nineThirtyWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twelveZeroOneWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twoWinBetMultiplier = const Value.absent(),
                Value<double?> fourThirtyWinBetMultiplier =
                    const Value.absent(),
                Value<double?> twelveZeroSixWinBetMultiplier =
                    const Value.absent(),
                Value<double?> threeDWinBetMultiplier = const Value.absent(),
                Value<double?> twoDCommissionPercentage = const Value.absent(),
                Value<double?> threeDCommissionPercentage =
                    const Value.absent(),
                Value<double?> nineThirtyPermittedBetAmount =
                    const Value.absent(),
                Value<double?> twelveZeroOnePermittedBetAmount =
                    const Value.absent(),
                Value<double?> twoPermittedBetAmount = const Value.absent(),
                Value<double?> fourThirtyPermittedBetAmount =
                    const Value.absent(),
                Value<double?> twelveZeroSixPermittedBetAmount =
                    const Value.absent(),
                Value<double?> threeDPermittedBetAmount = const Value.absent(),
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => UserAccountTypesCompanion.insert(
                id: id,
                twoDWinBetMultiplier: twoDWinBetMultiplier,
                nineThirtyWinBetMultiplier: nineThirtyWinBetMultiplier,
                twelveZeroOneWinBetMultiplier: twelveZeroOneWinBetMultiplier,
                twoWinBetMultiplier: twoWinBetMultiplier,
                fourThirtyWinBetMultiplier: fourThirtyWinBetMultiplier,
                twelveZeroSixWinBetMultiplier: twelveZeroSixWinBetMultiplier,
                threeDWinBetMultiplier: threeDWinBetMultiplier,
                twoDCommissionPercentage: twoDCommissionPercentage,
                threeDCommissionPercentage: threeDCommissionPercentage,
                nineThirtyPermittedBetAmount: nineThirtyPermittedBetAmount,
                twelveZeroOnePermittedBetAmount:
                    twelveZeroOnePermittedBetAmount,
                twoPermittedBetAmount: twoPermittedBetAmount,
                fourThirtyPermittedBetAmount: fourThirtyPermittedBetAmount,
                twelveZeroSixPermittedBetAmount:
                    twelveZeroSixPermittedBetAmount,
                threeDPermittedBetAmount: threeDPermittedBetAmount,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$UserAccountTypesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({usersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (usersRefs) db.users],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (usersRefs)
                    await $_getPrefetchedData<
                      UserAccountType,
                      $UserAccountTypesTable,
                      User
                    >(
                      currentTable: table,
                      referencedTable: $$UserAccountTypesTableReferences
                          ._usersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$UserAccountTypesTableReferences(
                            db,
                            table,
                            p0,
                          ).usersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.userAccountTypeId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$UserAccountTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserAccountTypesTable,
      UserAccountType,
      $$UserAccountTypesTableFilterComposer,
      $$UserAccountTypesTableOrderingComposer,
      $$UserAccountTypesTableAnnotationComposer,
      $$UserAccountTypesTableCreateCompanionBuilder,
      $$UserAccountTypesTableUpdateCompanionBuilder,
      (UserAccountType, $$UserAccountTypesTableReferences),
      UserAccountType,
      PrefetchHooks Function({bool usersRefs})
    >;
typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      required String id,
      required String username,
      required String phoneNumber,
      Value<String?> invitedBy,
      required String status,
      required String role,
      required String invitationCode,
      Value<double> balance,
      Value<double> totalTwoDBetAmount,
      Value<double> totalTwoDRewardAmount,
      Value<double> twoDWinRate,
      Value<double> totalThreeDBetAmount,
      Value<double> totalThreeDRewardAmount,
      Value<double> threeDWinRate,
      required String createdAt,
      Value<String?> updatedAt,
      Value<String?> agentId,
      Value<String?> userAccountTypeId,
      Value<int> rowid,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<String> id,
      Value<String> username,
      Value<String> phoneNumber,
      Value<String?> invitedBy,
      Value<String> status,
      Value<String> role,
      Value<String> invitationCode,
      Value<double> balance,
      Value<double> totalTwoDBetAmount,
      Value<double> totalTwoDRewardAmount,
      Value<double> twoDWinRate,
      Value<double> totalThreeDBetAmount,
      Value<double> totalThreeDRewardAmount,
      Value<double> threeDWinRate,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<String?> agentId,
      Value<String?> userAccountTypeId,
      Value<int> rowid,
    });

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UserAccountTypesTable _userAccountTypeIdTable(_$AppDatabase db) =>
      db.userAccountTypes.createAlias(
        $_aliasNameGenerator(
          db.users.userAccountTypeId,
          db.userAccountTypes.id,
        ),
      );

  $$UserAccountTypesTableProcessedTableManager? get userAccountTypeId {
    final $_column = $_itemColumn<String>('user_account_type_id');
    if ($_column == null) return null;
    final manager = $$UserAccountTypesTableTableManager(
      $_db,
      $_db.userAccountTypes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userAccountTypeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invitedBy => $composableBuilder(
    column: $table.invitedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invitationCode => $composableBuilder(
    column: $table.invitationCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalTwoDBetAmount => $composableBuilder(
    column: $table.totalTwoDBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalTwoDRewardAmount => $composableBuilder(
    column: $table.totalTwoDRewardAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalThreeDBetAmount => $composableBuilder(
    column: $table.totalThreeDBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalThreeDRewardAmount => $composableBuilder(
    column: $table.totalThreeDRewardAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get threeDWinRate => $composableBuilder(
    column: $table.threeDWinRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnFilters(column),
  );

  $$UserAccountTypesTableFilterComposer get userAccountTypeId {
    final $$UserAccountTypesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userAccountTypeId,
      referencedTable: $db.userAccountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserAccountTypesTableFilterComposer(
            $db: $db,
            $table: $db.userAccountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invitedBy => $composableBuilder(
    column: $table.invitedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invitationCode => $composableBuilder(
    column: $table.invitationCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalTwoDBetAmount => $composableBuilder(
    column: $table.totalTwoDBetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalTwoDRewardAmount => $composableBuilder(
    column: $table.totalTwoDRewardAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalThreeDBetAmount => $composableBuilder(
    column: $table.totalThreeDBetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalThreeDRewardAmount => $composableBuilder(
    column: $table.totalThreeDRewardAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get threeDWinRate => $composableBuilder(
    column: $table.threeDWinRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnOrderings(column),
  );

  $$UserAccountTypesTableOrderingComposer get userAccountTypeId {
    final $$UserAccountTypesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userAccountTypeId,
      referencedTable: $db.userAccountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserAccountTypesTableOrderingComposer(
            $db: $db,
            $table: $db.userAccountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invitedBy =>
      $composableBuilder(column: $table.invitedBy, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get invitationCode => $composableBuilder(
    column: $table.invitationCode,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<double> get totalTwoDBetAmount => $composableBuilder(
    column: $table.totalTwoDBetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalTwoDRewardAmount => $composableBuilder(
    column: $table.totalTwoDRewardAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalThreeDBetAmount => $composableBuilder(
    column: $table.totalThreeDBetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalThreeDRewardAmount => $composableBuilder(
    column: $table.totalThreeDRewardAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get threeDWinRate => $composableBuilder(
    column: $table.threeDWinRate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get agentId =>
      $composableBuilder(column: $table.agentId, builder: (column) => column);

  $$UserAccountTypesTableAnnotationComposer get userAccountTypeId {
    final $$UserAccountTypesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userAccountTypeId,
      referencedTable: $db.userAccountTypes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserAccountTypesTableAnnotationComposer(
            $db: $db,
            $table: $db.userAccountTypes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, $$UsersTableReferences),
          User,
          PrefetchHooks Function({bool userAccountTypeId})
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String?> invitedBy = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> invitationCode = const Value.absent(),
                Value<double> balance = const Value.absent(),
                Value<double> totalTwoDBetAmount = const Value.absent(),
                Value<double> totalTwoDRewardAmount = const Value.absent(),
                Value<double> twoDWinRate = const Value.absent(),
                Value<double> totalThreeDBetAmount = const Value.absent(),
                Value<double> totalThreeDRewardAmount = const Value.absent(),
                Value<double> threeDWinRate = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> agentId = const Value.absent(),
                Value<String?> userAccountTypeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                username: username,
                phoneNumber: phoneNumber,
                invitedBy: invitedBy,
                status: status,
                role: role,
                invitationCode: invitationCode,
                balance: balance,
                totalTwoDBetAmount: totalTwoDBetAmount,
                totalTwoDRewardAmount: totalTwoDRewardAmount,
                twoDWinRate: twoDWinRate,
                totalThreeDBetAmount: totalThreeDBetAmount,
                totalThreeDRewardAmount: totalThreeDRewardAmount,
                threeDWinRate: threeDWinRate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                agentId: agentId,
                userAccountTypeId: userAccountTypeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String username,
                required String phoneNumber,
                Value<String?> invitedBy = const Value.absent(),
                required String status,
                required String role,
                required String invitationCode,
                Value<double> balance = const Value.absent(),
                Value<double> totalTwoDBetAmount = const Value.absent(),
                Value<double> totalTwoDRewardAmount = const Value.absent(),
                Value<double> twoDWinRate = const Value.absent(),
                Value<double> totalThreeDBetAmount = const Value.absent(),
                Value<double> totalThreeDRewardAmount = const Value.absent(),
                Value<double> threeDWinRate = const Value.absent(),
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> agentId = const Value.absent(),
                Value<String?> userAccountTypeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                username: username,
                phoneNumber: phoneNumber,
                invitedBy: invitedBy,
                status: status,
                role: role,
                invitationCode: invitationCode,
                balance: balance,
                totalTwoDBetAmount: totalTwoDBetAmount,
                totalTwoDRewardAmount: totalTwoDRewardAmount,
                twoDWinRate: twoDWinRate,
                totalThreeDBetAmount: totalThreeDBetAmount,
                totalThreeDRewardAmount: totalThreeDRewardAmount,
                threeDWinRate: threeDWinRate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                agentId: agentId,
                userAccountTypeId: userAccountTypeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$UsersTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({userAccountTypeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userAccountTypeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.userAccountTypeId,
                                referencedTable: $$UsersTableReferences
                                    ._userAccountTypeIdTable(db),
                                referencedColumn: $$UsersTableReferences
                                    ._userAccountTypeIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, $$UsersTableReferences),
      User,
      PrefetchHooks Function({bool userAccountTypeId})
    >;
typedef $$SessionTableCreateCompanionBuilder =
    SessionCompanion Function({
      Value<int> id,
      required String betTime,
      required String betTimeStr,
      required String betDate,
      required String closTime,
      required String nextSessionDate,
      required String status,
      Value<String?> luckyNumber,
      Value<String?> set,
      Value<String?> value,
      Value<String?> modern,
      Value<String?> internet,
      Value<String?> threeDDisplayNumber,
    });
typedef $$SessionTableUpdateCompanionBuilder =
    SessionCompanion Function({
      Value<int> id,
      Value<String> betTime,
      Value<String> betTimeStr,
      Value<String> betDate,
      Value<String> closTime,
      Value<String> nextSessionDate,
      Value<String> status,
      Value<String?> luckyNumber,
      Value<String?> set,
      Value<String?> value,
      Value<String?> modern,
      Value<String?> internet,
      Value<String?> threeDDisplayNumber,
    });

class $$SessionTableFilterComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betTimeStr => $composableBuilder(
    column: $table.betTimeStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get closTime => $composableBuilder(
    column: $table.closTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextSessionDate => $composableBuilder(
    column: $table.nextSessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get set => $composableBuilder(
    column: $table.set,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modern => $composableBuilder(
    column: $table.modern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get internet => $composableBuilder(
    column: $table.internet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get threeDDisplayNumber => $composableBuilder(
    column: $table.threeDDisplayNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTimeStr => $composableBuilder(
    column: $table.betTimeStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get closTime => $composableBuilder(
    column: $table.closTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextSessionDate => $composableBuilder(
    column: $table.nextSessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get set => $composableBuilder(
    column: $table.set,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modern => $composableBuilder(
    column: $table.modern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get internet => $composableBuilder(
    column: $table.internet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get threeDDisplayNumber => $composableBuilder(
    column: $table.threeDDisplayNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionTable> {
  $$SessionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get betTime =>
      $composableBuilder(column: $table.betTime, builder: (column) => column);

  GeneratedColumn<String> get betTimeStr => $composableBuilder(
    column: $table.betTimeStr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  GeneratedColumn<String> get closTime =>
      $composableBuilder(column: $table.closTime, builder: (column) => column);

  GeneratedColumn<String> get nextSessionDate => $composableBuilder(
    column: $table.nextSessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get set =>
      $composableBuilder(column: $table.set, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get modern =>
      $composableBuilder(column: $table.modern, builder: (column) => column);

  GeneratedColumn<String> get internet =>
      $composableBuilder(column: $table.internet, builder: (column) => column);

  GeneratedColumn<String> get threeDDisplayNumber => $composableBuilder(
    column: $table.threeDDisplayNumber,
    builder: (column) => column,
  );
}

class $$SessionTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionTable,
          SessionData,
          $$SessionTableFilterComposer,
          $$SessionTableOrderingComposer,
          $$SessionTableAnnotationComposer,
          $$SessionTableCreateCompanionBuilder,
          $$SessionTableUpdateCompanionBuilder,
          (
            SessionData,
            BaseReferences<_$AppDatabase, $SessionTable, SessionData>,
          ),
          SessionData,
          PrefetchHooks Function()
        > {
  $$SessionTableTableManager(_$AppDatabase db, $SessionTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> betTime = const Value.absent(),
                Value<String> betTimeStr = const Value.absent(),
                Value<String> betDate = const Value.absent(),
                Value<String> closTime = const Value.absent(),
                Value<String> nextSessionDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> luckyNumber = const Value.absent(),
                Value<String?> set = const Value.absent(),
                Value<String?> value = const Value.absent(),
                Value<String?> modern = const Value.absent(),
                Value<String?> internet = const Value.absent(),
                Value<String?> threeDDisplayNumber = const Value.absent(),
              }) => SessionCompanion(
                id: id,
                betTime: betTime,
                betTimeStr: betTimeStr,
                betDate: betDate,
                closTime: closTime,
                nextSessionDate: nextSessionDate,
                status: status,
                luckyNumber: luckyNumber,
                set: set,
                value: value,
                modern: modern,
                internet: internet,
                threeDDisplayNumber: threeDDisplayNumber,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String betTime,
                required String betTimeStr,
                required String betDate,
                required String closTime,
                required String nextSessionDate,
                required String status,
                Value<String?> luckyNumber = const Value.absent(),
                Value<String?> set = const Value.absent(),
                Value<String?> value = const Value.absent(),
                Value<String?> modern = const Value.absent(),
                Value<String?> internet = const Value.absent(),
                Value<String?> threeDDisplayNumber = const Value.absent(),
              }) => SessionCompanion.insert(
                id: id,
                betTime: betTime,
                betTimeStr: betTimeStr,
                betDate: betDate,
                closTime: closTime,
                nextSessionDate: nextSessionDate,
                status: status,
                luckyNumber: luckyNumber,
                set: set,
                value: value,
                modern: modern,
                internet: internet,
                threeDDisplayNumber: threeDDisplayNumber,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionTable,
      SessionData,
      $$SessionTableFilterComposer,
      $$SessionTableOrderingComposer,
      $$SessionTableAnnotationComposer,
      $$SessionTableCreateCompanionBuilder,
      $$SessionTableUpdateCompanionBuilder,
      (SessionData, BaseReferences<_$AppDatabase, $SessionTable, SessionData>),
      SessionData,
      PrefetchHooks Function()
    >;
typedef $$BannersTableCreateCompanionBuilder =
    BannersCompanion Function({
      Value<int> id,
      required String imgUrl,
      required String link,
      Value<String?> content,
      Value<int> priority,
    });
typedef $$BannersTableUpdateCompanionBuilder =
    BannersCompanion Function({
      Value<int> id,
      Value<String> imgUrl,
      Value<String> link,
      Value<String?> content,
      Value<int> priority,
    });

class $$BannersTableFilterComposer
    extends Composer<_$AppDatabase, $BannersTable> {
  $$BannersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BannersTableOrderingComposer
    extends Composer<_$AppDatabase, $BannersTable> {
  $$BannersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BannersTableAnnotationComposer
    extends Composer<_$AppDatabase, $BannersTable> {
  $$BannersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get imgUrl =>
      $composableBuilder(column: $table.imgUrl, builder: (column) => column);

  GeneratedColumn<String> get link =>
      $composableBuilder(column: $table.link, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);
}

class $$BannersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BannersTable,
          Banner,
          $$BannersTableFilterComposer,
          $$BannersTableOrderingComposer,
          $$BannersTableAnnotationComposer,
          $$BannersTableCreateCompanionBuilder,
          $$BannersTableUpdateCompanionBuilder,
          (Banner, BaseReferences<_$AppDatabase, $BannersTable, Banner>),
          Banner,
          PrefetchHooks Function()
        > {
  $$BannersTableTableManager(_$AppDatabase db, $BannersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BannersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BannersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BannersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> imgUrl = const Value.absent(),
                Value<String> link = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<int> priority = const Value.absent(),
              }) => BannersCompanion(
                id: id,
                imgUrl: imgUrl,
                link: link,
                content: content,
                priority: priority,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String imgUrl,
                required String link,
                Value<String?> content = const Value.absent(),
                Value<int> priority = const Value.absent(),
              }) => BannersCompanion.insert(
                id: id,
                imgUrl: imgUrl,
                link: link,
                content: content,
                priority: priority,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BannersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BannersTable,
      Banner,
      $$BannersTableFilterComposer,
      $$BannersTableOrderingComposer,
      $$BannersTableAnnotationComposer,
      $$BannersTableCreateCompanionBuilder,
      $$BannersTableUpdateCompanionBuilder,
      (Banner, BaseReferences<_$AppDatabase, $BannersTable, Banner>),
      Banner,
      PrefetchHooks Function()
    >;
typedef $$ThreedNumbersTableCreateCompanionBuilder =
    ThreedNumbersCompanion Function({
      Value<int> id,
      required String betDate,
      required String number,
      required double totalBetAmount,
      required double permittedAmount,
      required BetNumberStatus status,
      required String betTime,
    });
typedef $$ThreedNumbersTableUpdateCompanionBuilder =
    ThreedNumbersCompanion Function({
      Value<int> id,
      Value<String> betDate,
      Value<String> number,
      Value<double> totalBetAmount,
      Value<double> permittedAmount,
      Value<BetNumberStatus> status,
      Value<String> betTime,
    });

class $$ThreedNumbersTableFilterComposer
    extends Composer<_$AppDatabase, $ThreedNumbersTable> {
  $$ThreedNumbersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalBetAmount => $composableBuilder(
    column: $table.totalBetAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get permittedAmount => $composableBuilder(
    column: $table.permittedAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BetNumberStatus, BetNumberStatus, int>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ThreedNumbersTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreedNumbersTable> {
  $$ThreedNumbersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalBetAmount => $composableBuilder(
    column: $table.totalBetAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get permittedAmount => $composableBuilder(
    column: $table.permittedAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ThreedNumbersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreedNumbersTable> {
  $$ThreedNumbersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<double> get totalBetAmount => $composableBuilder(
    column: $table.totalBetAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get permittedAmount => $composableBuilder(
    column: $table.permittedAmount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BetNumberStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get betTime =>
      $composableBuilder(column: $table.betTime, builder: (column) => column);
}

class $$ThreedNumbersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThreedNumbersTable,
          ThreedNumber,
          $$ThreedNumbersTableFilterComposer,
          $$ThreedNumbersTableOrderingComposer,
          $$ThreedNumbersTableAnnotationComposer,
          $$ThreedNumbersTableCreateCompanionBuilder,
          $$ThreedNumbersTableUpdateCompanionBuilder,
          (
            ThreedNumber,
            BaseReferences<_$AppDatabase, $ThreedNumbersTable, ThreedNumber>,
          ),
          ThreedNumber,
          PrefetchHooks Function()
        > {
  $$ThreedNumbersTableTableManager(_$AppDatabase db, $ThreedNumbersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreedNumbersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThreedNumbersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThreedNumbersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> betDate = const Value.absent(),
                Value<String> number = const Value.absent(),
                Value<double> totalBetAmount = const Value.absent(),
                Value<double> permittedAmount = const Value.absent(),
                Value<BetNumberStatus> status = const Value.absent(),
                Value<String> betTime = const Value.absent(),
              }) => ThreedNumbersCompanion(
                id: id,
                betDate: betDate,
                number: number,
                totalBetAmount: totalBetAmount,
                permittedAmount: permittedAmount,
                status: status,
                betTime: betTime,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String betDate,
                required String number,
                required double totalBetAmount,
                required double permittedAmount,
                required BetNumberStatus status,
                required String betTime,
              }) => ThreedNumbersCompanion.insert(
                id: id,
                betDate: betDate,
                number: number,
                totalBetAmount: totalBetAmount,
                permittedAmount: permittedAmount,
                status: status,
                betTime: betTime,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ThreedNumbersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThreedNumbersTable,
      ThreedNumber,
      $$ThreedNumbersTableFilterComposer,
      $$ThreedNumbersTableOrderingComposer,
      $$ThreedNumbersTableAnnotationComposer,
      $$ThreedNumbersTableCreateCompanionBuilder,
      $$ThreedNumbersTableUpdateCompanionBuilder,
      (
        ThreedNumber,
        BaseReferences<_$AppDatabase, $ThreedNumbersTable, ThreedNumber>,
      ),
      ThreedNumber,
      PrefetchHooks Function()
    >;
typedef $$AppConfigTableCreateCompanionBuilder =
    AppConfigCompanion Function({
      Value<int> id,
      Value<String?> viber,
      Value<String?> telegram,
      Value<String?> howToVideo,
      Value<String?> howToPlay,
      Value<String?> cashInVideo,
      Value<String?> cashOutVideo,
      Value<String?> serviceTime,
      Value<String?> cashInSuccessMessage,
      Value<String?> cashOutSuccessMessage,
      Value<String?> termsAndCondition,
      Value<String?> privacyPolicy,
      Value<String?> accountDeletion,
      Value<String?> appUrl,
      Value<String?> playStoreUrl,
      Value<bool> displayWinner,
      Value<int> depositMinAmount,
      Value<int> depositMaxAmount,
      Value<int> withdrawMinAmount,
      Value<int> withdrawMaxAmount,
    });
typedef $$AppConfigTableUpdateCompanionBuilder =
    AppConfigCompanion Function({
      Value<int> id,
      Value<String?> viber,
      Value<String?> telegram,
      Value<String?> howToVideo,
      Value<String?> howToPlay,
      Value<String?> cashInVideo,
      Value<String?> cashOutVideo,
      Value<String?> serviceTime,
      Value<String?> cashInSuccessMessage,
      Value<String?> cashOutSuccessMessage,
      Value<String?> termsAndCondition,
      Value<String?> privacyPolicy,
      Value<String?> accountDeletion,
      Value<String?> appUrl,
      Value<String?> playStoreUrl,
      Value<bool> displayWinner,
      Value<int> depositMinAmount,
      Value<int> depositMaxAmount,
      Value<int> withdrawMinAmount,
      Value<int> withdrawMaxAmount,
    });

class $$AppConfigTableFilterComposer
    extends Composer<_$AppDatabase, $AppConfigTable> {
  $$AppConfigTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get viber => $composableBuilder(
    column: $table.viber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telegram => $composableBuilder(
    column: $table.telegram,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get howToVideo => $composableBuilder(
    column: $table.howToVideo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get howToPlay => $composableBuilder(
    column: $table.howToPlay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cashInVideo => $composableBuilder(
    column: $table.cashInVideo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cashOutVideo => $composableBuilder(
    column: $table.cashOutVideo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceTime => $composableBuilder(
    column: $table.serviceTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cashInSuccessMessage => $composableBuilder(
    column: $table.cashInSuccessMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cashOutSuccessMessage => $composableBuilder(
    column: $table.cashOutSuccessMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get termsAndCondition => $composableBuilder(
    column: $table.termsAndCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get privacyPolicy => $composableBuilder(
    column: $table.privacyPolicy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountDeletion => $composableBuilder(
    column: $table.accountDeletion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get appUrl => $composableBuilder(
    column: $table.appUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get playStoreUrl => $composableBuilder(
    column: $table.playStoreUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get displayWinner => $composableBuilder(
    column: $table.displayWinner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depositMinAmount => $composableBuilder(
    column: $table.depositMinAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depositMaxAmount => $composableBuilder(
    column: $table.depositMaxAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withdrawMinAmount => $composableBuilder(
    column: $table.withdrawMinAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withdrawMaxAmount => $composableBuilder(
    column: $table.withdrawMaxAmount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppConfigTableOrderingComposer
    extends Composer<_$AppDatabase, $AppConfigTable> {
  $$AppConfigTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viber => $composableBuilder(
    column: $table.viber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telegram => $composableBuilder(
    column: $table.telegram,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get howToVideo => $composableBuilder(
    column: $table.howToVideo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get howToPlay => $composableBuilder(
    column: $table.howToPlay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cashInVideo => $composableBuilder(
    column: $table.cashInVideo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cashOutVideo => $composableBuilder(
    column: $table.cashOutVideo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceTime => $composableBuilder(
    column: $table.serviceTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cashInSuccessMessage => $composableBuilder(
    column: $table.cashInSuccessMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cashOutSuccessMessage => $composableBuilder(
    column: $table.cashOutSuccessMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get termsAndCondition => $composableBuilder(
    column: $table.termsAndCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get privacyPolicy => $composableBuilder(
    column: $table.privacyPolicy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountDeletion => $composableBuilder(
    column: $table.accountDeletion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get appUrl => $composableBuilder(
    column: $table.appUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get playStoreUrl => $composableBuilder(
    column: $table.playStoreUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get displayWinner => $composableBuilder(
    column: $table.displayWinner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depositMinAmount => $composableBuilder(
    column: $table.depositMinAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depositMaxAmount => $composableBuilder(
    column: $table.depositMaxAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withdrawMinAmount => $composableBuilder(
    column: $table.withdrawMinAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withdrawMaxAmount => $composableBuilder(
    column: $table.withdrawMaxAmount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppConfigTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppConfigTable> {
  $$AppConfigTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get viber =>
      $composableBuilder(column: $table.viber, builder: (column) => column);

  GeneratedColumn<String> get telegram =>
      $composableBuilder(column: $table.telegram, builder: (column) => column);

  GeneratedColumn<String> get howToVideo => $composableBuilder(
    column: $table.howToVideo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get howToPlay =>
      $composableBuilder(column: $table.howToPlay, builder: (column) => column);

  GeneratedColumn<String> get cashInVideo => $composableBuilder(
    column: $table.cashInVideo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cashOutVideo => $composableBuilder(
    column: $table.cashOutVideo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serviceTime => $composableBuilder(
    column: $table.serviceTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cashInSuccessMessage => $composableBuilder(
    column: $table.cashInSuccessMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cashOutSuccessMessage => $composableBuilder(
    column: $table.cashOutSuccessMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get termsAndCondition => $composableBuilder(
    column: $table.termsAndCondition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get privacyPolicy => $composableBuilder(
    column: $table.privacyPolicy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountDeletion => $composableBuilder(
    column: $table.accountDeletion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get appUrl =>
      $composableBuilder(column: $table.appUrl, builder: (column) => column);

  GeneratedColumn<String> get playStoreUrl => $composableBuilder(
    column: $table.playStoreUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get displayWinner => $composableBuilder(
    column: $table.displayWinner,
    builder: (column) => column,
  );

  GeneratedColumn<int> get depositMinAmount => $composableBuilder(
    column: $table.depositMinAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get depositMaxAmount => $composableBuilder(
    column: $table.depositMaxAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get withdrawMinAmount => $composableBuilder(
    column: $table.withdrawMinAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get withdrawMaxAmount => $composableBuilder(
    column: $table.withdrawMaxAmount,
    builder: (column) => column,
  );
}

class $$AppConfigTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppConfigTable,
          AppConfigData,
          $$AppConfigTableFilterComposer,
          $$AppConfigTableOrderingComposer,
          $$AppConfigTableAnnotationComposer,
          $$AppConfigTableCreateCompanionBuilder,
          $$AppConfigTableUpdateCompanionBuilder,
          (
            AppConfigData,
            BaseReferences<_$AppDatabase, $AppConfigTable, AppConfigData>,
          ),
          AppConfigData,
          PrefetchHooks Function()
        > {
  $$AppConfigTableTableManager(_$AppDatabase db, $AppConfigTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppConfigTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppConfigTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppConfigTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> viber = const Value.absent(),
                Value<String?> telegram = const Value.absent(),
                Value<String?> howToVideo = const Value.absent(),
                Value<String?> howToPlay = const Value.absent(),
                Value<String?> cashInVideo = const Value.absent(),
                Value<String?> cashOutVideo = const Value.absent(),
                Value<String?> serviceTime = const Value.absent(),
                Value<String?> cashInSuccessMessage = const Value.absent(),
                Value<String?> cashOutSuccessMessage = const Value.absent(),
                Value<String?> termsAndCondition = const Value.absent(),
                Value<String?> privacyPolicy = const Value.absent(),
                Value<String?> accountDeletion = const Value.absent(),
                Value<String?> appUrl = const Value.absent(),
                Value<String?> playStoreUrl = const Value.absent(),
                Value<bool> displayWinner = const Value.absent(),
                Value<int> depositMinAmount = const Value.absent(),
                Value<int> depositMaxAmount = const Value.absent(),
                Value<int> withdrawMinAmount = const Value.absent(),
                Value<int> withdrawMaxAmount = const Value.absent(),
              }) => AppConfigCompanion(
                id: id,
                viber: viber,
                telegram: telegram,
                howToVideo: howToVideo,
                howToPlay: howToPlay,
                cashInVideo: cashInVideo,
                cashOutVideo: cashOutVideo,
                serviceTime: serviceTime,
                cashInSuccessMessage: cashInSuccessMessage,
                cashOutSuccessMessage: cashOutSuccessMessage,
                termsAndCondition: termsAndCondition,
                privacyPolicy: privacyPolicy,
                accountDeletion: accountDeletion,
                appUrl: appUrl,
                playStoreUrl: playStoreUrl,
                displayWinner: displayWinner,
                depositMinAmount: depositMinAmount,
                depositMaxAmount: depositMaxAmount,
                withdrawMinAmount: withdrawMinAmount,
                withdrawMaxAmount: withdrawMaxAmount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> viber = const Value.absent(),
                Value<String?> telegram = const Value.absent(),
                Value<String?> howToVideo = const Value.absent(),
                Value<String?> howToPlay = const Value.absent(),
                Value<String?> cashInVideo = const Value.absent(),
                Value<String?> cashOutVideo = const Value.absent(),
                Value<String?> serviceTime = const Value.absent(),
                Value<String?> cashInSuccessMessage = const Value.absent(),
                Value<String?> cashOutSuccessMessage = const Value.absent(),
                Value<String?> termsAndCondition = const Value.absent(),
                Value<String?> privacyPolicy = const Value.absent(),
                Value<String?> accountDeletion = const Value.absent(),
                Value<String?> appUrl = const Value.absent(),
                Value<String?> playStoreUrl = const Value.absent(),
                Value<bool> displayWinner = const Value.absent(),
                Value<int> depositMinAmount = const Value.absent(),
                Value<int> depositMaxAmount = const Value.absent(),
                Value<int> withdrawMinAmount = const Value.absent(),
                Value<int> withdrawMaxAmount = const Value.absent(),
              }) => AppConfigCompanion.insert(
                id: id,
                viber: viber,
                telegram: telegram,
                howToVideo: howToVideo,
                howToPlay: howToPlay,
                cashInVideo: cashInVideo,
                cashOutVideo: cashOutVideo,
                serviceTime: serviceTime,
                cashInSuccessMessage: cashInSuccessMessage,
                cashOutSuccessMessage: cashOutSuccessMessage,
                termsAndCondition: termsAndCondition,
                privacyPolicy: privacyPolicy,
                accountDeletion: accountDeletion,
                appUrl: appUrl,
                playStoreUrl: playStoreUrl,
                displayWinner: displayWinner,
                depositMinAmount: depositMinAmount,
                depositMaxAmount: depositMaxAmount,
                withdrawMinAmount: withdrawMinAmount,
                withdrawMaxAmount: withdrawMaxAmount,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppConfigTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppConfigTable,
      AppConfigData,
      $$AppConfigTableFilterComposer,
      $$AppConfigTableOrderingComposer,
      $$AppConfigTableAnnotationComposer,
      $$AppConfigTableCreateCompanionBuilder,
      $$AppConfigTableUpdateCompanionBuilder,
      (
        AppConfigData,
        BaseReferences<_$AppDatabase, $AppConfigTable, AppConfigData>,
      ),
      AppConfigData,
      PrefetchHooks Function()
    >;
typedef $$ThreedOrdersTableCreateCompanionBuilder =
    ThreedOrdersCompanion Function({
      required String orderNumber,
      Value<String?> userId,
      Value<String?> username,
      Value<String?> phoneNumber,
      Value<String?> betDate,
      Value<String?> betTime,
      Value<String?> count,
      Value<double?> amount,
      Value<double?> winAmount,
      Value<String?> createdAt,
      Value<int> rowid,
    });
typedef $$ThreedOrdersTableUpdateCompanionBuilder =
    ThreedOrdersCompanion Function({
      Value<String> orderNumber,
      Value<String?> userId,
      Value<String?> username,
      Value<String?> phoneNumber,
      Value<String?> betDate,
      Value<String?> betTime,
      Value<String?> count,
      Value<double?> amount,
      Value<double?> winAmount,
      Value<String?> createdAt,
      Value<int> rowid,
    });

final class $$ThreedOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $ThreedOrdersTable, ThreedOrder> {
  $$ThreedOrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ThreedOrderedBetItemsTable,
    List<ThreedOrderedBetItem>
  >
  _threedOrderedBetItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.threedOrderedBetItems,
        aliasName: $_aliasNameGenerator(
          db.threedOrders.orderNumber,
          db.threedOrderedBetItems.orderNumber,
        ),
      );

  $$ThreedOrderedBetItemsTableProcessedTableManager
  get threedOrderedBetItemsRefs {
    final manager =
        $$ThreedOrderedBetItemsTableTableManager(
          $_db,
          $_db.threedOrderedBetItems,
        ).filter(
          (f) => f.orderNumber.orderNumber.sqlEquals(
            $_itemColumn<String>('order_number')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _threedOrderedBetItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ThreedOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $ThreedOrdersTable> {
  $$ThreedOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> threedOrderedBetItemsRefs(
    Expression<bool> Function($$ThreedOrderedBetItemsTableFilterComposer f) f,
  ) {
    final $$ThreedOrderedBetItemsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.orderNumber,
          referencedTable: $db.threedOrderedBetItems,
          getReferencedColumn: (t) => t.orderNumber,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ThreedOrderedBetItemsTableFilterComposer(
                $db: $db,
                $table: $db.threedOrderedBetItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ThreedOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreedOrdersTable> {
  $$ThreedOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ThreedOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreedOrdersTable> {
  $$ThreedOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  GeneratedColumn<String> get betTime =>
      $composableBuilder(column: $table.betTime, builder: (column) => column);

  GeneratedColumn<String> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<double> get winAmount =>
      $composableBuilder(column: $table.winAmount, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> threedOrderedBetItemsRefs<T extends Object>(
    Expression<T> Function($$ThreedOrderedBetItemsTableAnnotationComposer a) f,
  ) {
    final $$ThreedOrderedBetItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.orderNumber,
          referencedTable: $db.threedOrderedBetItems,
          getReferencedColumn: (t) => t.orderNumber,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ThreedOrderedBetItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.threedOrderedBetItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ThreedOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThreedOrdersTable,
          ThreedOrder,
          $$ThreedOrdersTableFilterComposer,
          $$ThreedOrdersTableOrderingComposer,
          $$ThreedOrdersTableAnnotationComposer,
          $$ThreedOrdersTableCreateCompanionBuilder,
          $$ThreedOrdersTableUpdateCompanionBuilder,
          (ThreedOrder, $$ThreedOrdersTableReferences),
          ThreedOrder,
          PrefetchHooks Function({bool threedOrderedBetItemsRefs})
        > {
  $$ThreedOrdersTableTableManager(_$AppDatabase db, $ThreedOrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreedOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThreedOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThreedOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> orderNumber = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> betDate = const Value.absent(),
                Value<String?> betTime = const Value.absent(),
                Value<String?> count = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ThreedOrdersCompanion(
                orderNumber: orderNumber,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                betDate: betDate,
                betTime: betTime,
                count: count,
                amount: amount,
                winAmount: winAmount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String orderNumber,
                Value<String?> userId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> betDate = const Value.absent(),
                Value<String?> betTime = const Value.absent(),
                Value<String?> count = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ThreedOrdersCompanion.insert(
                orderNumber: orderNumber,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                betDate: betDate,
                betTime: betTime,
                count: count,
                amount: amount,
                winAmount: winAmount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ThreedOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({threedOrderedBetItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (threedOrderedBetItemsRefs) db.threedOrderedBetItems,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (threedOrderedBetItemsRefs)
                    await $_getPrefetchedData<
                      ThreedOrder,
                      $ThreedOrdersTable,
                      ThreedOrderedBetItem
                    >(
                      currentTable: table,
                      referencedTable: $$ThreedOrdersTableReferences
                          ._threedOrderedBetItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ThreedOrdersTableReferences(
                            db,
                            table,
                            p0,
                          ).threedOrderedBetItemsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.orderNumber == item.orderNumber,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ThreedOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThreedOrdersTable,
      ThreedOrder,
      $$ThreedOrdersTableFilterComposer,
      $$ThreedOrdersTableOrderingComposer,
      $$ThreedOrdersTableAnnotationComposer,
      $$ThreedOrdersTableCreateCompanionBuilder,
      $$ThreedOrdersTableUpdateCompanionBuilder,
      (ThreedOrder, $$ThreedOrdersTableReferences),
      ThreedOrder,
      PrefetchHooks Function({bool threedOrderedBetItemsRefs})
    >;
typedef $$ThreedOrderedBetItemsTableCreateCompanionBuilder =
    ThreedOrderedBetItemsCompanion Function({
      Value<int> id,
      Value<String?> number,
      Value<double?> amount,
      Value<String?> status,
      Value<double?> winAmount,
      required String orderNumber,
    });
typedef $$ThreedOrderedBetItemsTableUpdateCompanionBuilder =
    ThreedOrderedBetItemsCompanion Function({
      Value<int> id,
      Value<String?> number,
      Value<double?> amount,
      Value<String?> status,
      Value<double?> winAmount,
      Value<String> orderNumber,
    });

final class $$ThreedOrderedBetItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ThreedOrderedBetItemsTable,
          ThreedOrderedBetItem
        > {
  $$ThreedOrderedBetItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ThreedOrdersTable _orderNumberTable(_$AppDatabase db) =>
      db.threedOrders.createAlias(
        $_aliasNameGenerator(
          db.threedOrderedBetItems.orderNumber,
          db.threedOrders.orderNumber,
        ),
      );

  $$ThreedOrdersTableProcessedTableManager get orderNumber {
    final $_column = $_itemColumn<String>('order_number')!;

    final manager = $$ThreedOrdersTableTableManager(
      $_db,
      $_db.threedOrders,
    ).filter((f) => f.orderNumber.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderNumberTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ThreedOrderedBetItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ThreedOrderedBetItemsTable> {
  $$ThreedOrderedBetItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$ThreedOrdersTableFilterComposer get orderNumber {
    final $$ThreedOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.threedOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThreedOrdersTableFilterComposer(
            $db: $db,
            $table: $db.threedOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThreedOrderedBetItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreedOrderedBetItemsTable> {
  $$ThreedOrderedBetItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$ThreedOrdersTableOrderingComposer get orderNumber {
    final $$ThreedOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.threedOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThreedOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.threedOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThreedOrderedBetItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreedOrderedBetItemsTable> {
  $$ThreedOrderedBetItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get winAmount =>
      $composableBuilder(column: $table.winAmount, builder: (column) => column);

  $$ThreedOrdersTableAnnotationComposer get orderNumber {
    final $$ThreedOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.threedOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThreedOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.threedOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThreedOrderedBetItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThreedOrderedBetItemsTable,
          ThreedOrderedBetItem,
          $$ThreedOrderedBetItemsTableFilterComposer,
          $$ThreedOrderedBetItemsTableOrderingComposer,
          $$ThreedOrderedBetItemsTableAnnotationComposer,
          $$ThreedOrderedBetItemsTableCreateCompanionBuilder,
          $$ThreedOrderedBetItemsTableUpdateCompanionBuilder,
          (ThreedOrderedBetItem, $$ThreedOrderedBetItemsTableReferences),
          ThreedOrderedBetItem,
          PrefetchHooks Function({bool orderNumber})
        > {
  $$ThreedOrderedBetItemsTableTableManager(
    _$AppDatabase db,
    $ThreedOrderedBetItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreedOrderedBetItemsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ThreedOrderedBetItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ThreedOrderedBetItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String> orderNumber = const Value.absent(),
              }) => ThreedOrderedBetItemsCompanion(
                id: id,
                number: number,
                amount: amount,
                status: status,
                winAmount: winAmount,
                orderNumber: orderNumber,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                required String orderNumber,
              }) => ThreedOrderedBetItemsCompanion.insert(
                id: id,
                number: number,
                amount: amount,
                status: status,
                winAmount: winAmount,
                orderNumber: orderNumber,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ThreedOrderedBetItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderNumber = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orderNumber) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderNumber,
                                referencedTable:
                                    $$ThreedOrderedBetItemsTableReferences
                                        ._orderNumberTable(db),
                                referencedColumn:
                                    $$ThreedOrderedBetItemsTableReferences
                                        ._orderNumberTable(db)
                                        .orderNumber,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ThreedOrderedBetItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThreedOrderedBetItemsTable,
      ThreedOrderedBetItem,
      $$ThreedOrderedBetItemsTableFilterComposer,
      $$ThreedOrderedBetItemsTableOrderingComposer,
      $$ThreedOrderedBetItemsTableAnnotationComposer,
      $$ThreedOrderedBetItemsTableCreateCompanionBuilder,
      $$ThreedOrderedBetItemsTableUpdateCompanionBuilder,
      (ThreedOrderedBetItem, $$ThreedOrderedBetItemsTableReferences),
      ThreedOrderedBetItem,
      PrefetchHooks Function({bool orderNumber})
    >;
typedef $$TwodOrdersTableCreateCompanionBuilder =
    TwodOrdersCompanion Function({
      required String orderNumber,
      Value<String?> userId,
      Value<String?> username,
      Value<String?> phoneNumber,
      Value<String?> betDate,
      Value<String?> betTime,
      Value<String?> count,
      Value<double?> amount,
      Value<double?> winAmount,
      Value<String?> createdAt,
      Value<int> rowid,
    });
typedef $$TwodOrdersTableUpdateCompanionBuilder =
    TwodOrdersCompanion Function({
      Value<String> orderNumber,
      Value<String?> userId,
      Value<String?> username,
      Value<String?> phoneNumber,
      Value<String?> betDate,
      Value<String?> betTime,
      Value<String?> count,
      Value<double?> amount,
      Value<double?> winAmount,
      Value<String?> createdAt,
      Value<int> rowid,
    });

final class $$TwodOrdersTableReferences
    extends BaseReferences<_$AppDatabase, $TwodOrdersTable, TwodOrder> {
  $$TwodOrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TwodOrderedBetItemsTable,
    List<TwodOrderedBetItem>
  >
  _twodOrderedBetItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.twodOrderedBetItems,
        aliasName: $_aliasNameGenerator(
          db.twodOrders.orderNumber,
          db.twodOrderedBetItems.orderNumber,
        ),
      );

  $$TwodOrderedBetItemsTableProcessedTableManager get twodOrderedBetItemsRefs {
    final manager =
        $$TwodOrderedBetItemsTableTableManager(
          $_db,
          $_db.twodOrderedBetItems,
        ).filter(
          (f) => f.orderNumber.orderNumber.sqlEquals(
            $_itemColumn<String>('order_number')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _twodOrderedBetItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TwodOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $TwodOrdersTable> {
  $$TwodOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> twodOrderedBetItemsRefs(
    Expression<bool> Function($$TwodOrderedBetItemsTableFilterComposer f) f,
  ) {
    final $$TwodOrderedBetItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.twodOrderedBetItems,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodOrderedBetItemsTableFilterComposer(
            $db: $db,
            $table: $db.twodOrderedBetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TwodOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $TwodOrdersTable> {
  $$TwodOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TwodOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TwodOrdersTable> {
  $$TwodOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get orderNumber => $composableBuilder(
    column: $table.orderNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  GeneratedColumn<String> get betTime =>
      $composableBuilder(column: $table.betTime, builder: (column) => column);

  GeneratedColumn<String> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<double> get winAmount =>
      $composableBuilder(column: $table.winAmount, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> twodOrderedBetItemsRefs<T extends Object>(
    Expression<T> Function($$TwodOrderedBetItemsTableAnnotationComposer a) f,
  ) {
    final $$TwodOrderedBetItemsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.orderNumber,
          referencedTable: $db.twodOrderedBetItems,
          getReferencedColumn: (t) => t.orderNumber,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TwodOrderedBetItemsTableAnnotationComposer(
                $db: $db,
                $table: $db.twodOrderedBetItems,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TwodOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TwodOrdersTable,
          TwodOrder,
          $$TwodOrdersTableFilterComposer,
          $$TwodOrdersTableOrderingComposer,
          $$TwodOrdersTableAnnotationComposer,
          $$TwodOrdersTableCreateCompanionBuilder,
          $$TwodOrdersTableUpdateCompanionBuilder,
          (TwodOrder, $$TwodOrdersTableReferences),
          TwodOrder,
          PrefetchHooks Function({bool twodOrderedBetItemsRefs})
        > {
  $$TwodOrdersTableTableManager(_$AppDatabase db, $TwodOrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TwodOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TwodOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TwodOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> orderNumber = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> betDate = const Value.absent(),
                Value<String?> betTime = const Value.absent(),
                Value<String?> count = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TwodOrdersCompanion(
                orderNumber: orderNumber,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                betDate: betDate,
                betTime: betTime,
                count: count,
                amount: amount,
                winAmount: winAmount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String orderNumber,
                Value<String?> userId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> betDate = const Value.absent(),
                Value<String?> betTime = const Value.absent(),
                Value<String?> count = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TwodOrdersCompanion.insert(
                orderNumber: orderNumber,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                betDate: betDate,
                betTime: betTime,
                count: count,
                amount: amount,
                winAmount: winAmount,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TwodOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({twodOrderedBetItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (twodOrderedBetItemsRefs) db.twodOrderedBetItems,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (twodOrderedBetItemsRefs)
                    await $_getPrefetchedData<
                      TwodOrder,
                      $TwodOrdersTable,
                      TwodOrderedBetItem
                    >(
                      currentTable: table,
                      referencedTable: $$TwodOrdersTableReferences
                          ._twodOrderedBetItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TwodOrdersTableReferences(
                            db,
                            table,
                            p0,
                          ).twodOrderedBetItemsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.orderNumber == item.orderNumber,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TwodOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TwodOrdersTable,
      TwodOrder,
      $$TwodOrdersTableFilterComposer,
      $$TwodOrdersTableOrderingComposer,
      $$TwodOrdersTableAnnotationComposer,
      $$TwodOrdersTableCreateCompanionBuilder,
      $$TwodOrdersTableUpdateCompanionBuilder,
      (TwodOrder, $$TwodOrdersTableReferences),
      TwodOrder,
      PrefetchHooks Function({bool twodOrderedBetItemsRefs})
    >;
typedef $$TwodOrderedBetItemsTableCreateCompanionBuilder =
    TwodOrderedBetItemsCompanion Function({
      Value<int> id,
      Value<String?> number,
      Value<double?> amount,
      Value<String?> status,
      Value<double?> winAmount,
      required String orderNumber,
    });
typedef $$TwodOrderedBetItemsTableUpdateCompanionBuilder =
    TwodOrderedBetItemsCompanion Function({
      Value<int> id,
      Value<String?> number,
      Value<double?> amount,
      Value<String?> status,
      Value<double?> winAmount,
      Value<String> orderNumber,
    });

final class $$TwodOrderedBetItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TwodOrderedBetItemsTable,
          TwodOrderedBetItem
        > {
  $$TwodOrderedBetItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TwodOrdersTable _orderNumberTable(_$AppDatabase db) =>
      db.twodOrders.createAlias(
        $_aliasNameGenerator(
          db.twodOrderedBetItems.orderNumber,
          db.twodOrders.orderNumber,
        ),
      );

  $$TwodOrdersTableProcessedTableManager get orderNumber {
    final $_column = $_itemColumn<String>('order_number')!;

    final manager = $$TwodOrdersTableTableManager(
      $_db,
      $_db.twodOrders,
    ).filter((f) => f.orderNumber.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderNumberTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TwodOrderedBetItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TwodOrderedBetItemsTable> {
  $$TwodOrderedBetItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnFilters(column),
  );

  $$TwodOrdersTableFilterComposer get orderNumber {
    final $$TwodOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.twodOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodOrdersTableFilterComposer(
            $db: $db,
            $table: $db.twodOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodOrderedBetItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TwodOrderedBetItemsTable> {
  $$TwodOrderedBetItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get winAmount => $composableBuilder(
    column: $table.winAmount,
    builder: (column) => ColumnOrderings(column),
  );

  $$TwodOrdersTableOrderingComposer get orderNumber {
    final $$TwodOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.twodOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.twodOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodOrderedBetItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TwodOrderedBetItemsTable> {
  $$TwodOrderedBetItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get winAmount =>
      $composableBuilder(column: $table.winAmount, builder: (column) => column);

  $$TwodOrdersTableAnnotationComposer get orderNumber {
    final $$TwodOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderNumber,
      referencedTable: $db.twodOrders,
      getReferencedColumn: (t) => t.orderNumber,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.twodOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodOrderedBetItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TwodOrderedBetItemsTable,
          TwodOrderedBetItem,
          $$TwodOrderedBetItemsTableFilterComposer,
          $$TwodOrderedBetItemsTableOrderingComposer,
          $$TwodOrderedBetItemsTableAnnotationComposer,
          $$TwodOrderedBetItemsTableCreateCompanionBuilder,
          $$TwodOrderedBetItemsTableUpdateCompanionBuilder,
          (TwodOrderedBetItem, $$TwodOrderedBetItemsTableReferences),
          TwodOrderedBetItem,
          PrefetchHooks Function({bool orderNumber})
        > {
  $$TwodOrderedBetItemsTableTableManager(
    _$AppDatabase db,
    $TwodOrderedBetItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TwodOrderedBetItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TwodOrderedBetItemsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TwodOrderedBetItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                Value<String> orderNumber = const Value.absent(),
              }) => TwodOrderedBetItemsCompanion(
                id: id,
                number: number,
                amount: amount,
                status: status,
                winAmount: winAmount,
                orderNumber: orderNumber,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> number = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<double?> winAmount = const Value.absent(),
                required String orderNumber,
              }) => TwodOrderedBetItemsCompanion.insert(
                id: id,
                number: number,
                amount: amount,
                status: status,
                winAmount: winAmount,
                orderNumber: orderNumber,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TwodOrderedBetItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderNumber = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orderNumber) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.orderNumber,
                                referencedTable:
                                    $$TwodOrderedBetItemsTableReferences
                                        ._orderNumberTable(db),
                                referencedColumn:
                                    $$TwodOrderedBetItemsTableReferences
                                        ._orderNumberTable(db)
                                        .orderNumber,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TwodOrderedBetItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TwodOrderedBetItemsTable,
      TwodOrderedBetItem,
      $$TwodOrderedBetItemsTableFilterComposer,
      $$TwodOrderedBetItemsTableOrderingComposer,
      $$TwodOrderedBetItemsTableAnnotationComposer,
      $$TwodOrderedBetItemsTableCreateCompanionBuilder,
      $$TwodOrderedBetItemsTableUpdateCompanionBuilder,
      (TwodOrderedBetItem, $$TwodOrderedBetItemsTableReferences),
      TwodOrderedBetItem,
      PrefetchHooks Function({bool orderNumber})
    >;
typedef $$PaymentMethodsTableCreateCompanionBuilder =
    PaymentMethodsCompanion Function({
      Value<int> id,
      required int version,
      required DateTime createdAt,
      required DateTime updatedAt,
      required String createdBy,
      required String updatedBy,
      required String paymentName,
      required String imgUrl,
      required String paymentType,
      required String agentId,
      required String status,
    });
typedef $$PaymentMethodsTableUpdateCompanionBuilder =
    PaymentMethodsCompanion Function({
      Value<int> id,
      Value<int> version,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> createdBy,
      Value<String> updatedBy,
      Value<String> paymentName,
      Value<String> imgUrl,
      Value<String> paymentType,
      Value<String> agentId,
      Value<String> status,
    });

class $$PaymentMethodsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaymentMethodsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentMethodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentMethodsTable> {
  $$PaymentMethodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imgUrl =>
      $composableBuilder(column: $table.imgUrl, builder: (column) => column);

  GeneratedColumn<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get agentId =>
      $composableBuilder(column: $table.agentId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$PaymentMethodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentMethodsTable,
          PaymentMethod,
          $$PaymentMethodsTableFilterComposer,
          $$PaymentMethodsTableOrderingComposer,
          $$PaymentMethodsTableAnnotationComposer,
          $$PaymentMethodsTableCreateCompanionBuilder,
          $$PaymentMethodsTableUpdateCompanionBuilder,
          (
            PaymentMethod,
            BaseReferences<_$AppDatabase, $PaymentMethodsTable, PaymentMethod>,
          ),
          PaymentMethod,
          PrefetchHooks Function()
        > {
  $$PaymentMethodsTableTableManager(
    _$AppDatabase db,
    $PaymentMethodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentMethodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentMethodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentMethodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> createdBy = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<String> paymentName = const Value.absent(),
                Value<String> imgUrl = const Value.absent(),
                Value<String> paymentType = const Value.absent(),
                Value<String> agentId = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => PaymentMethodsCompanion(
                id: id,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                paymentName: paymentName,
                imgUrl: imgUrl,
                paymentType: paymentType,
                agentId: agentId,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int version,
                required DateTime createdAt,
                required DateTime updatedAt,
                required String createdBy,
                required String updatedBy,
                required String paymentName,
                required String imgUrl,
                required String paymentType,
                required String agentId,
                required String status,
              }) => PaymentMethodsCompanion.insert(
                id: id,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                paymentName: paymentName,
                imgUrl: imgUrl,
                paymentType: paymentType,
                agentId: agentId,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaymentMethodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentMethodsTable,
      PaymentMethod,
      $$PaymentMethodsTableFilterComposer,
      $$PaymentMethodsTableOrderingComposer,
      $$PaymentMethodsTableAnnotationComposer,
      $$PaymentMethodsTableCreateCompanionBuilder,
      $$PaymentMethodsTableUpdateCompanionBuilder,
      (
        PaymentMethod,
        BaseReferences<_$AppDatabase, $PaymentMethodsTable, PaymentMethod>,
      ),
      PaymentMethod,
      PrefetchHooks Function()
    >;
typedef $$PaymentAccountsTableCreateCompanionBuilder =
    PaymentAccountsCompanion Function({
      Value<int> id,
      required String paymentName,
      required String imgUrl,
      required String paymentNumber,
      required String paymentAdminName,
      required String paymentType,
      required String status,
    });
typedef $$PaymentAccountsTableUpdateCompanionBuilder =
    PaymentAccountsCompanion Function({
      Value<int> id,
      Value<String> paymentName,
      Value<String> imgUrl,
      Value<String> paymentNumber,
      Value<String> paymentAdminName,
      Value<String> paymentType,
      Value<String> status,
    });

class $$PaymentAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentAccountsTable> {
  $$PaymentAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaymentAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentAccountsTable> {
  $$PaymentAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imgUrl => $composableBuilder(
    column: $table.imgUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentAccountsTable> {
  $$PaymentAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imgUrl =>
      $composableBuilder(column: $table.imgUrl, builder: (column) => column);

  GeneratedColumn<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentType => $composableBuilder(
    column: $table.paymentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$PaymentAccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentAccountsTable,
          PaymentAccount,
          $$PaymentAccountsTableFilterComposer,
          $$PaymentAccountsTableOrderingComposer,
          $$PaymentAccountsTableAnnotationComposer,
          $$PaymentAccountsTableCreateCompanionBuilder,
          $$PaymentAccountsTableUpdateCompanionBuilder,
          (
            PaymentAccount,
            BaseReferences<
              _$AppDatabase,
              $PaymentAccountsTable,
              PaymentAccount
            >,
          ),
          PaymentAccount,
          PrefetchHooks Function()
        > {
  $$PaymentAccountsTableTableManager(
    _$AppDatabase db,
    $PaymentAccountsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> paymentName = const Value.absent(),
                Value<String> imgUrl = const Value.absent(),
                Value<String> paymentNumber = const Value.absent(),
                Value<String> paymentAdminName = const Value.absent(),
                Value<String> paymentType = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => PaymentAccountsCompanion(
                id: id,
                paymentName: paymentName,
                imgUrl: imgUrl,
                paymentNumber: paymentNumber,
                paymentAdminName: paymentAdminName,
                paymentType: paymentType,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String paymentName,
                required String imgUrl,
                required String paymentNumber,
                required String paymentAdminName,
                required String paymentType,
                required String status,
              }) => PaymentAccountsCompanion.insert(
                id: id,
                paymentName: paymentName,
                imgUrl: imgUrl,
                paymentNumber: paymentNumber,
                paymentAdminName: paymentAdminName,
                paymentType: paymentType,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaymentAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentAccountsTable,
      PaymentAccount,
      $$PaymentAccountsTableFilterComposer,
      $$PaymentAccountsTableOrderingComposer,
      $$PaymentAccountsTableAnnotationComposer,
      $$PaymentAccountsTableCreateCompanionBuilder,
      $$PaymentAccountsTableUpdateCompanionBuilder,
      (
        PaymentAccount,
        BaseReferences<_$AppDatabase, $PaymentAccountsTable, PaymentAccount>,
      ),
      PaymentAccount,
      PrefetchHooks Function()
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int?> id,
      required String userId,
      required String username,
      required String phoneNumber,
      required double amount,
      required String paymentName,
      required String status,
      required String transactionType,
      Value<String?> paymentNumber,
      Value<String?> paymentAdminName,
      Value<String?> transactionCode,
      required String accountName,
      required String accountNumber,
      required DateTime createdAt,
      required DateTime updatedAt,
      required String createdBy,
      required String updatedBy,
      Value<DateTime?> depositDateTime,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int?> id,
      Value<String> userId,
      Value<String> username,
      Value<String> phoneNumber,
      Value<double> amount,
      Value<String> paymentName,
      Value<String> status,
      Value<String> transactionType,
      Value<String?> paymentNumber,
      Value<String?> paymentAdminName,
      Value<String?> transactionCode,
      Value<String> accountName,
      Value<String> accountNumber,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String> createdBy,
      Value<String> updatedBy,
      Value<DateTime?> depositDateTime,
    });

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transactionCode => $composableBuilder(
    column: $table.transactionCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get depositDateTime => $composableBuilder(
    column: $table.depositDateTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transactionCode => $composableBuilder(
    column: $table.transactionCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get depositDateTime => $composableBuilder(
    column: $table.depositDateTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get paymentName => $composableBuilder(
    column: $table.paymentName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get transactionType => $composableBuilder(
    column: $table.transactionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentNumber => $composableBuilder(
    column: $table.paymentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentAdminName => $composableBuilder(
    column: $table.paymentAdminName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transactionCode => $composableBuilder(
    column: $table.transactionCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountName => $composableBuilder(
    column: $table.accountName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<DateTime> get depositDateTime => $composableBuilder(
    column: $table.depositDateTime,
    builder: (column) => column,
  );
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (
            Transaction,
            BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>,
          ),
          Transaction,
          PrefetchHooks Function()
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> paymentName = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> transactionType = const Value.absent(),
                Value<String?> paymentNumber = const Value.absent(),
                Value<String?> paymentAdminName = const Value.absent(),
                Value<String?> transactionCode = const Value.absent(),
                Value<String> accountName = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> createdBy = const Value.absent(),
                Value<String> updatedBy = const Value.absent(),
                Value<DateTime?> depositDateTime = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                amount: amount,
                paymentName: paymentName,
                status: status,
                transactionType: transactionType,
                paymentNumber: paymentNumber,
                paymentAdminName: paymentAdminName,
                transactionCode: transactionCode,
                accountName: accountName,
                accountNumber: accountNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                depositDateTime: depositDateTime,
              ),
          createCompanionCallback:
              ({
                Value<int?> id = const Value.absent(),
                required String userId,
                required String username,
                required String phoneNumber,
                required double amount,
                required String paymentName,
                required String status,
                required String transactionType,
                Value<String?> paymentNumber = const Value.absent(),
                Value<String?> paymentAdminName = const Value.absent(),
                Value<String?> transactionCode = const Value.absent(),
                required String accountName,
                required String accountNumber,
                required DateTime createdAt,
                required DateTime updatedAt,
                required String createdBy,
                required String updatedBy,
                Value<DateTime?> depositDateTime = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                userId: userId,
                username: username,
                phoneNumber: phoneNumber,
                amount: amount,
                paymentName: paymentName,
                status: status,
                transactionType: transactionType,
                paymentNumber: paymentNumber,
                paymentAdminName: paymentAdminName,
                transactionCode: transactionCode,
                accountName: accountName,
                accountNumber: accountNumber,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                depositDateTime: depositDateTime,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (
        Transaction,
        BaseReferences<_$AppDatabase, $TransactionsTable, Transaction>,
      ),
      Transaction,
      PrefetchHooks Function()
    >;
typedef $$TwodCalendarBetsTableCreateCompanionBuilder =
    TwodCalendarBetsCompanion Function({
      required String betDate,
      Value<int> rowid,
    });
typedef $$TwodCalendarBetsTableUpdateCompanionBuilder =
    TwodCalendarBetsCompanion Function({
      Value<String> betDate,
      Value<int> rowid,
    });

final class $$TwodCalendarBetsTableReferences
    extends
        BaseReferences<_$AppDatabase, $TwodCalendarBetsTable, TwodCalendarBet> {
  $$TwodCalendarBetsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$TwodLuckyNumbersTable, List<TwodLuckyNumber>>
  _twodLuckyNumbersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.twodLuckyNumbers,
    aliasName: $_aliasNameGenerator(
      db.twodCalendarBets.betDate,
      db.twodLuckyNumbers.betDate,
    ),
  );

  $$TwodLuckyNumbersTableProcessedTableManager get twodLuckyNumbersRefs {
    final manager =
        $$TwodLuckyNumbersTableTableManager($_db, $_db.twodLuckyNumbers).filter(
          (f) => f.betDate.betDate.sqlEquals($_itemColumn<String>('bet_date')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _twodLuckyNumbersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TwodCalendarBetsTableFilterComposer
    extends Composer<_$AppDatabase, $TwodCalendarBetsTable> {
  $$TwodCalendarBetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> twodLuckyNumbersRefs(
    Expression<bool> Function($$TwodLuckyNumbersTableFilterComposer f) f,
  ) {
    final $$TwodLuckyNumbersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.betDate,
      referencedTable: $db.twodLuckyNumbers,
      getReferencedColumn: (t) => t.betDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodLuckyNumbersTableFilterComposer(
            $db: $db,
            $table: $db.twodLuckyNumbers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TwodCalendarBetsTableOrderingComposer
    extends Composer<_$AppDatabase, $TwodCalendarBetsTable> {
  $$TwodCalendarBetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TwodCalendarBetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TwodCalendarBetsTable> {
  $$TwodCalendarBetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  Expression<T> twodLuckyNumbersRefs<T extends Object>(
    Expression<T> Function($$TwodLuckyNumbersTableAnnotationComposer a) f,
  ) {
    final $$TwodLuckyNumbersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.betDate,
      referencedTable: $db.twodLuckyNumbers,
      getReferencedColumn: (t) => t.betDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodLuckyNumbersTableAnnotationComposer(
            $db: $db,
            $table: $db.twodLuckyNumbers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TwodCalendarBetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TwodCalendarBetsTable,
          TwodCalendarBet,
          $$TwodCalendarBetsTableFilterComposer,
          $$TwodCalendarBetsTableOrderingComposer,
          $$TwodCalendarBetsTableAnnotationComposer,
          $$TwodCalendarBetsTableCreateCompanionBuilder,
          $$TwodCalendarBetsTableUpdateCompanionBuilder,
          (TwodCalendarBet, $$TwodCalendarBetsTableReferences),
          TwodCalendarBet,
          PrefetchHooks Function({bool twodLuckyNumbersRefs})
        > {
  $$TwodCalendarBetsTableTableManager(
    _$AppDatabase db,
    $TwodCalendarBetsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TwodCalendarBetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TwodCalendarBetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TwodCalendarBetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> betDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TwodCalendarBetsCompanion(betDate: betDate, rowid: rowid),
          createCompanionCallback:
              ({
                required String betDate,
                Value<int> rowid = const Value.absent(),
              }) => TwodCalendarBetsCompanion.insert(
                betDate: betDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TwodCalendarBetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({twodLuckyNumbersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (twodLuckyNumbersRefs) db.twodLuckyNumbers,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (twodLuckyNumbersRefs)
                    await $_getPrefetchedData<
                      TwodCalendarBet,
                      $TwodCalendarBetsTable,
                      TwodLuckyNumber
                    >(
                      currentTable: table,
                      referencedTable: $$TwodCalendarBetsTableReferences
                          ._twodLuckyNumbersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TwodCalendarBetsTableReferences(
                            db,
                            table,
                            p0,
                          ).twodLuckyNumbersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.betDate == item.betDate,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TwodCalendarBetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TwodCalendarBetsTable,
      TwodCalendarBet,
      $$TwodCalendarBetsTableFilterComposer,
      $$TwodCalendarBetsTableOrderingComposer,
      $$TwodCalendarBetsTableAnnotationComposer,
      $$TwodCalendarBetsTableCreateCompanionBuilder,
      $$TwodCalendarBetsTableUpdateCompanionBuilder,
      (TwodCalendarBet, $$TwodCalendarBetsTableReferences),
      TwodCalendarBet,
      PrefetchHooks Function({bool twodLuckyNumbersRefs})
    >;
typedef $$TwodLuckyNumbersTableCreateCompanionBuilder =
    TwodLuckyNumbersCompanion Function({
      Value<int> id,
      required String betDate,
      required String betTime,
      Value<String?> luckyNumber,
      Value<String?> modernNumber,
      Value<String?> internetNumber,
      Value<String?> setColumn,
      Value<String?> value,
    });
typedef $$TwodLuckyNumbersTableUpdateCompanionBuilder =
    TwodLuckyNumbersCompanion Function({
      Value<int> id,
      Value<String> betDate,
      Value<String> betTime,
      Value<String?> luckyNumber,
      Value<String?> modernNumber,
      Value<String?> internetNumber,
      Value<String?> setColumn,
      Value<String?> value,
    });

final class $$TwodLuckyNumbersTableReferences
    extends
        BaseReferences<_$AppDatabase, $TwodLuckyNumbersTable, TwodLuckyNumber> {
  $$TwodLuckyNumbersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TwodCalendarBetsTable _betDateTable(_$AppDatabase db) =>
      db.twodCalendarBets.createAlias(
        $_aliasNameGenerator(
          db.twodLuckyNumbers.betDate,
          db.twodCalendarBets.betDate,
        ),
      );

  $$TwodCalendarBetsTableProcessedTableManager get betDate {
    final $_column = $_itemColumn<String>('bet_date')!;

    final manager = $$TwodCalendarBetsTableTableManager(
      $_db,
      $_db.twodCalendarBets,
    ).filter((f) => f.betDate.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_betDateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TwodLuckyNumbersTableFilterComposer
    extends Composer<_$AppDatabase, $TwodLuckyNumbersTable> {
  $$TwodLuckyNumbersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modernNumber => $composableBuilder(
    column: $table.modernNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get internetNumber => $composableBuilder(
    column: $table.internetNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get setColumn => $composableBuilder(
    column: $table.setColumn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  $$TwodCalendarBetsTableFilterComposer get betDate {
    final $$TwodCalendarBetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.betDate,
      referencedTable: $db.twodCalendarBets,
      getReferencedColumn: (t) => t.betDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodCalendarBetsTableFilterComposer(
            $db: $db,
            $table: $db.twodCalendarBets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodLuckyNumbersTableOrderingComposer
    extends Composer<_$AppDatabase, $TwodLuckyNumbersTable> {
  $$TwodLuckyNumbersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betTime => $composableBuilder(
    column: $table.betTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modernNumber => $composableBuilder(
    column: $table.modernNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get internetNumber => $composableBuilder(
    column: $table.internetNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get setColumn => $composableBuilder(
    column: $table.setColumn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  $$TwodCalendarBetsTableOrderingComposer get betDate {
    final $$TwodCalendarBetsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.betDate,
      referencedTable: $db.twodCalendarBets,
      getReferencedColumn: (t) => t.betDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodCalendarBetsTableOrderingComposer(
            $db: $db,
            $table: $db.twodCalendarBets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodLuckyNumbersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TwodLuckyNumbersTable> {
  $$TwodLuckyNumbersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get betTime =>
      $composableBuilder(column: $table.betTime, builder: (column) => column);

  GeneratedColumn<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get modernNumber => $composableBuilder(
    column: $table.modernNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get internetNumber => $composableBuilder(
    column: $table.internetNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get setColumn =>
      $composableBuilder(column: $table.setColumn, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$TwodCalendarBetsTableAnnotationComposer get betDate {
    final $$TwodCalendarBetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.betDate,
      referencedTable: $db.twodCalendarBets,
      getReferencedColumn: (t) => t.betDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TwodCalendarBetsTableAnnotationComposer(
            $db: $db,
            $table: $db.twodCalendarBets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TwodLuckyNumbersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TwodLuckyNumbersTable,
          TwodLuckyNumber,
          $$TwodLuckyNumbersTableFilterComposer,
          $$TwodLuckyNumbersTableOrderingComposer,
          $$TwodLuckyNumbersTableAnnotationComposer,
          $$TwodLuckyNumbersTableCreateCompanionBuilder,
          $$TwodLuckyNumbersTableUpdateCompanionBuilder,
          (TwodLuckyNumber, $$TwodLuckyNumbersTableReferences),
          TwodLuckyNumber,
          PrefetchHooks Function({bool betDate})
        > {
  $$TwodLuckyNumbersTableTableManager(
    _$AppDatabase db,
    $TwodLuckyNumbersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TwodLuckyNumbersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TwodLuckyNumbersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TwodLuckyNumbersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> betDate = const Value.absent(),
                Value<String> betTime = const Value.absent(),
                Value<String?> luckyNumber = const Value.absent(),
                Value<String?> modernNumber = const Value.absent(),
                Value<String?> internetNumber = const Value.absent(),
                Value<String?> setColumn = const Value.absent(),
                Value<String?> value = const Value.absent(),
              }) => TwodLuckyNumbersCompanion(
                id: id,
                betDate: betDate,
                betTime: betTime,
                luckyNumber: luckyNumber,
                modernNumber: modernNumber,
                internetNumber: internetNumber,
                setColumn: setColumn,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String betDate,
                required String betTime,
                Value<String?> luckyNumber = const Value.absent(),
                Value<String?> modernNumber = const Value.absent(),
                Value<String?> internetNumber = const Value.absent(),
                Value<String?> setColumn = const Value.absent(),
                Value<String?> value = const Value.absent(),
              }) => TwodLuckyNumbersCompanion.insert(
                id: id,
                betDate: betDate,
                betTime: betTime,
                luckyNumber: luckyNumber,
                modernNumber: modernNumber,
                internetNumber: internetNumber,
                setColumn: setColumn,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TwodLuckyNumbersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({betDate = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (betDate) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.betDate,
                                referencedTable:
                                    $$TwodLuckyNumbersTableReferences
                                        ._betDateTable(db),
                                referencedColumn:
                                    $$TwodLuckyNumbersTableReferences
                                        ._betDateTable(db)
                                        .betDate,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TwodLuckyNumbersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TwodLuckyNumbersTable,
      TwodLuckyNumber,
      $$TwodLuckyNumbersTableFilterComposer,
      $$TwodLuckyNumbersTableOrderingComposer,
      $$TwodLuckyNumbersTableAnnotationComposer,
      $$TwodLuckyNumbersTableCreateCompanionBuilder,
      $$TwodLuckyNumbersTableUpdateCompanionBuilder,
      (TwodLuckyNumber, $$TwodLuckyNumbersTableReferences),
      TwodLuckyNumber,
      PrefetchHooks Function({bool betDate})
    >;
typedef $$ThreedCalendarMonthsTableCreateCompanionBuilder =
    ThreedCalendarMonthsCompanion Function({Value<int> month});
typedef $$ThreedCalendarMonthsTableUpdateCompanionBuilder =
    ThreedCalendarMonthsCompanion Function({Value<int> month});

final class $$ThreedCalendarMonthsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ThreedCalendarMonthsTable,
          ThreedCalendarMonth
        > {
  $$ThreedCalendarMonthsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ThreedLuckyNumbersTable, List<ThreedLuckyNumber>>
  _threedLuckyNumbersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.threedLuckyNumbers,
        aliasName: $_aliasNameGenerator(
          db.threedCalendarMonths.month,
          db.threedLuckyNumbers.monthId,
        ),
      );

  $$ThreedLuckyNumbersTableProcessedTableManager get threedLuckyNumbersRefs {
    final manager = $$ThreedLuckyNumbersTableTableManager(
      $_db,
      $_db.threedLuckyNumbers,
    ).filter((f) => f.monthId.month.sqlEquals($_itemColumn<int>('month')!));

    final cache = $_typedResult.readTableOrNull(
      _threedLuckyNumbersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ThreedCalendarMonthsTableFilterComposer
    extends Composer<_$AppDatabase, $ThreedCalendarMonthsTable> {
  $$ThreedCalendarMonthsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> threedLuckyNumbersRefs(
    Expression<bool> Function($$ThreedLuckyNumbersTableFilterComposer f) f,
  ) {
    final $$ThreedLuckyNumbersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.month,
      referencedTable: $db.threedLuckyNumbers,
      getReferencedColumn: (t) => t.monthId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThreedLuckyNumbersTableFilterComposer(
            $db: $db,
            $table: $db.threedLuckyNumbers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ThreedCalendarMonthsTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreedCalendarMonthsTable> {
  $$ThreedCalendarMonthsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ThreedCalendarMonthsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreedCalendarMonthsTable> {
  $$ThreedCalendarMonthsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  Expression<T> threedLuckyNumbersRefs<T extends Object>(
    Expression<T> Function($$ThreedLuckyNumbersTableAnnotationComposer a) f,
  ) {
    final $$ThreedLuckyNumbersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.month,
          referencedTable: $db.threedLuckyNumbers,
          getReferencedColumn: (t) => t.monthId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ThreedLuckyNumbersTableAnnotationComposer(
                $db: $db,
                $table: $db.threedLuckyNumbers,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ThreedCalendarMonthsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThreedCalendarMonthsTable,
          ThreedCalendarMonth,
          $$ThreedCalendarMonthsTableFilterComposer,
          $$ThreedCalendarMonthsTableOrderingComposer,
          $$ThreedCalendarMonthsTableAnnotationComposer,
          $$ThreedCalendarMonthsTableCreateCompanionBuilder,
          $$ThreedCalendarMonthsTableUpdateCompanionBuilder,
          (ThreedCalendarMonth, $$ThreedCalendarMonthsTableReferences),
          ThreedCalendarMonth,
          PrefetchHooks Function({bool threedLuckyNumbersRefs})
        > {
  $$ThreedCalendarMonthsTableTableManager(
    _$AppDatabase db,
    $ThreedCalendarMonthsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreedCalendarMonthsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThreedCalendarMonthsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ThreedCalendarMonthsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({Value<int> month = const Value.absent()}) =>
                  ThreedCalendarMonthsCompanion(month: month),
          createCompanionCallback:
              ({Value<int> month = const Value.absent()}) =>
                  ThreedCalendarMonthsCompanion.insert(month: month),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ThreedCalendarMonthsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({threedLuckyNumbersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (threedLuckyNumbersRefs) db.threedLuckyNumbers,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (threedLuckyNumbersRefs)
                    await $_getPrefetchedData<
                      ThreedCalendarMonth,
                      $ThreedCalendarMonthsTable,
                      ThreedLuckyNumber
                    >(
                      currentTable: table,
                      referencedTable: $$ThreedCalendarMonthsTableReferences
                          ._threedLuckyNumbersRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ThreedCalendarMonthsTableReferences(
                            db,
                            table,
                            p0,
                          ).threedLuckyNumbersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.monthId == item.month),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ThreedCalendarMonthsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThreedCalendarMonthsTable,
      ThreedCalendarMonth,
      $$ThreedCalendarMonthsTableFilterComposer,
      $$ThreedCalendarMonthsTableOrderingComposer,
      $$ThreedCalendarMonthsTableAnnotationComposer,
      $$ThreedCalendarMonthsTableCreateCompanionBuilder,
      $$ThreedCalendarMonthsTableUpdateCompanionBuilder,
      (ThreedCalendarMonth, $$ThreedCalendarMonthsTableReferences),
      ThreedCalendarMonth,
      PrefetchHooks Function({bool threedLuckyNumbersRefs})
    >;
typedef $$ThreedLuckyNumbersTableCreateCompanionBuilder =
    ThreedLuckyNumbersCompanion Function({
      Value<int> id,
      required int monthId,
      Value<String?> betDate,
      Value<String?> luckyNumber,
    });
typedef $$ThreedLuckyNumbersTableUpdateCompanionBuilder =
    ThreedLuckyNumbersCompanion Function({
      Value<int> id,
      Value<int> monthId,
      Value<String?> betDate,
      Value<String?> luckyNumber,
    });

final class $$ThreedLuckyNumbersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ThreedLuckyNumbersTable,
          ThreedLuckyNumber
        > {
  $$ThreedLuckyNumbersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ThreedCalendarMonthsTable _monthIdTable(_$AppDatabase db) =>
      db.threedCalendarMonths.createAlias(
        $_aliasNameGenerator(
          db.threedLuckyNumbers.monthId,
          db.threedCalendarMonths.month,
        ),
      );

  $$ThreedCalendarMonthsTableProcessedTableManager get monthId {
    final $_column = $_itemColumn<int>('month_id')!;

    final manager = $$ThreedCalendarMonthsTableTableManager(
      $_db,
      $_db.threedCalendarMonths,
    ).filter((f) => f.month.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_monthIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ThreedLuckyNumbersTableFilterComposer
    extends Composer<_$AppDatabase, $ThreedLuckyNumbersTable> {
  $$ThreedLuckyNumbersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnFilters(column),
  );

  $$ThreedCalendarMonthsTableFilterComposer get monthId {
    final $$ThreedCalendarMonthsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.monthId,
      referencedTable: $db.threedCalendarMonths,
      getReferencedColumn: (t) => t.month,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThreedCalendarMonthsTableFilterComposer(
            $db: $db,
            $table: $db.threedCalendarMonths,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThreedLuckyNumbersTableOrderingComposer
    extends Composer<_$AppDatabase, $ThreedLuckyNumbersTable> {
  $$ThreedLuckyNumbersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get betDate => $composableBuilder(
    column: $table.betDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  $$ThreedCalendarMonthsTableOrderingComposer get monthId {
    final $$ThreedCalendarMonthsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.monthId,
          referencedTable: $db.threedCalendarMonths,
          getReferencedColumn: (t) => t.month,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ThreedCalendarMonthsTableOrderingComposer(
                $db: $db,
                $table: $db.threedCalendarMonths,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ThreedLuckyNumbersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThreedLuckyNumbersTable> {
  $$ThreedLuckyNumbersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get betDate =>
      $composableBuilder(column: $table.betDate, builder: (column) => column);

  GeneratedColumn<String> get luckyNumber => $composableBuilder(
    column: $table.luckyNumber,
    builder: (column) => column,
  );

  $$ThreedCalendarMonthsTableAnnotationComposer get monthId {
    final $$ThreedCalendarMonthsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.monthId,
          referencedTable: $db.threedCalendarMonths,
          getReferencedColumn: (t) => t.month,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ThreedCalendarMonthsTableAnnotationComposer(
                $db: $db,
                $table: $db.threedCalendarMonths,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ThreedLuckyNumbersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThreedLuckyNumbersTable,
          ThreedLuckyNumber,
          $$ThreedLuckyNumbersTableFilterComposer,
          $$ThreedLuckyNumbersTableOrderingComposer,
          $$ThreedLuckyNumbersTableAnnotationComposer,
          $$ThreedLuckyNumbersTableCreateCompanionBuilder,
          $$ThreedLuckyNumbersTableUpdateCompanionBuilder,
          (ThreedLuckyNumber, $$ThreedLuckyNumbersTableReferences),
          ThreedLuckyNumber,
          PrefetchHooks Function({bool monthId})
        > {
  $$ThreedLuckyNumbersTableTableManager(
    _$AppDatabase db,
    $ThreedLuckyNumbersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThreedLuckyNumbersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThreedLuckyNumbersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThreedLuckyNumbersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monthId = const Value.absent(),
                Value<String?> betDate = const Value.absent(),
                Value<String?> luckyNumber = const Value.absent(),
              }) => ThreedLuckyNumbersCompanion(
                id: id,
                monthId: monthId,
                betDate: betDate,
                luckyNumber: luckyNumber,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monthId,
                Value<String?> betDate = const Value.absent(),
                Value<String?> luckyNumber = const Value.absent(),
              }) => ThreedLuckyNumbersCompanion.insert(
                id: id,
                monthId: monthId,
                betDate: betDate,
                luckyNumber: luckyNumber,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ThreedLuckyNumbersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({monthId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (monthId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.monthId,
                                referencedTable:
                                    $$ThreedLuckyNumbersTableReferences
                                        ._monthIdTable(db),
                                referencedColumn:
                                    $$ThreedLuckyNumbersTableReferences
                                        ._monthIdTable(db)
                                        .month,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ThreedLuckyNumbersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThreedLuckyNumbersTable,
      ThreedLuckyNumber,
      $$ThreedLuckyNumbersTableFilterComposer,
      $$ThreedLuckyNumbersTableOrderingComposer,
      $$ThreedLuckyNumbersTableAnnotationComposer,
      $$ThreedLuckyNumbersTableCreateCompanionBuilder,
      $$ThreedLuckyNumbersTableUpdateCompanionBuilder,
      (ThreedLuckyNumber, $$ThreedLuckyNumbersTableReferences),
      ThreedLuckyNumber,
      PrefetchHooks Function({bool monthId})
    >;
typedef $$NotificationsTableCreateCompanionBuilder =
    NotificationsCompanion Function({
      Value<int> id,
      Value<int?> version,
      Value<String?> createdAt,
      Value<String?> updatedAt,
      Value<String?> createdBy,
      Value<String?> updatedBy,
      Value<String?> title,
      Value<String?> content,
      Value<String?> image,
      Value<String?> notificationType,
      Value<String?> userId,
      Value<String?> sendNotificationId,
      Value<bool> read,
    });
typedef $$NotificationsTableUpdateCompanionBuilder =
    NotificationsCompanion Function({
      Value<int> id,
      Value<int?> version,
      Value<String?> createdAt,
      Value<String?> updatedAt,
      Value<String?> createdBy,
      Value<String?> updatedBy,
      Value<String?> title,
      Value<String?> content,
      Value<String?> image,
      Value<String?> notificationType,
      Value<String?> userId,
      Value<String?> sendNotificationId,
      Value<bool> read,
    });

class $$NotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notificationType => $composableBuilder(
    column: $table.notificationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sendNotificationId => $composableBuilder(
    column: $table.sendNotificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notificationType => $composableBuilder(
    column: $table.notificationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sendNotificationId => $composableBuilder(
    column: $table.sendNotificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotificationsTable> {
  $$NotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<String> get notificationType => $composableBuilder(
    column: $table.notificationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get sendNotificationId => $composableBuilder(
    column: $table.sendNotificationId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get read =>
      $composableBuilder(column: $table.read, builder: (column) => column);
}

class $$NotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotificationsTable,
          Notification,
          $$NotificationsTableFilterComposer,
          $$NotificationsTableOrderingComposer,
          $$NotificationsTableAnnotationComposer,
          $$NotificationsTableCreateCompanionBuilder,
          $$NotificationsTableUpdateCompanionBuilder,
          (
            Notification,
            BaseReferences<_$AppDatabase, $NotificationsTable, Notification>,
          ),
          Notification,
          PrefetchHooks Function()
        > {
  $$NotificationsTableTableManager(_$AppDatabase db, $NotificationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> version = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> image = const Value.absent(),
                Value<String?> notificationType = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> sendNotificationId = const Value.absent(),
                Value<bool> read = const Value.absent(),
              }) => NotificationsCompanion(
                id: id,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                title: title,
                content: content,
                image: image,
                notificationType: notificationType,
                userId: userId,
                sendNotificationId: sendNotificationId,
                read: read,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> version = const Value.absent(),
                Value<String?> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> image = const Value.absent(),
                Value<String?> notificationType = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> sendNotificationId = const Value.absent(),
                Value<bool> read = const Value.absent(),
              }) => NotificationsCompanion.insert(
                id: id,
                version: version,
                createdAt: createdAt,
                updatedAt: updatedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                title: title,
                content: content,
                image: image,
                notificationType: notificationType,
                userId: userId,
                sendNotificationId: sendNotificationId,
                read: read,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotificationsTable,
      Notification,
      $$NotificationsTableFilterComposer,
      $$NotificationsTableOrderingComposer,
      $$NotificationsTableAnnotationComposer,
      $$NotificationsTableCreateCompanionBuilder,
      $$NotificationsTableUpdateCompanionBuilder,
      (
        Notification,
        BaseReferences<_$AppDatabase, $NotificationsTable, Notification>,
      ),
      Notification,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserAccountTypesTableTableManager get userAccountTypes =>
      $$UserAccountTypesTableTableManager(_db, _db.userAccountTypes);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$SessionTableTableManager get session =>
      $$SessionTableTableManager(_db, _db.session);
  $$BannersTableTableManager get banners =>
      $$BannersTableTableManager(_db, _db.banners);
  $$ThreedNumbersTableTableManager get threedNumbers =>
      $$ThreedNumbersTableTableManager(_db, _db.threedNumbers);
  $$AppConfigTableTableManager get appConfig =>
      $$AppConfigTableTableManager(_db, _db.appConfig);
  $$ThreedOrdersTableTableManager get threedOrders =>
      $$ThreedOrdersTableTableManager(_db, _db.threedOrders);
  $$ThreedOrderedBetItemsTableTableManager get threedOrderedBetItems =>
      $$ThreedOrderedBetItemsTableTableManager(_db, _db.threedOrderedBetItems);
  $$TwodOrdersTableTableManager get twodOrders =>
      $$TwodOrdersTableTableManager(_db, _db.twodOrders);
  $$TwodOrderedBetItemsTableTableManager get twodOrderedBetItems =>
      $$TwodOrderedBetItemsTableTableManager(_db, _db.twodOrderedBetItems);
  $$PaymentMethodsTableTableManager get paymentMethods =>
      $$PaymentMethodsTableTableManager(_db, _db.paymentMethods);
  $$PaymentAccountsTableTableManager get paymentAccounts =>
      $$PaymentAccountsTableTableManager(_db, _db.paymentAccounts);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$TwodCalendarBetsTableTableManager get twodCalendarBets =>
      $$TwodCalendarBetsTableTableManager(_db, _db.twodCalendarBets);
  $$TwodLuckyNumbersTableTableManager get twodLuckyNumbers =>
      $$TwodLuckyNumbersTableTableManager(_db, _db.twodLuckyNumbers);
  $$ThreedCalendarMonthsTableTableManager get threedCalendarMonths =>
      $$ThreedCalendarMonthsTableTableManager(_db, _db.threedCalendarMonths);
  $$ThreedLuckyNumbersTableTableManager get threedLuckyNumbers =>
      $$ThreedLuckyNumbersTableTableManager(_db, _db.threedLuckyNumbers);
  $$NotificationsTableTableManager get notifications =>
      $$NotificationsTableTableManager(_db, _db.notifications);
}
