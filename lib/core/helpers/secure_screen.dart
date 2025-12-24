import 'package:flutter/material.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';

mixin SecureScreen<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    FlutterWindowManager.addFlags(
      FlutterWindowManager.FLAG_SECURE,
    );
  }

  @override
  void dispose() {
    FlutterWindowManager.clearFlags(
      FlutterWindowManager.FLAG_SECURE,
    );
    super.dispose();
  }
}
