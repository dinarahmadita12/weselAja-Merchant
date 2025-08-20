import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'notification_service.dart';

class FirebaseMessagingService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterTts _tts = FlutterTts();

  static Future<void> initialize() async {
    // ✅ Minta izin notifikasi
    await _messaging.requestPermission();

    // ✅ Handler pesan saat aplikasi di foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
          '📩 Pesan diterima saat foreground: ${message.notification?.title}');

      final title = message.notification?.title ?? 'Notifikasi';
      final body = message.notification?.body ?? '';

      // Ambil teks suara dari data payload, jika ada
      final soundText = message.data['sound_text'] ?? body;

      // ✅ Tampilkan notifikasi lokal
      NotificationService.showNotification(title: title, body: body);

      // ✅ Putar suara TTS
      _speakTts(soundText);
    });

    // ✅ Handler saat pengguna klik notifikasi di tray
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('🔔 Pengguna membuka notifikasi dari tray');
      // Tambahkan navigasi ke halaman tertentu jika perlu
    });
  }

  static Future<void> _speakTts(String text) async {
    if (text.isEmpty) return;

    await _tts.stop(); // hentikan jika ada TTS sebelumnya
    await _tts.setLanguage("id-ID");
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.awaitSpeakCompletion(true); // tunggu sampai selesai
    await _tts.speak(text);
  }
}
