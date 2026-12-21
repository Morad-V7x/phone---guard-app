import 'package:flutter/material.dart';

import '../state/guard_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({required this.controller, super.key});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 28),
      children: [
        const AppPageHeader(
          eyebrow: 'القسم 04',
          title: 'الإعدادات',
          subtitle: 'ضبط التنبيهات وطريقة عمل التطبيق.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'التنبيهات'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      value: controller.notificationsEnabled,
                      onChanged: controller.setNotificationsEnabled,
                      secondary: const Icon(Icons.notifications_outlined, color: AppColors.teal),
                      title: const Text('إشعارات التطبيق'),
                      subtitle: const Text('السماح بالتنبيهات المحلية واختبارها داخل السجل.'),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    SwitchListTile.adaptive(
                      value: controller.vibrationEnabled,
                      onChanged: controller.setVibrationEnabled,
                      secondary: const Icon(Icons.vibration_rounded, color: AppColors.teal),
                      title: const Text('تفضيل الاهتزاز'),
                      subtitle: const Text('يُحفظ كتفضيل للتنبيهات الأصلية عند ربط Android.'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionTitle(title: 'الاستمرارية'),
              Card(
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      value: controller.batteryReminderEnabled,
                      onChanged: controller.setBatteryReminderEnabled,
                      secondary: const Icon(Icons.battery_saver_outlined, color: AppColors.teal),
                      title: const Text('تذكير البطارية'),
                      subtitle: const Text('نبّهني لمراجعة تحسين البطارية.'),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      leading: const Icon(Icons.settings_suggest_outlined, color: AppColors.teal),
                      title: const Text('مراجعة إعدادات البطارية'),
                      subtitle: const Text('خطوة مهمة لاستمرارية خدمة Android.'),
                      trailing: const Icon(Icons.chevron_left_rounded),
                      onTap: () => _showBatteryDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const SectionTitle(title: 'حول التطبيق'),
              Card(
                child: Column(
                  children: [
                    const ListTile(
                      leading: Icon(Icons.shield_outlined, color: AppColors.teal),
                      title: Text('Sentinel Guard'),
                      subtitle: Text('نسخة واجهة الحراسة 1.0.0'),
                    ),
                    const Divider(height: 1, indent: 16, endIndent: 16),
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined, color: AppColors.teal),
                      title: const Text('الخصوصية والشفافية'),
                      subtitle: const Text('السجل محلي داخل حالة التطبيق في هذه النسخة.'),
                      trailing: const Icon(Icons.chevron_left_rounded),
                      onTap: () => _showPrivacyDialog(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const _SettingsFooter(),
            ],
          ),
        ),
      ],
    );
  }

  void _showBatteryDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مراجعة البطارية'),
        content: const Text(
          'افتح إعدادات النظام، ابحث عن حارس الهاتف، ثم اسمح له بالعمل في الخلفية إذا كان جهازك يوقف التطبيقات تلقائياً. قد تختلف الخطوات حسب الشركة المصنعة.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('فهمت')),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الخصوصية والشفافية'),
        content: const Text(
          'هذه الواجهة لا تجمع بياناتك ولا تدّعي فحص الهاتف تلقائياً. التنبيهات الحالية محاكاة محلية، وسيتم ربط أي مصدر رصد حقيقي بشكل صريح في إصدار لاحق.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إغلاق')),
        ],
      ),
    );
  }
}

class _SettingsFooter extends StatelessWidget {
  const _SettingsFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE5EEEC)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lock_outline_rounded, color: AppColors.teal, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'نصمم الحراسة بوضوح: ما هو متاح يظهر لك، وما يحتاج صلاحيات نظام يبقى معلناً بدل إعطاء إحساس زائف بالأمان.',
              style: TextStyle(color: AppColors.muted, fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
