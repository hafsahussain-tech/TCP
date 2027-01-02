import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:supabase_flutter/supabase_flutter.dart';

class PushRegistrationService {
  static String? _fid;

  static void start() {
    final messaging = FirebaseMessaging.instance;

    messaging.onRegistered.listen(
      (fid) async {
        _fid = fid;
        await _save();
      },
      onError: (Object e) => debugPrint('Push error: $e'),
    );

    Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
      if (data.session == null) return;
      if (data.event != AuthChangeEvent.initialSession &&
          data.event != AuthChangeEvent.signedIn) {
        return;
      }
      try {
        await messaging.requestPermission();
        await messaging.register();
      } catch (e) {
        debugPrint('Push error: $e');
      }
    }, onError: (Object e) => debugPrint('Auth error: $e'));
  }

  static Future<void> _save() async {
    final client = Supabase.instance.client;
    if (_fid == null || client.auth.currentUser == null) return;
    try {
      await client.rpc('register_device', params: {'p_fid': _fid});
      debugPrint('Push device saved: $_fid');
    } catch (e) {
      debugPrint('Push save error: $e');
    }
  }

  // Logout se pehle, taake is phone par purane user ke alert na aayein
  static Future<void> remove() async {
    if (_fid == null) return;
    try {
      await Supabase.instance.client
          .rpc('remove_device', params: {'p_fid': _fid});
    } catch (e) {
      debugPrint('Push remove error: $e');
    }
  }
}