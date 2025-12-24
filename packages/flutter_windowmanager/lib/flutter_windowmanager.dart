library flutter_windowmanager;

import 'dart:async';
import 'package:flutter/services.dart';

class FlutterWindowManager {
  static const MethodChannel _channel =
  MethodChannel('flutter_windowmanager');

  // دوال التحكم بالـ flags
  static Future<void> addFlags(int flags) async {
    await _channel.invokeMethod('addFlags', {'flags': flags});
  }

  static Future<void> clearFlags(int flags) async {
    await _channel.invokeMethod('clearFlags', {'flags': flags});
  }

  // تعريف بعض الـ flags الشائعة
  static const int FLAG_SECURE = 0x00002000; // WindowsManager.LayoutParams.FLAG_SECURE
  static const int FLAG_KEEP_SCREEN_ON = 0x00000080;
  static const int FLAG_DISMISS_KEYGUARD = 0x00400000;
// ممكن تضيفي أي flags ثانية محتاجاها
}
