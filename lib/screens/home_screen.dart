import 'package:flutter/material.dart';

import '../state/guard_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.controller,
    required this.onOpenSection,
    super.key,
  });

  final GuardController controller;
  final ValueChanged<int> onOpenSection;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const AppPageHeader(
          eyebrow: 'Sentinel Guard',
          title: 'هاتفك تحت المراقبة',
          subtitle: 'مركز واضح للحراسة والتنبيهات والإعدادات المهمة.',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _ProtectionHero(
            isEnabled: controller.isGuardEnabled,
            onToggle: controller.setGuardEnabled,
            onOpenGuard: () => onOpenSection(1),
          ),
        ),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(title: 'ملخص اليوم'),
              Row(
                children: [
                  Expanded(
                    child: MetricCard(
                      label: 'تنبيهات غير مقروءة',
                      value: '${controller.unreadCount}',
                      icon: Icons.notifications_active_outlined,
                      color: AppColors.amber,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MetricCard(
                      label: 'تنبيهات حرجة',
                      value: '${controller.criticalCount}',
                      icon: Icons.priority_high_rounded,
                      color: AppColors.red,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const SectionTitle(title: 'اختصارات سريعة'),
              Row(
                children: [
                  Expanded(
                    child: QuickActionTile(
                      label: 'إدارة الحراسة',
                      icon: Icons.shield_outlined,
                      onTap: () => onOpenSection(1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: QuickActionTile(
                      label: 'عرض التنبيهات',
                      icon: Icons.notifications_none_rounded,
                      onTap: () => onOpenSection(2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SectionTitle(
                title: 'آخر نشاط',
                action: TextButton(
                  onPressed: () => onOpenSection(2),
                  child: const Text('كل التنبيهات'),
                ),
              ),
              _RecentActivityCard(controller: controller),
              const SizedBox(height: 18),
              _HonestStatusNote(isEnabled: controller.isGuardEnabled),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProtectionHero extends StatelessWidget {
  const _ProtectionHero({
    required this.isEnabled,
    required this.onToggle,
    required this.onOpenGuard,
  });

  final bool isEnabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback onOpenGuard;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isEnabled
              ? const [AppColors.tealDark, AppColors.teal]
              : const [Color(0xFF536666), Color(0xFF718380)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: (isEnabled ? AppColors.teal : Colors.black).withValues(alpha: 0.16),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  isEnabled ? Icons.shield_rounded : Icons.shield_outlined,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const Spacer(),
              Switch.adaptive(
                value: isEnabled,
                onChanged: onToggle,
                activeColor: Colors.white,
                activeTrackColor: Colors.white.withValues(alpha: 0.34),
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.white.withValues(alpha: 0.25),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            isEnabled ? 'الحراسة مفعّلة' : 'الحراسة متوقفة',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isEnabled
                ? 'كل إعدادات الحراسة الأساسية جاهزة للمراجعة.'
                : 'فعّل الحراسة لمتابعة الحالة والتنبيهات من مكان واحد.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 13,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonalIcon(
              onPressed: onOpenGuard,
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('تفاصيل الحراسة'),
              style: FilledButton.styleFrom(
                foregroundColor: AppColors.tealDark,
                backgroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard({required this.controller});

  final GuardController controller;

  @override
  Widget build(BuildContext context) {
    final alert = controller.latestAlert;
    if (alert == null) {
      return const Card(
        child: ListTile(
          leading: const CircleAvatar(
            backgroundColor: AppColors.mint,
            foregroundColor: AppColors.tealDark,
            child: Icon(Icons.check_rounded),
          ),
          title: const Text('لا يوجد نشاط بعد'),
          subtitle: const Text('ستظهر آخر المستجدات هنا عند توفرها.'),
        ),
      );
    }
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: const CircleAvatar(
          backgroundColor: AppColors.mint,
          foregroundColor: AppColors.tealDark,
          child: Icon(Icons.check_rounded),
        ),
        title: Text(alert.title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(alert.description, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        trailing: const Icon(Icons.chevron_left_rounded, color: AppColors.muted),
        onTap: () => controller.markAsRead(alert),
      ),
    );
  }
}

class _HonestStatusNote extends StatelessWidget {
  const _HonestStatusNote({required this.isEnabled});

  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline_rounded, color: AppColors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isEnabled
                  ? 'الحالة المعروضة هنا تخص وضع التطبيق. ربط خدمة Android المستمرة والإشعارات الأصلية يتم من طبقة النظام عند تجهيز نسخة Android الكاملة.'
                  : 'الحراسة متوقفة داخل التطبيق حالياً. يمكنك تفعيلها من البطاقة أعلاه.',
              style: const TextStyle(color: Color(0xFF245A85), fontSize: 12, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
