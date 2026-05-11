import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/providers/fcm_token_provider.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PushNotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  static Future<void> initialize(ProviderContainer container) async {
    await _fcm.requestPermission();

    // ၁။ Initial Token ယူခြင်း
    String? token = await _fcm.getToken();
    if (token != null) {
      await _saveAndSyncToken(container, token);
    }

    // ၂။ Refresh ဖြစ်တာကို Listen လုပ်ခြင်း
    _fcm.onTokenRefresh.listen((newToken) async {
      await _saveAndSyncToken(container, newToken);
    });
  }

  static Future<void> _saveAndSyncToken(ProviderContainer container, String token) async {
    // LocalStorage မှာ သိမ်းမယ်
    await LocalStorage.saveFCMToken(token);
    
    // .notifier.state ကို သုံးပြီး provider ထဲက value ကို ပြောင်းမယ်
    container.read(fcmTokenProvider.notifier).state = token;
    
    debugPrint("FCM Token Synced: $token");
  }
}