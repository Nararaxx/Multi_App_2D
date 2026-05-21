import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/providers/fcm_token_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await LocalStorage.init();

  if (LocalStorage.isNotificationEnabled()) {
    PushNotificationService.showNotificationFromBackground(message);
  }
}

class PushNotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
        'high_importance_channel',
        'High Importance Notifications',
        description: 'This channel is used for important notifications.',
        importance: Importance.max,
        playSound: true,
      );

  static Future<void> initialize(ProviderContainer container) async {
    await _fcm.requestPermission();
    await _initializeLocalNotifications();

    String? token = await _fcm.getToken();
    if (token != null) {
      await _saveAndSyncToken(container, token);
    }

    _fcm.onTokenRefresh.listen((newToken) async {
      await _saveAndSyncToken(container, newToken);
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationClick(message);
    });

    RemoteMessage? initialMessage = await _fcm.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationClick(initialMessage);
    }
  }

  static Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iOSSettings =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iOSSettings,
    );

    await _localNotificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        debugPrint('Foreground Notification Clicked: ${response.payload}');
      },
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_androidChannel);
  }

  static void _showLocalNotification(RemoteMessage message) {
    if (!LocalStorage.isNotificationEnabled()) return;
    String? title = message.notification?.title ?? message.data['title'];
    String? body = message.notification?.body ?? message.data['body'];

    if (title == null && body == null) return;

    const AndroidBitmap<Object> largeIconBitmap = DrawableResourceAndroidBitmap(
      '@mipmap/ic_launcher',
    );

    _localNotificationsPlugin.show(
      id: message.hashCode,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          channelDescription: _androidChannel.description,
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          playSound: true,
          largeIcon: largeIconBitmap,
        ),
        iOS: const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      ),
      payload: message.data.toString(),
    );
  }

  static void showNotificationFromBackground(RemoteMessage message) {
    _showLocalNotification(message);
  }

  static void _handleNotificationClick(RemoteMessage message) {
    debugPrint("Routing or Click Logics here: ${message.data}");
  }

  static Future<void> _saveAndSyncToken(
    ProviderContainer container,
    String token,
  ) async {
    await LocalStorage.saveFCMToken(token);
    container.read(fcmTokenProvider.notifier).state = token;
    debugPrint("FCM Token Synced: $token");
  }
}