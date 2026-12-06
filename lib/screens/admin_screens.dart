import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app_controller.dart';
import '../core/app_theme.dart';
import '../core/models.dart';
import '../data/app_database.dart';
import '../widgets/clinic_widgets.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final stats = [
      (
        LucideIcons.users,
        controller.text('إجمالي المرضى', 'Total Patients'),
        '2,480',
        '+12%',
      ),
      (
        LucideIcons.calendarDays,
        controller.text('مواعيد اليوم', "Today's Appointments"),
        '84',
        '+8%',
      ),
      (
        LucideIcons.ambulance,
        controller.text('العيادات النشطة', 'Active Clinics'),
        '12',
        controller.text('من 15', 'of 15'),
      ),
      (
        LucideIcons.circleCheck,
        controller.text('نسبة الإنجاز', 'Completion Rate'),
        '91%',
        '+4%',
      ),
    ];
    final actions = [
      (
        LucideIcons.users,
        controller.text('المستخدمون', 'Users'),
        controller.text('2,620 حسابًا', '2,620 accounts'),
        null,
      ),
      (
        LucideIcons.stethoscope,
        controller.text('الطاقم الطبي', 'Medical Staff'),
        controller.text('48 عضوًا', '48 members'),
        null,
      ),
      (
        LucideIcons.calendarDays,
        controller.text('المواعيد', 'Appointments'),
        controller.text('الجدولة والمتابعة', 'Schedule and track'),
        null,
      ),
      (
        LucideIcons.navigation,
        controller.text('مسارات العيادات', 'Clinic Routes'),
        controller.text('12 مسارًا نشطًا', '12 active routes'),
        null,
      ),
      (
        LucideIcons.pill,
        controller.text('المخزون الدوائي', 'Medication Inventory'),
        controller.text('الكميات والتنبيهات', 'Stock and alerts'),
        AppScreen.inventory,
      ),
      (
        LucideIcons.chartBar,
        controller.text('التقارير', 'Reports'),
        controller.text('الأداء والإحصائيات', 'Performance and statistics'),
        AppScreen.reports,
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('لوحة الإدارة', 'Admin Dashboard'),
      subtitle: controller.text('نظرة عامة • اليوم', 'Overview • Today'),
      showMenu: true,
      children: [
        GridView.builder(
          itemCount: stats.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];
            return ClinicCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SoftIcon(item.$1),
                  const Spacer(),
                  Text(
                    item.$2,
                    style: const TextStyle(
                      color: ClinicColors.muted,
                      fontSize: 11,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        item.$3,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.$4,
                        style: const TextStyle(
                          color: ClinicColors.brand,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        SectionTitle(controller.text('الإدارة', 'Management')),
        GridView.builder(
          itemCount: actions.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: .98,
          ),
          itemBuilder: (context, index) {
            final item = actions[index];
            return ClinicCard(
              onTap: item.$4 == null
                  ? null
                  : () => controller.navigate(item.$4!),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SoftIcon(item.$1),
                  const Spacer(),
                  Text(
                    item.$2,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  Text(
                    item.$3,
                    style: const TextStyle(
                      color: ClinicColors.muted,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SectionTitle(
          controller.text('حالة أسطول العيادات', 'Mobile Clinic Fleet'),
        ),
        ClinicCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      controller.text(
                        '12 من 15 عيادة نشطة',
                        '12 of 15 clinics active',
                      ),
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  const StatusPill('80%'),
                ],
              ),
              const SizedBox(height: 14),
              LinearProgressIndicator(
                value: .8,
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class InventoryScreen extends StatelessWidget {
  const InventoryScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListPage(
      controller: controller,
      title: controller.text('المخزون الدوائي', 'Medication Inventory'),
      subtitle: controller.text(
        'متابعة الكميات والتنبيهات',
        'Track quantities and stock alerts',
      ),
      children: [
        SafeNote(
          warning: true,
          icon: LucideIcons.circleAlert,
          text: controller.text(
            'صنفان بحاجة إلى إعادة تزويد قريبًا.',
            'Two items need to be restocked soon.',
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          decoration: InputDecoration(
            hintText: controller.text('ابحث عن دواء...', 'Search medication...'),
            prefixIcon: const Icon(LucideIcons.search),
          ),
        ),
        const SizedBox(height: 14),
        FutureBuilder<List<Map<String, Object?>>>(
          future: AppDatabase.instance.medications(),
          builder: (context, snapshot) {
            final meds = snapshot.data ?? [];
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                for (final med in meds)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: ClinicCard(
                      child: Row(
                        children: [
                          const SoftIcon(
                            LucideIcons.pill,
                            color: Color(0xFF7055BD),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.isArabic
                                      ? '${med['name_ar']} ${med['strength']}'
                                      : '${med['name_en']} ${med['strength']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  '${controller.text('الكمية', 'Quantity')}: ${med['quantity']}',
                                  style: const TextStyle(
                                    color: ClinicColors.muted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _stockPill((med['quantity'] as int?) ?? 0),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _stockPill(int quantity) {
    if (quantity == 0) {
      return StatusPill(
        controller.text('غير متوفر', 'Out of Stock'),
        tone: StatusTone.red,
      );
    }
    if (quantity <= 15) {
      return StatusPill(
        controller.text('مخزون منخفض', 'Low Stock'),
        tone: StatusTone.amber,
      );
    }
    return StatusPill(controller.text('متوفر', 'In Stock'));
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    const values = [.45, .68, .54, .82, .62, .9, .75];
    return ListPage(
      controller: controller,
      title: controller.text('التقارير والإحصائيات', 'Reports & Statistics'),
      subtitle: controller.text('آخر 30 يومًا', 'Last 30 days'),
      children: [
        Row(
          children: [
            Expanded(
              child: MetricCard(
                icon: LucideIcons.users,
                label: controller.text('المرضى', 'Patients'),
                value: '2,480',
                unit: '+12%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MetricCard(
                icon: LucideIcons.calendarDays,
                label: controller.text('المواعيد', 'Appointments'),
                value: '1,842',
                unit: '+8%',
              ),
            ),
          ],
        ),
        SectionTitle(controller.text('الزيارات الأسبوعية', 'Weekly Visits')),
        ClinicCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.text('إجمالي الزيارات', 'Total Visits'),
                style: const TextStyle(color: ClinicColors.muted),
              ),
              const Text(
                '412',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < values.length; i++)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: 115 * values[i],
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFF29A999),
                                      ClinicColors.brand,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'SMTWTFS'[i],
                                style: const TextStyle(
                                  color: ClinicColors.muted,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionTitle(
          controller.text('حالة المواعيد', 'Appointment Status'),
        ),
        ClinicCard(
          child: Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const CircularProgressIndicator(
                      value: .76,
                      strokeWidth: 18,
                      backgroundColor: Color(0xFFFFE4A9),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '1,842',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        Text(
                          controller.text('موعد', 'appointments'),
                          style: const TextStyle(
                            color: ClinicColors.muted,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _legend(
                      ClinicColors.brand,
                      controller.text('مكتملة', 'Completed'),
                      '76%',
                    ),
                    _legend(
                      const Color(0xFFF1BF48),
                      controller.text('مجدولة', 'Scheduled'),
                      '17%',
                    ),
                    _legend(
                      const Color(0xFFE86478),
                      controller.text('ملغاة', 'Cancelled'),
                      '7%',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionTitle(controller.text('أداء العيادات', 'Clinic Performance')),
        for (final item in [
          (controller.text('العيادة 01 • حي النور', 'Clinic 01 • Al Noor'), .96),
          (controller.text('العيادة 04 • حي الأمل', 'Clinic 04 • Al Amal'), .91),
          (
            controller.text('العيادة 08 • وسط المدينة', 'Clinic 08 • Downtown'),
            .87,
          ),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ClinicCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.$1,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Text(
                        '${(item.$2 * 100).round()}%',
                        style: const TextStyle(
                          color: ClinicColors.brand,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: item.$2,
                    minHeight: 7,
                    borderRadius: BorderRadius.circular(9),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _legend(Color color, String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 7),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 11))),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
      );
}
