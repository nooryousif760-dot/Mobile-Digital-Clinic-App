import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app_controller.dart';
import '../core/app_theme.dart';
import '../core/models.dart';

class ClinicButton extends StatelessWidget {
  const ClinicButton({
    required this.label,
    this.icon,
    this.onPressed,
    this.secondary = false,
    this.danger = false,
    this.expand = true,
    super.key,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool secondary;
  final bool danger;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 9)],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
    if (secondary) {
      return OutlinedButton(onPressed: onPressed, child: child);
    }
    return FilledButton(
      onPressed: onPressed,
      style: danger
          ? FilledButton.styleFrom(backgroundColor: ClinicColors.danger)
          : null,
      child: child,
    );
  }
}

class ClinicCard extends StatelessWidget {
  const ClinicCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Card(
      color: color,
      child: Padding(padding: padding, child: child),
    );
    if (onTap == null) return card;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: card,
    );
  }
}

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher(this.controller, {this.compact = false, super.key});

  final AppController controller;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    Widget item(String label, AppLanguage language) {
      final active = controller.language == language;
      return InkWell(
        onTap: () => controller.setLanguage(language),
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 9 : 14,
            vertical: compact ? 7 : 9,
          ),
          decoration: BoxDecoration(
            color: active ? ClinicColors.brand : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : const Color(0xFF718187),
              fontWeight: FontWeight.w800,
              fontSize: compact ? 10 : 12,
            ),
          ),
        ),
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.92),
        border: Border.all(color: ClinicColors.border),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            item('العربية', AppLanguage.ar),
            item('English', AppLanguage.en),
          ],
        ),
      ),
    );
  }
}

class Brand extends StatelessWidget {
  const Brand(this.controller, {this.compact = false, super.key});

  final AppController controller;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final size = compact ? 42.0 : 58.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0C9585), Color(0xFF087064)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(LucideIcons.ambulance, color: Colors.white, size: size / 2),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                controller.text(
                  'العيادة الرقمية المتنقلة',
                  'Mobile Digital Clinic',
                ),
                style: TextStyle(
                  fontSize: compact ? 13 : 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                'MOBILE DIGITAL CLINIC',
                style: TextStyle(
                  color: ClinicColors.brand,
                  fontSize: 10,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ClinicAppBar extends StatelessWidget {
  const ClinicAppBar({
    required this.controller,
    required this.title,
    this.subtitle,
    this.back,
    this.showMenu = false,
    super.key,
  });

  final AppController controller;
  final String title;
  final String? subtitle;
  final VoidCallback? back;
  final bool showMenu;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      color: ClinicColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          LanguageSwitcher(controller, compact: true),
          const SizedBox(width: 7),
          if (back != null || showMenu)
            IconButton(
              onPressed: back ?? () => controller.toggleMenu(true),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: ClinicColors.border),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: Icon(back != null ? LucideIcons.arrowLeft : LucideIcons.menu),
            ),
        ],
      ),
    );
  }
}

class ListPage extends StatelessWidget {
  const ListPage({
    required this.controller,
    required this.title,
    required this.children,
    this.subtitle,
    this.bottomNav,
    this.back,
    this.showMenu = false,
    super.key,
  });

  final AppController controller;
  final String title;
  final String? subtitle;
  final List<Widget> children;
  final AppScreen? bottomNav;
  final VoidCallback? back;
  final bool showMenu;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ClinicColors.mist,
      body: SafeArea(
        child: Column(
          children: [
            ClinicAppBar(
              controller: controller,
              title: title,
              subtitle: subtitle,
              back: back ??
                  (bottomNav == null
                      ? () => controller.navigate(controller.roleDestination)
                      : null),
              showMenu: showMenu,
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  20,
                  5,
                  20,
                  bottomNav == null ? 28 : 100,
                ),
                children: children,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:
          bottomNav == null ? null : PatientBottomNav(controller, bottomNav!),
    );
  }
}

class PatientBottomNav extends StatelessWidget {
  const PatientBottomNav(this.controller, this.active, {super.key});

  final AppController controller;
  final AppScreen active;

  @override
  Widget build(BuildContext context) {
    final items = [
      (AppScreen.home, LucideIcons.house, controller.text('الرئيسية', 'Home')),
      (
        AppScreen.appointments,
        LucideIcons.calendarDays,
        controller.text('المواعيد', 'Appointments'),
      ),
      (
        AppScreen.record,
        LucideIcons.fileHeart,
        controller.text('السجل', 'Records'),
      ),
      (
        AppScreen.notifications,
        LucideIcons.bell,
        controller.text('التنبيهات', 'Alerts'),
      ),
      (
        AppScreen.profile,
        LucideIcons.circleUser,
        controller.text('الحساب', 'Profile'),
      ),
    ];
    return NavigationBar(
      selectedIndex: items.indexWhere((item) => item.$1 == active),
      onDestinationSelected: (index) => controller.navigate(items[index].$1),
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFDDF7F1),
      destinations: [
        for (final item in items)
          NavigationDestination(icon: Icon(item.$2), label: item.$3),
      ],
    );
  }
}

class ClinicField extends StatelessWidget {
  const ClinicField({
    required this.label,
    required this.hint,
    this.icon,
    this.controller,
    this.password = false,
    this.enabled = true,
    this.error,
    this.maxLines = 1,
    this.keyboardType,
    super.key,
  });

  final String label;
  final String hint;
  final IconData? icon;
  final TextEditingController? controller;
  final bool password;
  final bool enabled;
  final String? error;
  final int maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: password,
          enabled: enabled,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            errorText: error,
            prefixIcon: icon == null ? null : Icon(icon, size: 20),
            suffixIcon: password ? const Icon(LucideIcons.eye, size: 20) : null,
          ),
        ),
      ],
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill(this.label, {this.tone = StatusTone.teal, super.key});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      StatusTone.teal => (ClinicColors.successSoft, ClinicColors.brandDark),
      StatusTone.amber => (
          ClinicColors.warningSoft,
          const Color(0xFF966200),
        ),
      StatusTone.red => (ClinicColors.dangerSoft, const Color(0xFFBB2941)),
      StatusTone.slate => (
          const Color(0xFFEEF2F5),
          ClinicColors.muted,
        ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

enum StatusTone { teal, amber, red, slate }

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {this.trailing, this.onTrailing, super.key});

  final String title;
  final String? trailing;
  final VoidCallback? onTrailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          if (trailing != null)
            TextButton(onPressed: onTrailing, child: Text(trailing!)),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SoftIcon(icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: ClinicColors.muted,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 3),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ],
    );
  }
}

class SoftIcon extends StatelessWidget {
  const SoftIcon(this.icon, {this.color = ClinicColors.brand, super.key});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color.withOpacity(.11),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }
}

class SafeNote extends StatelessWidget {
  const SafeNote({
    required this.text,
    this.icon = LucideIcons.shieldCheck,
    this.warning = false,
    super.key,
  });

  final String text;
  final IconData icon;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final color =
        warning ? const Color(0xFF966200) : const Color(0xFF17665D);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: warning ? const Color(0xFFFFFAE9) : const Color(0xFFE5F7F3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: color, fontSize: 12, height: 1.7),
            ),
          ),
        ],
      ),
    );
  }
}

class PatientSummary extends StatelessWidget {
  const PatientSummary({
    required this.controller,
    this.trailing,
    super.key,
  });

  final AppController controller;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return ClinicCard(
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFDFF3EF),
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Text(
              'AM',
              style: TextStyle(
                color: ClinicColors.brandDark,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.text('أمينة محمد', 'Amina Mohammed'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'MDC-10442 • O+',
                  style: TextStyle(color: ClinicColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return ClinicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SoftIcon(icon),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(color: ClinicColors.muted, fontSize: 11),
          ),
          const SizedBox(height: 3),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 5,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                unit,
                style: const TextStyle(color: ClinicColors.muted, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SuccessView extends StatelessWidget {
  const SuccessView({
    required this.controller,
    required this.title,
    required this.detail,
    required this.onDone,
    super.key,
  });

  final AppController controller;
  final String title;
  final String detail;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: const Color(0xFFDBF6EE),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFECFAF7), width: 10),
                ),
                child: const Icon(
                  LucideIcons.check,
                  color: ClinicColors.brand,
                  size: 42,
                ),
              ),
              const SizedBox(height: 26),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                detail,
                textAlign: TextAlign.center,
                style: const TextStyle(color: ClinicColors.muted, height: 1.7),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ClinicButton(
                  label: controller.text(
                    'العودة إلى سجل المريض',
                    'Back to Patient Record',
                  ),
                  onPressed: onDone,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
