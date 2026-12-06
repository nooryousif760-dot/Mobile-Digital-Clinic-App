import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app_controller.dart';
import '../core/app_theme.dart';
import '../core/models.dart';
import '../data/app_database.dart';
import '../widgets/clinic_widgets.dart';

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen(this.controller, {super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (
        AppScreen.appointments,
        LucideIcons.calendarDays,
        controller.text('مواعيدي', 'Appointments'),
        ClinicColors.brand,
      ),
      (
        AppScreen.record,
        LucideIcons.fileHeart,
        controller.text('السجل الطبي', 'Medical Record'),
        const Color(0xFF3676BD),
      ),
      (
        AppScreen.prescriptions,
        LucideIcons.pill,
        controller.text('الوصفات الطبية', 'Prescriptions'),
        const Color(0xFF7055BD),
      ),
      (
        AppScreen.labs,
        LucideIcons.testTube,
        controller.text('نتائج الفحوصات', 'Lab Results'),
        const Color(0xFFAE7200),
      ),
      (
        AppScreen.map,
        LucideIcons.mapPin,
        controller.text('موقع العيادة', 'Clinic Location'),
        const Color(0xFFC84158),
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('صباح الخير، أمينة', 'Good morning, Amina'),
      subtitle: controller.text(
        'نتمنى لك يومًا بصحة وعافية',
        'Wishing you a healthy day',
      ),
      showMenu: true,
      bottomNav: AppScreen.home,
      children: [
        _ConnectionIndicator(controller),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [ClinicColors.brand, ClinicColors.brandDark],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: ClinicColors.brand.withOpacity(.2),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StatusPill(
                controller.text('الموعد القادم', 'Next Appointment'),
              ),
              const SizedBox(height: 16),
              Text(
                controller.text('الأحد، 26 مايو', 'Sunday, May 26'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                controller.text(
                  '10:30 صباحًا • عيادة الفحص العام',
                  '10:30 AM • General Examination',
                ),
                style: const TextStyle(color: Color(0xFFD7F5F0)),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(
                    LucideIcons.mapPin,
                    color: Colors.white,
                    size: 17,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    controller.text(
                      'مركز حي النور الصحي',
                      'Al Noor Health Center',
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        ClinicButton(
          label: controller.text('حجز موعد جديد', 'Book an Appointment'),
          icon: LucideIcons.calendarDays,
          onPressed: () => controller.navigate(AppScreen.booking),
        ),
        SectionTitle(
          controller.text('خدماتي', 'My Services'),
          trailing: controller.text(
            'كل ما تحتاجه في مكان واحد',
            'Everything you need',
          ),
        ),
        GridView.builder(
          itemCount: actions.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.25,
          ),
          itemBuilder: (context, index) {
            final item = actions[index];
            return ClinicCard(
              onTap: () => controller.navigate(item.$1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SoftIcon(item.$2, color: item.$4),
                  const SizedBox(height: 11),
                  Text(
                    item.$3,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            );
          },
        ),
        SectionTitle(
          controller.text('آخر الإشعارات', 'Latest Notifications'),
          trailing: controller.text('عرض الكل', 'View all'),
          onTrailing: () => controller.navigate(AppScreen.notifications),
        ),
        ClinicCard(
          onTap: () => controller.navigate(AppScreen.map),
          child: InfoRow(
            icon: LucideIcons.ambulance,
            label: controller.text(
              'العيادة في طريقها إليك',
              'The clinic is on its way',
            ),
            value: controller.text(
              'الوصول المتوقع خلال 35 دقيقة',
              'Expected arrival in 35 minutes',
            ),
          ),
        ),
      ],
    );
  }
}

class _ConnectionIndicator extends StatelessWidget {
  const _ConnectionIndicator(this.controller);

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final config = switch (controller.syncState) {
      SyncState.online => (
          LucideIcons.wifi,
          controller.text('متصل', 'Online'),
          controller.text('بياناتك محدّثة', 'Your data is up to date'),
          ClinicColors.brand,
        ),
      SyncState.offline => (
          LucideIcons.wifiOff,
          controller.text(
            'لا يوجد اتصال بالإنترنت',
            'No Internet Connection',
          ),
          controller.text(
            'يمكنك متابعة العمل وسيتم الحفظ محليًا.',
            'You can continue working; data is saved locally.',
          ),
          ClinicColors.muted,
        ),
      SyncState.syncing => (
          LucideIcons.refreshCw,
          controller.text('جارٍ مزامنة البيانات', 'Syncing Data'),
          controller.text('يرجى الانتظار قليلًا', 'This will only take a moment'),
          const Color(0xFF9A6700),
        ),
      SyncState.success => (
          LucideIcons.circleCheck,
          controller.text(
            'تمت مزامنة البيانات بنجاح',
            'Data synchronized successfully',
          ),
          controller.text('جميع بياناتك محدّثة', 'All your data is up to date'),
          ClinicColors.brand,
        ),
      SyncState.error => (
          LucideIcons.circleAlert,
          controller.text('تعذرت المزامنة', 'Sync Error'),
          controller.text(
            'بياناتك محفوظة وسنحاول مرة أخرى.',
            'Your data is safe. We will try again.',
          ),
          ClinicColors.danger,
        ),
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: config.$4.withOpacity(.07),
        border: Border.all(color: config.$4.withOpacity(.25)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(config.$1, color: config.$4, size: 20),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  config.$2,
                  style: TextStyle(
                    color: config.$4,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
                Text(
                  config.$3,
                  style: const TextStyle(
                    color: ClinicColors.muted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BookingScreen extends StatefulWidget {
  const BookingScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int step = 0;
  bool saving = false;

  Future<void> _confirm() async {
    setState(() => saving = true);
    await AppDatabase.instance.addAppointment(
      Appointment(
        patientId: 'MDC-10442',
        startsAt: DateTime(2026, 5, 26, 10, 30),
        locationAr: 'حي النور، شارع الملك فهد',
        locationEn: 'Al Noor, King Fahd Street',
      ),
    );
    if (mounted) setState(() => step = 2);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    if (step == 2) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SoftIcon(LucideIcons.check),
                const SizedBox(height: 25),
                Text(
                  c.text('تم حجز موعدك', 'Appointment Confirmed'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  c.text(
                    'تم حفظ الموعد محليًا وسيتم إشعارك عند اقتراب العيادة.',
                    'The appointment was saved locally. We will notify you when the clinic is close.',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: ClinicColors.muted, height: 1.7),
                ),
                const SizedBox(height: 28),
                ClinicCard(
                  child: Column(
                    children: [
                      InfoRow(
                        icon: LucideIcons.clipboardCheck,
                        label: c.text('رقم الموعد', 'Appointment Number'),
                        value: '#MDC-2048',
                      ),
                      const Divider(height: 28),
                      InfoRow(
                        icon: LucideIcons.calendarDays,
                        label: c.text('التاريخ والوقت', 'Date and Time'),
                        value: c.text(
                          'الأحد، 26 مايو • 10:30 ص',
                          'Sunday, May 26 • 10:30 AM',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ClinicButton(
                    label: c.text('العودة إلى الرئيسية', 'Back to Home'),
                    onPressed: () => c.navigate(AppScreen.home),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return ListPage(
      controller: c,
      title: step == 0
          ? c.text('حجز موعد', 'Book Appointment')
          : c.text('مراجعة الحجز', 'Review Appointment'),
      subtitle: step == 0
          ? c.text(
              'اختر الوقت والموقع المناسبين',
              'Choose a suitable time and location',
            )
          : c.text(
              'تأكد من البيانات قبل التأكيد',
              'Check details before confirming',
            ),
      back: step == 0
          ? () => c.navigate(AppScreen.home)
          : () => setState(() => step = 0),
      children: [
        _Stepper(current: step),
        if (step == 0) ...[
          SectionTitle(c.text('1. اختر التاريخ', '1. Select Date')),
          SizedBox(
            height: 95,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final item in [
                  ['اليوم', '24'],
                  ['السبت', '25'],
                  ['الأحد', '26'],
                  ['الاثنين', '27'],
                ])
                  Container(
                    width: 78,
                    margin: const EdgeInsetsDirectional.only(end: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: item[1] == '26' ? ClinicColors.brand : Colors.white,
                      border: Border.all(color: ClinicColors.border),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          item[0],
                          style: TextStyle(
                            color: item[1] == '26'
                                ? Colors.white
                                : ClinicColors.muted,
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          item[1],
                          style: TextStyle(
                            color: item[1] == '26'
                                ? Colors.white
                                : ClinicColors.ink,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          c.text('مايو', 'May'),
                          style: TextStyle(
                            color: item[1] == '26'
                                ? Colors.white
                                : ClinicColors.muted,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          SectionTitle(c.text('2. اختر الوقت', '2. Select Time')),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final time in [
                '9:00',
                '10:30',
                '12:00',
                '2:30',
                '4:00',
                '5:30',
              ])
                Container(
                  width: 100,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: time == '10:30'
                        ? const Color(0xFFE5F7F3)
                        : Colors.white,
                    border: Border.all(
                      color: time == '10:30'
                          ? ClinicColors.brand
                          : ClinicColors.border,
                    ),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Text(
                    time,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ),
          SectionTitle(c.text('3. حدّد موقعك', '3. Set Your Location')),
          ClinicCard(
            child: Column(
              children: [
                Container(
                  height: 120,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE7EFED),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const SoftIcon(LucideIcons.mapPin),
                ),
                const SizedBox(height: 15),
                InfoRow(
                  icon: LucideIcons.navigation,
                  label: c.text('موقع الزيارة', 'Visit Location'),
                  value: c.text(
                    'حي النور، شارع الملك فهد',
                    'Al Noor, King Fahd Street',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SafeNote(
            text: c.text(
              'موقعك مشفّر ويُستخدم فقط لتوجيه العيادة إليك.',
              'Your location is encrypted and only used to guide the clinic.',
            ),
          ),
          const SizedBox(height: 20),
          ClinicButton(
            label: c.text('مراجعة الحجز', 'Review Appointment'),
            onPressed: () => setState(() => step = 1),
          ),
        ] else ...[
          const SizedBox(height: 22),
          ClinicCard(
            child: Column(
              children: [
                InfoRow(
                  icon: LucideIcons.calendarDays,
                  label: c.text('التاريخ والوقت', 'Date and Time'),
                  value: c.text(
                    'الأحد، 26 مايو • 10:30 ص',
                    'Sunday, May 26 • 10:30 AM',
                  ),
                ),
                const Divider(height: 28),
                InfoRow(
                  icon: LucideIcons.mapPin,
                  label: c.text('الموقع', 'Location'),
                  value: c.text(
                    'حي النور، شارع الملك فهد',
                    'Al Noor, King Fahd Street',
                  ),
                ),
                const Divider(height: 28),
                InfoRow(
                  icon: LucideIcons.stethoscope,
                  label: c.text('نوع الزيارة', 'Visit Type'),
                  value: c.text('فحص عام', 'General Examination'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ClinicButton(
            label: saving
                ? c.text('جارٍ الحفظ...', 'Saving...')
                : c.text('تأكيد الحجز', 'Confirm Appointment'),
            icon: LucideIcons.check,
            onPressed: saving ? null : _confirm,
          ),
          const SizedBox(height: 8),
          ClinicButton(
            label: c.text('تعديل البيانات', 'Edit Details'),
            secondary: true,
            onPressed: () => setState(() => step = 0),
          ),
        ],
      ],
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.current});
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 3; i++) ...[
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: i <= current ? ClinicColors.brand : Colors.white,
              border: Border.all(color: ClinicColors.border, width: 2),
              shape: BoxShape.circle,
            ),
            child: Text(
              '${i + 1}',
              style: TextStyle(
                color: i <= current ? Colors.white : ClinicColors.muted,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          if (i < 2)
            Container(
              width: 55,
              height: 2,
              color: i < current ? ClinicColors.brand : ClinicColors.border,
            ),
        ],
      ],
    );
  }
}

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final entries = [
      (
        controller.text('مجدول', 'Scheduled'),
        controller.text('الأحد، 26 مايو', 'Sunday, May 26'),
        '10:30 AM',
        controller.text('مركز حي النور الصحي', 'Al Noor Health Center'),
        StatusTone.teal,
      ),
      (
        controller.text('مكتمل', 'Completed'),
        controller.text('الخميس، 02 مايو', 'Thursday, May 2'),
        '09:00 AM',
        controller.text('عيادة الرعاية المتنقلة 2', 'Mobile Care Clinic 2'),
        StatusTone.slate,
      ),
      (
        controller.text('ملغي', 'Cancelled'),
        controller.text('الأحد، 14 أبريل', 'Sunday, April 14'),
        '01:30 PM',
        controller.text('مركز حي الأمل', 'Al Amal Center'),
        StatusTone.red,
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('مواعيدي', 'My Appointments'),
      subtitle: controller.text(
        'تابع مواعيدك القادمة والسابقة',
        'View upcoming and previous appointments',
      ),
      bottomNav: AppScreen.appointments,
      children: [
        _Segmented([
          controller.text('الكل', 'All'),
          controller.text('القادمة', 'Upcoming'),
          controller.text('السابقة', 'Previous'),
        ]),
        const SizedBox(height: 18),
        for (final item in entries) ...[
          ClinicCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatusPill(item.$1, tone: item.$5),
                    const Icon(
                      LucideIcons.calendarDays,
                      color: ClinicColors.brand,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  item.$2,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 9),
                Text('${item.$3}  •  ${item.$4}'),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _Segmented extends StatelessWidget {
  const _Segmented(this.labels);
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EFEE),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: i == 0 ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  labels[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: i == 0 ? ClinicColors.brand : ClinicColors.muted,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class MedicalRecordScreen extends StatelessWidget {
  const MedicalRecordScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListPage(
      controller: controller,
      title: controller.text('السجل الطبي', 'Medical Record'),
      subtitle: controller.text(
        'آخر تحديث: اليوم، 09:45 ص',
        'Last updated: Today, 9:45 AM',
      ),
      bottomNav: AppScreen.record,
      children: [
        PatientSummary(controller: controller),
        SectionTitle(controller.text('العلامات الحيوية', 'Vital Signs')),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.1,
          children: [
            MetricCard(
              icon: LucideIcons.heartPulse,
              label: controller.text('ضغط الدم', 'Blood Pressure'),
              value: '120/80',
              unit: 'mmHg',
            ),
            MetricCard(
              icon: LucideIcons.activity,
              label: controller.text('نبض القلب', 'Heart Rate'),
              value: '74',
              unit: 'bpm',
            ),
            MetricCard(
              icon: LucideIcons.stethoscope,
              label: controller.text('الحرارة', 'Temperature'),
              value: '36.8',
              unit: '°C',
            ),
            MetricCard(
              icon: LucideIcons.user,
              label: controller.text('الوزن', 'Weight'),
              value: '68',
              unit: controller.text('كجم', 'kg'),
            ),
          ],
        ),
        SectionTitle(
          controller.text(
            'التاريخ الطبي والتشخيص',
            'Medical History & Diagnosis',
          ),
        ),
        ClinicCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.text('ارتفاع ضغط الدم', 'Hypertension'),
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              StatusPill(controller.text('مستقر', 'Stable')),
            ],
          ),
        ),
        SectionTitle(controller.text('الملاحظات الطبية', 'Medical Notes')),
        ClinicCard(
          child: Text(
            controller.text(
              'الحالة مستقرة مع العلاج الحالي. يُنصح بمتابعة الضغط يوميًا.',
              'Condition is stable with current treatment. Daily monitoring is recommended.',
            ),
            style: const TextStyle(color: ClinicColors.muted, height: 1.8),
          ),
        ),
        SectionTitle(controller.text('تاريخ الزيارات', 'Visit History')),
        _Timeline(
          title: controller.text(
            'فحص دوري • د. سارة خالد',
            'Routine checkup • Dr. Sarah Khalid',
          ),
          date: controller.text('02 مايو 2024', 'May 2, 2024'),
        ),
      ],
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.title, required this.date});
  final String title;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 13,
          height: 13,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(
            color: ClinicColors.brand,
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFC3EBE5), width: 3),
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(
              date,
              style: const TextStyle(color: ClinicColors.muted, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

class PrescriptionsScreen extends StatelessWidget {
  const PrescriptionsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final meds = [
      (
        controller.text('أملوديبين', 'Amlodipine'),
        controller.text('5 ملغ • مرة يوميًا', '5 mg • Once daily'),
        controller.text('30 يومًا', '30 days'),
      ),
      (
        controller.text('فيتامين د', 'Vitamin D'),
        controller.text('1000 وحدة • مرة يوميًا', '1000 IU • Once daily'),
        controller.text('60 يومًا', '60 days'),
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('الوصفات الطبية', 'Prescriptions'),
      subtitle: controller.text(
        'الأدوية النشطة والسابقة',
        'Active and previous medications',
      ),
      children: [
        SafeNote(
          icon: LucideIcons.pill,
          text: controller.text(
            'لديك وصفتان نشطتان حاليًا',
            'You currently have two active prescriptions',
          ),
        ),
        const SizedBox(height: 16),
        for (final med in meds) ...[
          ClinicCard(
            child: Column(
              children: [
                Row(
                  children: [
                    const SoftIcon(
                      LucideIcons.pill,
                      color: Color(0xFF7055BD),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            med.$1,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            med.$2,
                            style: const TextStyle(
                              color: ClinicColors.brand,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusPill(controller.text('نشطة', 'Active')),
                  ],
                ),
                const Divider(height: 28),
                InfoRow(
                  icon: LucideIcons.clock3,
                  label: controller.text('مدة العلاج', 'Treatment Duration'),
                  value: med.$3,
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
        ],
      ],
    );
  }
}

class LabsScreen extends StatelessWidget {
  const LabsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final tests = [
      (
        controller.text('تحليل سكر الدم', 'Blood Glucose'),
        '92 mg/dL',
        controller.text('طبيعي', 'Normal'),
        StatusTone.teal,
      ),
      (
        controller.text('الهيموغلوبين', 'Hemoglobin'),
        '13.4 g/dL',
        controller.text('طبيعي', 'Normal'),
        StatusTone.teal,
      ),
      (
        controller.text('الكوليسترول الكلي', 'Total Cholesterol'),
        '212 mg/dL',
        controller.text('مرتفع قليلًا', 'Slightly High'),
        StatusTone.amber,
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('نتائج الفحوصات', 'Lab Results'),
      subtitle: controller.text(
        'نتائجك مرتبة من الأحدث',
        'Your latest results first',
      ),
      children: [
        for (final test in tests) ...[
          ClinicCard(
            child: Column(
              children: [
                Row(
                  children: [
                    const SoftIcon(
                      LucideIcons.testTube,
                      color: Color(0xFF3676BD),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        test.$1,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                    StatusPill(test.$3, tone: test.$4),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    test.$2,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
        ],
      ],
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final notes = [
      (
        LucideIcons.ambulance,
        controller.text(
          'العيادة في طريقها إليك',
          'The clinic is on its way',
        ),
        controller.text(
          'الوصول المتوقع خلال 35 دقيقة. يمكنك متابعة الموقع الآن.',
          'Expected arrival in 35 minutes. You can track it now.',
        ),
      ),
      (
        LucideIcons.calendarDays,
        controller.text('تم تأكيد موعدك', 'Appointment confirmed'),
        controller.text(
          'موعدك يوم الأحد 26 مايو الساعة 10:30 صباحًا.',
          'Your appointment is Sunday, May 26 at 10:30 AM.',
        ),
      ),
      (
        LucideIcons.refreshCw,
        controller.text('تمت مزامنة البيانات', 'Data synchronized'),
        controller.text(
          'تم حفظ آخر تحديثاتك بنجاح.',
          'Your latest updates were saved successfully.',
        ),
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('الإشعارات', 'Notifications'),
      subtitle: controller.text('3 إشعارات جديدة', '3 new notifications'),
      bottomNav: AppScreen.notifications,
      children: [
        for (var i = 0; i < notes.length; i++) ...[
          ClinicCard(
            onTap: i == 0 ? () => controller.navigate(AppScreen.map) : null,
            color: i == 0 ? const Color(0xFFFAFFFE) : Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SoftIcon(notes[i].$1),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notes[i].$2,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notes[i].$3,
                        style: const TextStyle(
                          color: ClinicColors.muted,
                          height: 1.6,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class ClinicMapScreen extends StatelessWidget {
  const ClinicMapScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ClinicAppBar(
              controller: controller,
              title: controller.text('موقع العيادة', 'Clinic Location'),
              subtitle: controller.text('تحديث مباشر', 'Live update'),
              back: () => controller.navigate(controller.roleDestination),
            ),
            Expanded(
              child: Stack(
                children: [
                  Container(
                    color: const Color(0xFFDFE8E6),
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.route,
                      color: ClinicColors.brand,
                      size: 150,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    right: 20,
                    child: ClinicCard(
                      child: InfoRow(
                        icon: LucideIcons.wifi,
                        label: controller.text(
                          'الموقع يتحدث مباشرة',
                          'Live location active',
                        ),
                        value: controller.text(
                          'آخر تحديث منذ دقيقة',
                          'Updated one minute ago',
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(22),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      child: Column(
                        children: [
                          InfoRow(
                            icon: LucideIcons.ambulance,
                            label: controller.text(
                              'العيادة في الطريق',
                              'Clinic is on the way',
                            ),
                            value: controller.text(
                              'تبعد عنك 4.2 كم • 35 دقيقة',
                              '4.2 km away • 35 min',
                            ),
                          ),
                          const SizedBox(height: 18),
                          LinearProgressIndicator(
                            value: .65,
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: ClinicButton(
                              label: controller.text(
                                'التواصل مع الطاقم',
                                'Contact the Team',
                              ),
                              icon: LucideIcons.phone,
                              secondary: true,
                              onPressed: () {},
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
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListPage(
      controller: controller,
      title: controller.text('حسابي', 'My Profile'),
      bottomNav: AppScreen.profile,
      children: [
        PatientSummary(
          controller: controller,
          trailing: TextButton(
            onPressed: () {},
            child: Text(controller.text('تعديل', 'Edit')),
          ),
        ),
        const SizedBox(height: 18),
        ClinicCard(
          child: Column(
            children: [
              InfoRow(
                icon: LucideIcons.user,
                label: controller.text(
                  'البيانات الشخصية',
                  'Personal Information',
                ),
                value: controller.text(
                  'عرض وتعديل معلوماتك',
                  'View and edit your details',
                ),
              ),
              const Divider(height: 28),
              InfoRow(
                icon: LucideIcons.languages,
                label: controller.text('اللغة', 'Language'),
                value: controller.isArabic ? 'العربية' : 'English',
              ),
              const Divider(height: 28),
              InfoRow(
                icon: LucideIcons.bell,
                label: controller.text('الإشعارات', 'Notifications'),
                value: controller.text('مفعّلة', 'Enabled'),
              ),
              const Divider(height: 28),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const SoftIcon(
                  LucideIcons.logOut,
                  color: ClinicColors.danger,
                ),
                title: Text(
                  controller.text('تسجيل الخروج', 'Log Out'),
                  style: const TextStyle(
                    color: ClinicColors.danger,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                onTap: () => _logout(context),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _logout(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          LucideIcons.logOut,
          color: ClinicColors.danger,
          size: 34,
        ),
        title: Text(controller.text('تسجيل الخروج', 'Log Out')),
        content: Text(
          controller.text(
            'هل أنت متأكد أنك تريد تسجيل الخروج؟',
            'Are you sure you want to log out?',
          ),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(controller.text('إلغاء', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: ClinicColors.danger),
            child: Text(controller.text('تسجيل الخروج', 'Log Out')),
          ),
        ],
      ),
    );
    if (result ?? false) controller.navigate(AppScreen.login);
  }
}
