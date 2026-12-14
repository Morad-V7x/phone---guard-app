import 'package:flutter/material.dart';

import '../state/guard_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class GuardScreen extends StatelessWidget {
  const GuardScreen({required this.controller, super.key});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    final enabled = controller.isGuardEnabled;
    return ListView(
      padding: const EdgeInsets.only(bottom: 28),
      children: [
        AppPageHeader(
          eyebrow: 'القسم 02',
          title: 'إدارة الحراسة',
          subtitle: 'تحكم في الحالة، التنبيهات، والاستمرارية.',
          trailing: StatusPill(
            label: enabled ? 'مفعّلة' : 'متوقفة',
            isActive: enabled,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _GuardStatusCard(controller: controller),
              const SizedBox(height: 18),
              const Align(
                alignment: Alignment.centerRight,
                child: SectionTitle(title: 'ماذا تراقب الحراسة؟'),
              ),
              _FeatureTile(
                icon: Icons.notifications_active_outlined,
                title: 'تنبيهات واضحة',
                description: 'يجمع التطبيق التنبيهات في سجل واحد يسهل مراجعته.',
                enabled: enabled,
              ),
              const SizedBox(height: 10),
              _FeatureTile(
                icon: Icons.battery_saver_outlined,
                title: 'الاستمرارية',
                description: 'راجع إعدادات البطارية حتى لا يقيّد النظام نشاط التطبيق.',
                enabled: enabled,
              ),
              const SizedBox(height: 10),
              _FeatureTile(
                icon: Icons.verified_user_outlined,
                title: 'وضوح المصدر',
                description: 'لا يدّعي التطبيق اكتشاف البرمجيات الخبيثة دون مصدر رصد حقيقي.',
                enabled: enabled,
              ),
              const SizedBox(height: 18),
              _ServiceNotice(enabled: enabled),
            ],
          ),
        ),
      ],
    );
  }
}

class _GuardStatusCard extends StatelessWidget {
  const _GuardStatusCard({required this.controller});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    final enabled = controller.isGuardEnabled;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: enabled ? AppColors.mint : const Color(0xFFE9EFEE),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(
                enabled ? Icons.shield_rounded : Icons.shield_outlined,
                color: enabled ? AppColors.tealDark : AppColors.muted,
                size: 29,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('وضع الحراسة', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    enabled ? 'الحالة مفعّلة داخل التطبيق' : 'قم بالتفعيل للبدء',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: enabled,
              onChanged: controller.setGuardEnabled,
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.enabled,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: enabled ? AppColors.mint : const Color(0xFFE9EFEE),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: enabled ? AppColors.teal : AppColors.muted),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(description),
        ),
      ),
    );
  }
}

class _ServiceNotice extends StatelessWidget {
  const _ServiceNotice({required this.enabled});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF4D69D)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline_rounded, color: AppColors.amber),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              enabled
                  ? 'الزر الحالي يدير حالة الواجهة فقط. لإطلاق حراسة حقيقية في الخلفية، يجب ربط Foreground Service وصلاحيات Android في نسخة الإنتاج.'
                  : 'فعّل الحراسة عندما تكون مستعداً لمراجعة حالتها وإعداداتها.',
              style: const TextStyle(color: Color(0xFF7A4A00), fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
