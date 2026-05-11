// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CourseTable extends Course with TableInfo<$CourseTable, CourseData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CourseTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, body];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $CourseTable createAlias(String alias) {
    return $CourseTable(attachedDatabase, alias);
  }
}

class CourseData extends DataClass implements Insertable<CourseData> {
  final int id;
  final String title;
  final String body;
  const CourseData({required this.id, required this.title, required this.body});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    return map;
  }

  CourseCompanion toCompanion(bool nullToAbsent) {
    return CourseCompanion(
      id: Value(id),
      title: Value(title),
      body: Value(body),
    );
  }

  factory CourseData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
    };
  }

  CourseData copyWith({int? id, String? title, String? body}) => CourseData(
    id: id ?? this.id,
    title: title ?? this.title,
    body: body ?? this.body,
  );
  CourseData copyWithCompanion(CourseCompanion data) {
    return CourseData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseData &&
          other.id == this.id &&
          other.title == this.title &&
          other.body == this.body);
}

class CourseCompanion extends UpdateCompanion<CourseData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> body;
  const CourseCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
  });
  CourseCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String body,
  }) : title = Value(title),
       body = Value(body);
  static Insertable<CourseData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? body,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
    });
  }

  CourseCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? body,
  }) {
    return CourseCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }
}

class $UserTable extends User with TableInfo<$UserTable, UserData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserTable(this.attachedDatabase, [this._alias]);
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
    twoDWinRate,
    threeDWinRate,
    createdAt,
    updatedAt,
    agentId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserData> instance, {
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
    if (data.containsKey('two_d_win_rate')) {
      context.handle(
        _twoDWinRateMeta,
        twoDWinRate.isAcceptableOrUnknown(
          data['two_d_win_rate']!,
          _twoDWinRateMeta,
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserData(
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
      twoDWinRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}two_d_win_rate'],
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
    );
  }

  @override
  $UserTable createAlias(String alias) {
    return $UserTable(attachedDatabase, alias);
  }
}

class UserData extends DataClass implements Insertable<UserData> {
  final String id;
  final String username;
  final String phoneNumber;
  final String? invitedBy;
  final String status;
  final String role;
  final String invitationCode;
  final double balance;
  final double twoDWinRate;
  final double threeDWinRate;
  final String createdAt;
  final String? updatedAt;
  final String? agentId;
  const UserData({
    required this.id,
    required this.username,
    required this.phoneNumber,
    this.invitedBy,
    required this.status,
    required this.role,
    required this.invitationCode,
    required this.balance,
    required this.twoDWinRate,
    required this.threeDWinRate,
    required this.createdAt,
    this.updatedAt,
    this.agentId,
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
    map['two_d_win_rate'] = Variable<double>(twoDWinRate);
    map['three_d_win_rate'] = Variable<double>(threeDWinRate);
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<String>(updatedAt);
    }
    if (!nullToAbsent || agentId != null) {
      map['agent_id'] = Variable<String>(agentId);
    }
    return map;
  }

  UserCompanion toCompanion(bool nullToAbsent) {
    return UserCompanion(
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
      twoDWinRate: Value(twoDWinRate),
      threeDWinRate: Value(threeDWinRate),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      agentId: agentId == null && nullToAbsent
          ? const Value.absent()
          : Value(agentId),
    );
  }

  factory UserData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserData(
      id: serializer.fromJson<String>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      invitedBy: serializer.fromJson<String?>(json['invitedBy']),
      status: serializer.fromJson<String>(json['status']),
      role: serializer.fromJson<String>(json['role']),
      invitationCode: serializer.fromJson<String>(json['invitationCode']),
      balance: serializer.fromJson<double>(json['balance']),
      twoDWinRate: serializer.fromJson<double>(json['twoDWinRate']),
      threeDWinRate: serializer.fromJson<double>(json['threeDWinRate']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String?>(json['updatedAt']),
      agentId: serializer.fromJson<String?>(json['agentId']),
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
      'twoDWinRate': serializer.toJson<double>(twoDWinRate),
      'threeDWinRate': serializer.toJson<double>(threeDWinRate),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String?>(updatedAt),
      'agentId': serializer.toJson<String?>(agentId),
    };
  }

  UserData copyWith({
    String? id,
    String? username,
    String? phoneNumber,
    Value<String?> invitedBy = const Value.absent(),
    String? status,
    String? role,
    String? invitationCode,
    double? balance,
    double? twoDWinRate,
    double? threeDWinRate,
    String? createdAt,
    Value<String?> updatedAt = const Value.absent(),
    Value<String?> agentId = const Value.absent(),
  }) => UserData(
    id: id ?? this.id,
    username: username ?? this.username,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    invitedBy: invitedBy.present ? invitedBy.value : this.invitedBy,
    status: status ?? this.status,
    role: role ?? this.role,
    invitationCode: invitationCode ?? this.invitationCode,
    balance: balance ?? this.balance,
    twoDWinRate: twoDWinRate ?? this.twoDWinRate,
    threeDWinRate: threeDWinRate ?? this.threeDWinRate,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    agentId: agentId.present ? agentId.value : this.agentId,
  );
  UserData copyWithCompanion(UserCompanion data) {
    return UserData(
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
      twoDWinRate: data.twoDWinRate.present
          ? data.twoDWinRate.value
          : this.twoDWinRate,
      threeDWinRate: data.threeDWinRate.present
          ? data.threeDWinRate.value
          : this.threeDWinRate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('invitedBy: $invitedBy, ')
          ..write('status: $status, ')
          ..write('role: $role, ')
          ..write('invitationCode: $invitationCode, ')
          ..write('balance: $balance, ')
          ..write('twoDWinRate: $twoDWinRate, ')
          ..write('threeDWinRate: $threeDWinRate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('agentId: $agentId')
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
    twoDWinRate,
    threeDWinRate,
    createdAt,
    updatedAt,
    agentId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserData &&
          other.id == this.id &&
          other.username == this.username &&
          other.phoneNumber == this.phoneNumber &&
          other.invitedBy == this.invitedBy &&
          other.status == this.status &&
          other.role == this.role &&
          other.invitationCode == this.invitationCode &&
          other.balance == this.balance &&
          other.twoDWinRate == this.twoDWinRate &&
          other.threeDWinRate == this.threeDWinRate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.agentId == this.agentId);
}

class UserCompanion extends UpdateCompanion<UserData> {
  final Value<String> id;
  final Value<String> username;
  final Value<String> phoneNumber;
  final Value<String?> invitedBy;
  final Value<String> status;
  final Value<String> role;
  final Value<String> invitationCode;
  final Value<double> balance;
  final Value<double> twoDWinRate;
  final Value<double> threeDWinRate;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> agentId;
  final Value<int> rowid;
  const UserCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.invitedBy = const Value.absent(),
    this.status = const Value.absent(),
    this.role = const Value.absent(),
    this.invitationCode = const Value.absent(),
    this.balance = const Value.absent(),
    this.twoDWinRate = const Value.absent(),
    this.threeDWinRate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.agentId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserCompanion.insert({
    required String id,
    required String username,
    required String phoneNumber,
    this.invitedBy = const Value.absent(),
    required String status,
    required String role,
    required String invitationCode,
    this.balance = const Value.absent(),
    this.twoDWinRate = const Value.absent(),
    this.threeDWinRate = const Value.absent(),
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.agentId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       username = Value(username),
       phoneNumber = Value(phoneNumber),
       status = Value(status),
       role = Value(role),
       invitationCode = Value(invitationCode),
       createdAt = Value(createdAt);
  static Insertable<UserData> custom({
    Expression<String>? id,
    Expression<String>? username,
    Expression<String>? phoneNumber,
    Expression<String>? invitedBy,
    Expression<String>? status,
    Expression<String>? role,
    Expression<String>? invitationCode,
    Expression<double>? balance,
    Expression<double>? twoDWinRate,
    Expression<double>? threeDWinRate,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? agentId,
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
      if (twoDWinRate != null) 'two_d_win_rate': twoDWinRate,
      if (threeDWinRate != null) 'three_d_win_rate': threeDWinRate,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (agentId != null) 'agent_id': agentId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserCompanion copyWith({
    Value<String>? id,
    Value<String>? username,
    Value<String>? phoneNumber,
    Value<String?>? invitedBy,
    Value<String>? status,
    Value<String>? role,
    Value<String>? invitationCode,
    Value<double>? balance,
    Value<double>? twoDWinRate,
    Value<double>? threeDWinRate,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? agentId,
    Value<int>? rowid,
  }) {
    return UserCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      invitedBy: invitedBy ?? this.invitedBy,
      status: status ?? this.status,
      role: role ?? this.role,
      invitationCode: invitationCode ?? this.invitationCode,
      balance: balance ?? this.balance,
      twoDWinRate: twoDWinRate ?? this.twoDWinRate,
      threeDWinRate: threeDWinRate ?? this.threeDWinRate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      agentId: agentId ?? this.agentId,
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
    if (twoDWinRate.present) {
      map['two_d_win_rate'] = Variable<double>(twoDWinRate.value);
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
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('invitedBy: $invitedBy, ')
          ..write('status: $status, ')
          ..write('role: $role, ')
          ..write('invitationCode: $invitationCode, ')
          ..write('balance: $balance, ')
          ..write('twoDWinRate: $twoDWinRate, ')
          ..write('threeDWinRate: $threeDWinRate, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('agentId: $agentId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CourseTable course = $CourseTable(this);
  late final $UserTable user = $UserTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [course, user];
}

typedef $$CourseTableCreateCompanionBuilder =
    CourseCompanion Function({
      Value<int> id,
      required String title,
      required String body,
    });
typedef $$CourseTableUpdateCompanionBuilder =
    CourseCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> body,
    });

class $$CourseTableFilterComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CourseTableOrderingComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CourseTableAnnotationComposer
    extends Composer<_$AppDatabase, $CourseTable> {
  $$CourseTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$CourseTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CourseTable,
          CourseData,
          $$CourseTableFilterComposer,
          $$CourseTableOrderingComposer,
          $$CourseTableAnnotationComposer,
          $$CourseTableCreateCompanionBuilder,
          $$CourseTableUpdateCompanionBuilder,
          (CourseData, BaseReferences<_$AppDatabase, $CourseTable, CourseData>),
          CourseData,
          PrefetchHooks Function()
        > {
  $$CourseTableTableManager(_$AppDatabase db, $CourseTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CourseTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CourseTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CourseTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
              }) => CourseCompanion(id: id, title: title, body: body),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String body,
              }) => CourseCompanion.insert(id: id, title: title, body: body),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CourseTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CourseTable,
      CourseData,
      $$CourseTableFilterComposer,
      $$CourseTableOrderingComposer,
      $$CourseTableAnnotationComposer,
      $$CourseTableCreateCompanionBuilder,
      $$CourseTableUpdateCompanionBuilder,
      (CourseData, BaseReferences<_$AppDatabase, $CourseTable, CourseData>),
      CourseData,
      PrefetchHooks Function()
    >;
typedef $$UserTableCreateCompanionBuilder =
    UserCompanion Function({
      required String id,
      required String username,
      required String phoneNumber,
      Value<String?> invitedBy,
      required String status,
      required String role,
      required String invitationCode,
      Value<double> balance,
      Value<double> twoDWinRate,
      Value<double> threeDWinRate,
      required String createdAt,
      Value<String?> updatedAt,
      Value<String?> agentId,
      Value<int> rowid,
    });
typedef $$UserTableUpdateCompanionBuilder =
    UserCompanion Function({
      Value<String> id,
      Value<String> username,
      Value<String> phoneNumber,
      Value<String?> invitedBy,
      Value<String> status,
      Value<String> role,
      Value<String> invitationCode,
      Value<double> balance,
      Value<double> twoDWinRate,
      Value<double> threeDWinRate,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<String?> agentId,
      Value<int> rowid,
    });

class $$UserTableFilterComposer extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableFilterComposer({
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

  ColumnFilters<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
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
}

class $$UserTableOrderingComposer extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableOrderingComposer({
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

  ColumnOrderings<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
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
}

class $$UserTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserTable> {
  $$UserTableAnnotationComposer({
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

  GeneratedColumn<double> get twoDWinRate => $composableBuilder(
    column: $table.twoDWinRate,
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
}

class $$UserTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserTable,
          UserData,
          $$UserTableFilterComposer,
          $$UserTableOrderingComposer,
          $$UserTableAnnotationComposer,
          $$UserTableCreateCompanionBuilder,
          $$UserTableUpdateCompanionBuilder,
          (UserData, BaseReferences<_$AppDatabase, $UserTable, UserData>),
          UserData,
          PrefetchHooks Function()
        > {
  $$UserTableTableManager(_$AppDatabase db, $UserTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserTableAnnotationComposer($db: db, $table: table),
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
                Value<double> twoDWinRate = const Value.absent(),
                Value<double> threeDWinRate = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> agentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserCompanion(
                id: id,
                username: username,
                phoneNumber: phoneNumber,
                invitedBy: invitedBy,
                status: status,
                role: role,
                invitationCode: invitationCode,
                balance: balance,
                twoDWinRate: twoDWinRate,
                threeDWinRate: threeDWinRate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                agentId: agentId,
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
                Value<double> twoDWinRate = const Value.absent(),
                Value<double> threeDWinRate = const Value.absent(),
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> agentId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserCompanion.insert(
                id: id,
                username: username,
                phoneNumber: phoneNumber,
                invitedBy: invitedBy,
                status: status,
                role: role,
                invitationCode: invitationCode,
                balance: balance,
                twoDWinRate: twoDWinRate,
                threeDWinRate: threeDWinRate,
                createdAt: createdAt,
                updatedAt: updatedAt,
                agentId: agentId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserTable,
      UserData,
      $$UserTableFilterComposer,
      $$UserTableOrderingComposer,
      $$UserTableAnnotationComposer,
      $$UserTableCreateCompanionBuilder,
      $$UserTableUpdateCompanionBuilder,
      (UserData, BaseReferences<_$AppDatabase, $UserTable, UserData>),
      UserData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CourseTableTableManager get course =>
      $$CourseTableTableManager(_db, _db.course);
  $$UserTableTableManager get user => $$UserTableTableManager(_db, _db.user);
}
