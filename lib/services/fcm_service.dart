import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../firebase_options.dart';

/// Handler harus berupa fungsi top-level.
/// Dipanggil ketika notifikasi diterima saat aplikasi background.
@pragma('vm:entry-point')
Future<void> fcmBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPrint('FCM background: ${message.messageId}');
}

class FcmService {
  FcmService._();

  static final FcmService instance = FcmService._();

  static const String topik = 'semua_karyawan';

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'hr_notifikasi',
    'Notifikasi HR',
    description: 'Notifikasi dari Aplikasi HR',
    importance: Importance.high,
  );

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  final FlutterLocalNotificationsPlugin _lokal =
      FlutterLocalNotificationsPlugin();

  /// Inisialisasi seluruh layanan FCM.
  Future<void> init() async {
    // Meminta izin notifikasi.
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    // Inisialisasi notifikasi lokal.
    await _lokal.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );

    // Membuat channel notifikasi Android.
    await _lokal
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);

    // Notifikasi saat aplikasi sedang terbuka.
    FirebaseMessaging.onMessage.listen(_tampilkan);

    // Notifikasi ditekan saat aplikasi background.
    FirebaseMessaging.onMessageOpenedApp.listen(_dibuka);

    // Notifikasi ditekan saat aplikasi sebelumnya tertutup.
    final RemoteMessage? awal = await _fcm.getInitialMessage();

    if (awal != null) {
      _dibuka(awal);
    }

    // Berlangganan topic semua karyawan.
    await _fcm.subscribeToTopic(topik);

    // Memperbarui token jika token berubah.
    _fcm.onTokenRefresh.listen((_) {
      simpanToken();
    });
  }

  /// Mengambil dan menyimpan token FCM pengguna.
  Future<String?> simpanToken() async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    final String? token = await _fcm.getToken();

    if (uid == null || token == null) {
      return token;
    }

    await FirebaseFirestore.instance.collection('fcm_tokens').doc(uid).set({
      'token': token,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return token;
  }

  /// Menampilkan notifikasi lokal saat aplikasi terbuka.
  Future<void> _tampilkan(RemoteMessage message) async {
    final RemoteNotification? n = message.notification;

    if (n == null) return;

    await _lokal.show(
      id: message.hashCode,
      title: n.title,
      body: n.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      payload: message.data['tipe'] as String?,
    );
  }

  /// Menangani ketika notifikasi ditekan.
  void _dibuka(RemoteMessage message) {
    debugPrint('Notifikasi dibuka');
    debugPrint('Data notifikasi: ${message.data}');

    // Navigasi berdasarkan tipe notifikasi
    // dapat ditambahkan pada pengembangan berikutnya.
  }

  /// Menghapus langganan topic dan token saat logout.
  Future<void> logout() async {
    await _fcm.unsubscribeFromTopic(topik);
    await _fcm.deleteToken();
  }
}
