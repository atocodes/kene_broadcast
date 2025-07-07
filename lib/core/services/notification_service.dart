import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class NotificationService {
  static Duration autoCloseDuration = Duration(seconds: 5);
  static void showSuccess(String? message) {
    toastification.show(
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      description: Text(message ?? "Success"),
      autoCloseDuration: autoCloseDuration,
    );
  }

  static void showError(String? message) {
    toastification.show(
      type: ToastificationType.error,
      style: ToastificationStyle.fillColored,
      title: Text("Error!!"),
      description: Text(message ?? ""),
      autoCloseDuration: autoCloseDuration,
    );
  }

  static void showInfo(String? content) {
    toastification.show(
      type: ToastificationType.info,
      style: ToastificationStyle.fillColored,
      description: Text(content ?? "Info"),
      autoCloseDuration: autoCloseDuration,
    );
  }

  static void showWarning(String? content) {
    toastification.show(
      type: ToastificationType.warning,
      style: ToastificationStyle.fillColored,
      description: Text(content ?? "Warning"),
      autoCloseDuration: autoCloseDuration,
    );
  }
}
