import 'package:flutter/foundation.dart';

import '../models/security_alert.dart';

class GuardController extends ChangeNotifier {
  GuardController()
      : _alerts = [
          SecurityAlert(
            title: 'الحراسة جاهزة',
            description: 'تم تشغيل وضع الحراسة داخل التطبيق بنجاح.',
            createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
            severity: AlertSeverity.info,
            isRead: true,
          ),
          SecurityAlert(
            title: 'تذكير بإعدادات البطارية',
            description: 'راجع تحسين البطارية حتى لا يوقف النظام المراقبة في الخلفية.',
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            severity: AlertSeverity.warning,
          ),
        ];

  bool _isGuardEnabled = true;
  bool _notificationsEnabled = true;
  bool _vibrationEnabled = true;
  bool _batteryReminderEnabled = true;
  final List<SecurityAlert> _alerts;

  bool get isGuardEnabled => _isGuardEnabled;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get batteryReminderEnabled => _batteryReminderEnabled;
  List<SecurityAlert> get alerts => List.unmodifiable(_alerts);
  int get unreadCount => _alerts.where((alert) => !alert.isRead).length;
  int get warningCount => _alerts
      .where((alert) => alert.severity == AlertSeverity.warning)
      .length;
  int get criticalCount => _alerts
      .where((alert) => alert.severity == AlertSeverity.critical)
      .length;

  SecurityAlert? get latestAlert => _alerts.isEmpty ? null : _alerts.first;

  void setGuardEnabled(bool value) {
    if (_isGuardEnabled == value) return;
    _isGuardEnabled = value;
    notifyListeners();
  }

  void setNotificationsEnabled(bool value) {
    if (_notificationsEnabled == value) return;
    _notificationsEnabled = value;
    notifyListeners();
  }

  void setVibrationEnabled(bool value) {
    if (_vibrationEnabled == value) return;
    _vibrationEnabled = value;
    notifyListeners();
  }

  void setBatteryReminderEnabled(bool value) {
    if (_batteryReminderEnabled == value) return;
    _batteryReminderEnabled = value;
    notifyListeners();
  }

  void markAllAsRead() {
    if (unreadCount == 0) return;
    for (final alert in _alerts) {
      alert.isRead = true;
    }
    notifyListeners();
  }

  void markAsRead(SecurityAlert alert) {
    if (alert.isRead) return;
    alert.isRead = true;
    notifyListeners();
  }

  void addTestAlert() {
    _alerts.insert(
      0,
      SecurityAlert(
        title: 'تنبيه مشبوه تجريبي',
        description: 'هذا تنبيه محاكاة للتأكد من أن واجهة التنبيهات تعمل.',
        createdAt: DateTime.now(),
        severity: AlertSeverity.critical,
        isSimulation: true,
      ),
    );
    notifyListeners();
  }
}
