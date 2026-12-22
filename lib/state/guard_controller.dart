import 'package:flutter/foundation.dart';

import '../models/security_alert.dart';

class GuardController extends ChangeNotifier {
  static const maxAlertCount = 50;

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
  int get warningCount =>
      _alerts.where((alert) => alert.severity == AlertSeverity.warning).length;
  int get criticalCount =>
      _alerts.where((alert) => alert.severity == AlertSeverity.critical).length;
  int get simulationCount => _alerts.where((alert) => alert.isSimulation).length;
  bool get canAddTestAlert => _isGuardEnabled && _notificationsEnabled;

  String get testAlertBlockReason {
    if (!_isGuardEnabled) return 'فعّل الحراسة أولاً حتى تختبر التنبيه.';
    if (!_notificationsEnabled) return 'فعّل إشعارات التطبيق حتى تختبر التنبيه.';
    return '';
  }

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

  /// Adds a local simulation only when guard and in-app notifications are enabled.
  /// Returns false when either setting intentionally blocks the simulation.
  bool addTestAlert() {
    if (!canAddTestAlert) return false;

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
    if (_alerts.length > maxAlertCount) {
      _alerts.removeLast();
    }
    notifyListeners();
    return true;
  }

  void clearSimulationAlerts() {
    final hadSimulations = _alerts.any((alert) => alert.isSimulation);
    if (!hadSimulations) return;
    _alerts.removeWhere((alert) => alert.isSimulation);
    notifyListeners();
  }
}
