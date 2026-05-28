import 'package:base_2d3d_kit/data/local/app_database.dart';
import 'package:base_2d3d_kit/models/user_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/providers/fcm_token_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthRepository {
  final AppDatabase _db;
  final ApiService _api;
  final String? fcmToken;
  AuthRepository(this._api, this._db, this.fcmToken);

  Future<Map<String, String>> login(String email, String password) async {
    final response = await _api.post(
      '/user/auth/login',
      data: {
        'username': email,
        'password': password,
        'firebaseToken': fcmToken ?? "",
      },
    );
    return {
      'access': response.data['token'],
      'refresh': response.data['refreshToken'],
    };
  }

  Future<Map<String, String>> register(
    String username,
    String password,
    String confirmPassword,
    String phoneNumber,
    String? invitationCode,
  ) async {
    final response = await _api.post(
      '/user/auth/register',
      data: {
        'username': username,
        'password': password,
        'confirmPassword': confirmPassword,
        'phoneNumber': phoneNumber,
        'invitationCode': invitationCode,
        'firebaseToken': fcmToken ?? "",
      },
    );
    return {
      'access': response.data['token'],
      'refresh': response.data['refreshToken'],
    };
  }

  Future<Map<String, String>> updateProfile(
    String username,
    String phoneNumber,
    String oldPassword,
    String newPassword,
    String confirmPassword,
  ) async {
    final response = await _api.post(
      '/user/auth/edit-profile',
      data: {
        'username': username,
        'phoneNumber': phoneNumber,
        'oldPassword': oldPassword,
        'newPassword': newPassword,
        'confirmPassword': confirmPassword,
      },
    );
    return response.data;
  }

  Future<UserModel> fetchProfile() async {
    try {
      final response = await _api.get('/user/auth/me');
      final user = UserModel.fromJson(response.data["data"]);

      await _syncLocalDatabase(user);
      return user;
    } catch (e) {
      return await _fetchFromLocal();
    }
  }

  Future<void> _syncLocalDatabase(UserModel user) async {
    await _db.delete(_db.users).go();

    await _db
        .into(_db.users)
        .insertOnConflictUpdate(
          UsersCompanion.insert(
            id: user.id,
            username: user.username,
            phoneNumber: user.phoneNumber,
            invitedBy: Value(user.invitedBy),
            status: user.status,
            role: user.role,
            invitationCode: user.invitationCode,
            balance: Value(user.balance),
            twoDWinRate: Value(user.totalTwoDBetAmount),
            threeDWinRate: Value(user.totalThreeDBetAmount),
            createdAt: user.createdAt,
            updatedAt: Value(user.updatedAt),
            agentId: Value(user.agentId),
          ),
        );
  }

  Future<UserModel> _fetchFromLocal() async {
    final query = await _db.select(_db.users).get();
    if (query.isEmpty) throw Exception("No local user data found");

    final local = query.first;
    return UserModel(
      id: local.id,
      threeDWinRate: local.threeDWinRate,
      twoDWinRate: local.twoDWinRate,
      username: local.username,
      phoneNumber: local.phoneNumber,
      invitedBy: local.invitedBy,
      status: local.status,
      role: local.role,
      invitationCode: local.invitationCode,
      balance: local.balance,
      totalTwoDBetAmount: local.twoDWinRate,
      totalThreeDBetAmount: local.threeDWinRate,
      totalTwoDRewardAmount: local.totalTwoDRewardAmount,
      totalThreeDRewardAmount: local.totalThreeDRewardAmount,
      createdAt: local.createdAt,
      updatedAt: local.updatedAt,
      agentId: local.agentId,
    );
  }
}

final authRepositoryProvider = Provider((ref) {
  final db = ref.read(databaseProvider);
  final api = ref.read(apiServiceProvider);
  final fcmToken = ref.watch(fcmTokenProvider);

  return AuthRepository(api, db, fcmToken);
});
