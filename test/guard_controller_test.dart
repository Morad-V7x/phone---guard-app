import 'package:flutter_test/flutter_test.dart';
import 'package:phone_guard/models/security_alert.dart';
import 'package:phone_guard/state/guard_controller.dart';

void main() {
  group('GuardController', () {
    test('starts with an enabled guard and seeded alerts', () {
      final controller = GuardController();

      expect(controller.isGuardEnabled, isTrue);
      expect(controller.alerts, isNotEmpty);
      expect(controller.unreadCount, greaterThan(0));

      controller.dispose();
    });

    test('can toggle guard state without losing alerts', () {
      final controller = GuardController();
      final initialCount = controller.alerts.length;

      controller.setGuardEnabled(false);

      expect(controller.isGuardEnabled, isFalse);
      expect(controller.alerts.length, initialCount);

      controller.dispose();
    });

    test('does not add a test alert when in-app notifications are disabled', () {
      final controller = GuardController();
      final initialCount = controller.alerts.length;

      controller.setNotificationsEnabled(false);

      expect(controller.addTestAlert(), isFalse);
      expect(controller.alerts.length, initialCount);

      controller.dispose();
    });

    test('does not add a test alert when guard is disabled', () {
      final controller = GuardController();
      final initialCount = controller.alerts.length;

      controller.setGuardEnabled(false);

      expect(controller.canAddTestAlert, isFalse);
      expect(controller.addTestAlert(), isFalse);
      expect(controller.alerts.length, initialCount);
      expect(controller.testAlertBlockReason, contains('الحراسة'));

      controller.dispose();
    });

    test('adds a clearly marked simulated alert', () {
      final controller = GuardController();
      final initialCount = controller.alerts.length;

      expect(controller.addTestAlert(), isTrue);

      expect(controller.alerts.length, initialCount + 1);
      expect(controller.alerts.first.isSimulation, isTrue);
      expect(controller.alerts.first.severity, AlertSeverity.critical);

      controller.dispose();
    });

    test('keeps the alert log within its configured limit', () {
      final controller = GuardController();

      for (var index = 0; index < GuardController.maxAlertCount + 10; index++) {
        controller.addTestAlert();
      }

      expect(controller.alerts.length, GuardController.maxAlertCount);
      expect(controller.alerts.first.isSimulation, isTrue);

      controller.dispose();
    });

    test('clears only simulated alerts', () {
      final controller = GuardController();

      controller.addTestAlert();
      controller.clearSimulationAlerts();

      expect(controller.alerts, hasLength(2));
      expect(controller.alerts.every((alert) => !alert.isSimulation), isTrue);

      controller.dispose();
    });

    test('marks every alert as read', () {
      final controller = GuardController();

      controller.markAllAsRead();

      expect(controller.unreadCount, 0);
      expect(controller.alerts.every((alert) => alert.isRead), isTrue);

      controller.dispose();
    });

    test('marks a single alert as read without changing the alert list', () {
      final controller = GuardController();
      final alert = controller.latestAlert!;
      final initialCount = controller.alerts.length;

      controller.markAsRead(alert);

      expect(alert.isRead, isTrue);
      expect(controller.alerts.length, initialCount);
      expect(controller.latestAlert, same(alert));

      controller.dispose();
    });
  });
}
