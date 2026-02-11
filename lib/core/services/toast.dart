import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

enum ToastType { success, error, warning, info }

class AppToast {
  AppToast._();

  static void show({
    required String message,
    ToastType type = ToastType.info,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Toast length = Toast.LENGTH_SHORT,
    double fontSize = 14,
  }) {
    Fluttertoast.showToast(
      msg: _icon(type) + "  " + message,
      toastLength: length,
      gravity: gravity,
      backgroundColor: _bg(type),
      textColor: Colors.white,
      fontSize: fontSize,
      timeInSecForIosWeb: 2,
    );
  }

  // -------- PRESET METHODS ----------
  static void success(String msg) =>
      show(message: msg, type: ToastType.success);

  static void error(String msg) =>
      show(message: msg, type: ToastType.error, length: Toast.LENGTH_LONG);

  static void warning(String msg) =>
      show(message: msg, type: ToastType.warning);

  static void info(String msg) => show(message: msg, type: ToastType.info);

  // -------- STYLE HELPERS ----------
  static String _icon(ToastType type) {
    switch (type) {
      case ToastType.success:
        return "✅";
      case ToastType.error:
        return "❌";
      case ToastType.warning:
        return "⚠️";
      case ToastType.info:
      default:
        return "ℹ️";
    }
  }

  static Color _bg(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const Color(0xFF2E7D32); // dark green
      case ToastType.error:
        return const Color(0xFFC62828); // dark red
      case ToastType.warning:
        return const Color(0xFFF9A825); // amber
      case ToastType.info:
      default:
        return const Color(0xFF263238); // blue-grey
    }
  }

  static void cancel() => Fluttertoast.cancel();
}
