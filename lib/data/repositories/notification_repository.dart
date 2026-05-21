import 'package:base_2d3d_kit/data/local/app_database.dart';
import 'package:base_2d3d_kit/models/notification_model.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:drift/drift.dart';

class NotificationRepository {
  final AppDatabase _db;
  final ApiService _apiService;

  NotificationRepository(this._db, this._apiService);

  Future<List<NotificationModel>> fetchNotifications({required int page, int size = 20}) async {
    try {
      final response = await _apiService.get(
        '/user/notifications',
        queryParameters: {'page': page, 'size': size},
      );

      final List data = response.data["data"]["content"];
      final notificationList = data.map((e) => NotificationModel.fromJson(e)).toList();

      await _syncLocalDatabase(notificationList);

      return notificationList;
    } catch (e) {
      return await _fetchFromLocal(page: page, size: size);
    }
  }

  Future<void> _syncLocalDatabase(List<NotificationModel> notifications) async {
    await _db.batch((batch) {
      for (var noti in notifications) {
        batch.insert(
          _db.notifications,
          NotificationsCompanion.insert(
            id: Value(noti.id),
            version: Value.absentIfNull(noti.version),
            createdAt: Value.absentIfNull(noti.createdAt),
            updatedAt: Value.absentIfNull(noti.updatedAt),
            createdBy: Value.absentIfNull(noti.createdBy),
            updatedBy: Value.absentIfNull(noti.updatedBy),
            title: Value.absentIfNull(noti.title),
            content: Value.absentIfNull(noti.content),
            image: Value.absentIfNull(noti.image),
            notificationType: Value.absentIfNull(noti.notificationType),
            userId: Value.absentIfNull(noti.userId),
            sendNotificationId: Value.absentIfNull(noti.sendNotificationId),
            read: Value(noti.read),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  Future<List<NotificationModel>> _fetchFromLocal({required int page, required int size}) async {
    final query = _db.select(_db.notifications)
      ..orderBy([(t) => OrderingTerm(expression: t.id, mode: OrderingMode.desc)])
      ..limit(size, offset: page * size);

    final rows = await query.get();

    return rows.map((row) {
      return NotificationModel(
        id: row.id,
        version: row.version,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        createdBy: row.createdBy,
        updatedBy: row.updatedBy,
        title: row.title,
        content: row.content,
        image: row.image,
        notificationType: row.notificationType,
        userId: row.userId,
        sendNotificationId: row.sendNotificationId,
        read: row.read,
      );
    }).toList();
  }

  Future<void> markAsRead(int id) async {
    await _apiService.post('/user/notifications/$id/read');

    await (_db.update(_db.notifications)..where((t) => t.id.equals(id))).write(
      const NotificationsCompanion(read: Value(true)),
    );
  }

  Future<void> markAllAsRead() async {
    await _apiService.post('/user/notifications/read-all');

    await _db.update(_db.notifications).write(
      const NotificationsCompanion(read: Value(true)),
    );
  }
}