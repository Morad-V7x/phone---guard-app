import 'package:flutter/material.dart';

import '../models/security_alert.dart';
import '../state/guard_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({required this.controller, super.key});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 28),
      children: [
        AppPageHeader(
          eyebrow: 'القسم 03',
          title: 'سجل التنبيهات',
          subtitle: controller.unreadCount == 0
              ? 'كل التنبيهات تمت مراجعتها.'
              : 'لديك ${controller.unreadCount} تنبيه غير مقروء.',
          trailing: controller.unreadCount > 0
              ? IconButton(
                  tooltip: 'تحديد الكل كمقروء',
                  onPressed: controller.markAllAsRead,
                  icon: const Icon(Icons.done_all_rounded),
                )
              : null,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _AlertSummary(controller: controller),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: () {
                    controller.addTestAlert();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تمت إضافة تنبيه تجريبي إلى السجل.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(Icons.notification_add_outlined),
                  label: const Text('اختبار تنبيه مشبوه'),
                ),
              ),
              const SizedBox(height: 16),
              if (controller.alerts.isEmpty)
                const _EmptyAlerts()
              else
                  ...controller.alerts.map(
                    (alert) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                    child: _AlertCard(alert: alert, controller: controller),
                    ),
                  ),
              const SizedBox(height: 6),
              const _SimulationNote(),
            ],
          ),
        ),
      ],
    );
  }
}

class _AlertSummary extends StatelessWidget {
  const _AlertSummary({required this.controller});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryChip(
            value: '${controller.unreadCount}',
            label: 'غير مقروء',
            color: AppColors.amber,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryChip(
            value: '${controller.warningCount}',
            label: 'مراجعة',
            color: AppColors.blue,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _SummaryChip(
            value: '${controller.criticalCount}',
            label: 'حرج',
            color: AppColors.red,
          ),
        ),
      ],
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({required this.value, required this.label, required this.color});

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.alert, required this.controller});

  final SecurityAlert alert;
  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(alert.severity);
    return Card(
      color: alert.isRead ? Colors.white : style.background,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        leading: Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: style.iconBackground,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(style.icon, color: style.color),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(alert.title, style: Theme.of(context).textTheme.titleMedium),
            ),
            if (!alert.isRead)
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: style.color, shape: BoxShape.circle),
              ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text('${alert.description}\n${_relativeTime(alert.createdAt)}'),
        ),
        onTap: () => controller.markAsRead(alert),
      ),
    );
  }

  _AlertStyle _styleFor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.info:
        return const _AlertStyle(
          color: AppColors.teal,
          background: AppColors.mint,
          iconBackground: Color(0xFFCBEAE4),
          icon: Icons.info_outline_rounded,
        );
      case AlertSeverity.warning:
        return const _AlertStyle(
          color: AppColors.amber,
          background: AppColors.amberSoft,
          iconBackground: Color(0xFFFFE5B3),
          icon: Icons.warning_amber_rounded,
        );
      case AlertSeverity.critical:
        return const _AlertStyle(
          color: AppColors.red,
          background: AppColors.redSoft,
          iconBackground: Color(0xFFFFD1CC),
          icon: Icons.priority_high_rounded,
        );
    }
  }

  String _relativeTime(DateTime date) {
    final elapsed = DateTime.now().difference(date);
    if (elapsed.inMinutes < 1) return 'الآن';
    if (elapsed.inMinutes < 60) return 'منذ ${elapsed.inMinutes} دقيقة';
    if (elapsed.inHours < 24) return 'منذ ${elapsed.inHours} ساعة';
    return 'منذ ${elapsed.inDays} يوم';
  }
}

class _AlertStyle {
  const _AlertStyle({
    required this.color,
    required this.background,
    required this.iconBackground,
    required this.icon,
  });

  final Color color;
  final Color background;
  final Color iconBackground;
  final IconData icon;
}

class _EmptyAlerts extends StatelessWidget {
  const _EmptyAlerts();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          children: [
            const Icon(Icons.notifications_off_outlined, size: 42, color: AppColors.muted),
            const SizedBox(height: 12),
            Text('لا توجد تنبيهات', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 5),
            const Text('سيظهر أي نشاط هنا عندما يتوفر مصدر رصد فعلي.'),
          ],
        ),
      ),
    );
  }
}

class _SimulationNote extends StatelessWidget {
  const _SimulationNote();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 8),
      child: Text(
        'ملاحظة: زر الاختبار يحاكي تنبيهاً فقط ولا يعني اكتشاف برمجية خبيثة حقيقية.',
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColors.muted, fontSize: 11, height: 1.4),
      ),
    );
  }
}
