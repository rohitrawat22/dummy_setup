import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Enum for Snackbar types
enum SnackbarType { success, error, warning }

class AppMessage {
  /// Shows a GetX Snackbar with different styles based on [SnackbarType]
  static void show({
    required String title,
    required String message,
    required SnackbarType type,
    int durationSeconds = 2,
  }) {
    Color bgColor;
    IconData icon;

    switch (type) {
      case SnackbarType.success:
        bgColor = Colors.green;
        icon = Icons.check_circle;
        break;
      case SnackbarType.error:
        bgColor = Colors.red;
        icon = Icons.error;
        break;
      case SnackbarType.warning:
        bgColor = Colors.amber;
        icon = Icons.warning;
        break;
    }

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(12),
      backgroundColor: bgColor.withOpacity(0.9),
      colorText: Colors.white,
      borderRadius: 10,
      duration: Duration(seconds: durationSeconds),
      icon: Icon(icon, color: Colors.white, size: 28),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOutBack,
    );
  }
}
