import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app_controller.dart';
import '../core/app_theme.dart';
import '../core/models.dart';
import '../data/app_database.dart';
import '../widgets/clinic_widgets.dart';

class FieldDashboardScreen extends StatelessWidget {
  const FieldDashboardScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final patients = [
      (
        controller.text('10:30 ص', '10:30 AM'),
        controller.text('أمينة محمد', 'Amina Mohammed'),
        controller.text('فحص دوري', 'Routine Checkup'),
      ),
      (
        controller.text('11:15 ص', '11:15 AM'),
        controller.text('خالد سعيد', 'Khalid Saeed'),
        controller.text('متابعة سكري', 'Diabetes Follow-up'),
      ),
      (
        controller.text('12:00 م', '12:00 PM'),
        controller.text('نورة علي', 'Noura Ali'),
        controller.text('فحص عام', 'General Exam'),
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('مرحبًا، د. ليلى', 'Welcome, Dr. Laila'),
      subtitle: controller.text(
        'فريق العيادة المتنقلة 01',
        'Mobile Clinic Team 01',
      ),
      showMenu: true,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [ClinicColors.brand, ClinicColors.brandDark],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusPill(controller.text('الجولة نشطة', 'Route Active')),
                    const SizedBox(height: 14),
                    Text(
                      controller.text('8 زيارات اليوم', '8 Visits Today'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      controller.text(
                        'أُنجزت 3 زيارات • المتبقي 5',
                        '3 completed • 5 remaining',
                      ),
                      style: const TextStyle(color: Color(0xFFD5F5F0)),
                    ),
                  ],
                ),
              ),
              const Icon(LucideIcons.map, color: Colors.white70, size: 48),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ClinicButton(
                label: controller.text('بحث عن مريض', 'Patient Search'),
                icon: LucideIcons.search,
                onPressed: () => controller.navigate(AppScreen.patientSearch),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ClinicButton(
                label: controller.text('مسح QR', 'Scan QR'),
                icon: LucideIcons.qrCode,
                secondary: true,
                onPressed: () => controller.navigate(AppScreen.qrScan),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ClinicButton(
                label: controller.text('الخريطة', 'Map'),
                icon: LucideIcons.navigation,
                secondary: true,
                onPressed: () => controller.navigate(AppScreen.map),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ClinicButton(
                label: controller.text('استشارة', 'Telemedicine'),
                icon: LucideIcons.video,
                secondary: true,
                onPressed: () => controller.navigate(AppScreen.telemedicine),
              ),
            ),
          ],
        ),
        SectionTitle(
          controller.text('الحجوزات اليومية', 'Daily Appointments'),
          trailing: controller.text('عرض الكل', 'View all'),
          onTrailing: () =>
              controller.navigate(AppScreen.dailyAppointments),
        ),
        for (var i = 0; i < patients.length; i++) ...[
          ClinicCard(
            onTap: () => controller.navigate(AppScreen.doctorRecord),
            child: Row(
              children: [
                Container(
                  width: 64,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF8F6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    patients[i].$1,
                    style: const TextStyle(
                      color: ClinicColors.brandDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        patients[i].$2,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        patients[i].$3,
                        style: const TextStyle(
                          color: ClinicColors.muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusPill(
                  i == 0
                      ? controller.text('التالي', 'Next')
                      : controller.text('بانتظار', 'Waiting'),
                  tone: i == 0 ? StatusTone.teal : StatusTone.slate,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class DailyAppointmentsScreen extends StatelessWidget {
  const DailyAppointmentsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final patients = [
      (
        controller.text('أمينة محمد', 'Amina Mohammed'),
        '10:30 AM',
        controller.text('حي النور', 'Al Noor'),
        controller.text('مجدول', 'Scheduled'),
        StatusTone.teal,
      ),
      (
        controller.text('خالد سعيد', 'Khalid Saeed'),
        '11:15 AM',
        controller.text('حي الأمل', 'Al Amal'),
        controller.text('مكتمل', 'Completed'),
        StatusTone.slate,
      ),
      (
        controller.text('نورة علي', 'Noura Ali'),
        '12:00 PM',
        controller.text('وسط المدينة', 'Downtown'),
        controller.text('ملغي', 'Cancelled'),
        StatusTone.red,
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text('الحجوزات اليومية', 'Daily Appointments'),
      subtitle: controller.text(
        'الأحد، 26 مايو • 3 حجوزات',
        'Sunday, May 26 • 3 appointments',
      ),
      children: [
        for (final patient in patients) ...[
          ClinicCard(
            onTap: () => controller.navigate(AppScreen.doctorRecord),
            child: Column(
              children: [
                Row(
                  children: [
                    const SoftIcon(LucideIcons.user),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        patient.$1,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                    StatusPill(patient.$4, tone: patient.$5),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.clock3,
                      size: 16,
                      color: ClinicColors.muted,
                    ),
                    const SizedBox(width: 6),
                    Text(patient.$2),
                    const Spacer(),
                    const Icon(
                      LucideIcons.mapPin,
                      size: 16,
                      color: ClinicColors.muted,
                    ),
                    const SizedBox(width: 6),
                    Text(patient.$3),
                  ],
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

class PatientSearchScreen extends StatefulWidget {
  const PatientSearchScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<PatientSearchScreen> createState() => _PatientSearchScreenState();
}

class _PatientSearchScreenState extends State<PatientSearchScreen> {
  final query = TextEditingController();
  bool searched = false;

  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final noResult = searched && query.text.toLowerCase().contains('xyz');
    return ListPage(
      controller: c,
      title: c.text('البحث عن مريض', 'Search Patient'),
      subtitle: c.text(
        'ابحث بالاسم أو الهاتف أو رقم المريض',
        'Search by name, phone, or patient ID',
      ),
      children: [
        TextField(
          controller: query,
          onChanged: (_) => setState(() => searched = false),
          decoration: InputDecoration(
            hintText: c.text(
              'مثال: أمينة محمد أو MDC-10442',
              'Example: Amina Mohammed or MDC-10442',
            ),
            prefixIcon: const Icon(LucideIcons.search),
            suffixIcon: IconButton(
              onPressed: () => query.clear(),
              icon: const Icon(LucideIcons.x),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ClinicButton(
          label: c.text('بحث', 'Search'),
          icon: LucideIcons.search,
          onPressed: () => setState(() => searched = true),
        ),
        const SizedBox(height: 10),
        ClinicButton(
          label: c.text('مسح QR Code', 'Scan QR Code'),
          icon: LucideIcons.qrCode,
          secondary: true,
          onPressed: () => c.navigate(AppScreen.qrScan),
        ),
        SectionTitle(
          noResult
              ? c.text('لا توجد نتائج', 'No Results')
              : c.text('آخر المرضى', 'Recent Patients'),
        ),
        if (noResult)
          ClinicCard(
            child: Column(
              children: [
                const Icon(
                  LucideIcons.packageSearch,
                  size: 48,
                  color: ClinicColors.muted,
                ),
                const SizedBox(height: 14),
                Text(
                  c.text(
                    'لم يتم العثور على المريض',
                    'Patient not found',
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ],
            ),
          )
        else
          for (final patient in [
            c.text('أمينة محمد', 'Amina Mohammed'),
            c.text('أمين محمود', 'Amin Mahmoud'),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ClinicCard(
                onTap: () => c.navigate(AppScreen.doctorRecord),
                child: InfoRow(
                  icon: LucideIcons.user,
                  label: patient,
                  value: 'MDC-10442 • 05••• 2841',
                ),
              ),
            ),
      ],
    );
  }
}

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ClinicAppBar(
              controller: c,
              title: c.text('مسح QR Code', 'Scan QR Code'),
              subtitle: c.text(
                'استرجاع بيانات المريض بسرعة',
                'Quickly retrieve patient data',
              ),
              back: () => c.navigate(AppScreen.patientSearch),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (scanned)
                      ClinicCard(
                        child: Column(
                          children: [
                            const SoftIcon(LucideIcons.check),
                            const SizedBox(height: 18),
                            Text(
                              c.text(
                                'تم التعرف على المريض',
                                'Patient Identified',
                              ),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              c.text(
                                'أمينة محمد • MDC-10442',
                                'Amina Mohammed • MDC-10442',
                              ),
                            ),
                            const SizedBox(height: 20),
                            ClinicButton(
                              label: c.text(
                                'فتح سجل المريض',
                                'Open Patient Record',
                              ),
                              onPressed: () =>
                                  c.navigate(AppScreen.doctorRecord),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      Container(
                        width: 270,
                        height: 270,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF17272C),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white, width: 4),
                        ),
                        child: const Icon(
                          LucideIcons.qrCode,
                          size: 120,
                          color: Color(0xFFCBD5E1),
                        ),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        c.text(
                          'ضع الرمز داخل الإطار',
                          'Place the code inside the frame',
                        ),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: ClinicButton(
                          label: c.text('محاكاة المسح', 'Simulate Scan'),
                          icon: LucideIcons.qrCode,
                          onPressed: () => setState(() => scanned = true),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorRecordScreen extends StatelessWidget {
  const DoctorRecordScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListPage(
      controller: controller,
      title: controller.text('سجل المريض', 'Patient Medical Record'),
      subtitle: controller.text(
        'أمينة محمد • 58 عامًا',
        'Amina Mohammed • 58 years',
      ),
      children: [
        PatientSummary(
          controller: controller,
          trailing: StatusPill(controller.text('ملف نشط', 'Active')),
        ),
        SectionTitle(controller.text('العلامات الحيوية', 'Vital Signs')),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            MetricCard(
              icon: LucideIcons.activity,
              label: controller.text('ضغط الدم', 'Blood Pressure'),
              value: '120/80',
              unit: 'mmHg',
            ),
            MetricCard(
              icon: LucideIcons.heartPulse,
              label: controller.text('النبض', 'Heart Rate'),
              value: '74',
              unit: 'bpm',
            ),
            MetricCard(
              icon: LucideIcons.thermometer,
              label: controller.text('الحرارة', 'Temperature'),
              value: '36.8',
              unit: '°C',
            ),
            MetricCard(
              icon: LucideIcons.gauge,
              label: controller.text('الأكسجين', 'Oxygen'),
              value: '98',
              unit: '%',
            ),
          ],
        ),
        SectionTitle(controller.text('التاريخ المرضي', 'Medical History')),
        ClinicCard(
          child: Text(
            controller.text(
              'ارتفاع ضغط الدم منذ 2023. الحالة مستقرة مع العلاج الحالي.',
              'Hypertension since 2023. Stable with current treatment.',
            ),
            style: const TextStyle(color: ClinicColors.muted, height: 1.8),
          ),
        ),
        SectionTitle(controller.text('تحديث السجل', 'Update Record')),
        _Action(
          icon: LucideIcons.activity,
          label: controller.text(
            'إضافة العلامات الحيوية',
            'Add Vital Signs',
          ),
          onTap: () => controller.navigate(AppScreen.vitalSigns),
        ),
        _Action(
          icon: LucideIcons.stethoscope,
          label: controller.text('إضافة تشخيص', 'Add Diagnosis'),
          onTap: () => controller.navigate(AppScreen.diagnosis),
        ),
        _Action(
          icon: LucideIcons.pill,
          label: controller.text('إضافة وصفة', 'Add Prescription'),
          onTap: () => controller.navigate(AppScreen.addPrescription),
        ),
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ClinicCard(
        onTap: onTap,
        color: const Color(0xFFEDF9F7),
        child: Row(
          children: [
            Icon(icon, color: ClinicColors.brand),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: ClinicColors.brandDark,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const Icon(
              LucideIcons.chevronLeft,
              size: 18,
              color: ClinicColors.brand,
            ),
          ],
        ),
      ),
    );
  }
}

class VitalSignsScreen extends StatefulWidget {
  const VitalSignsScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<VitalSignsScreen> createState() => _VitalSignsScreenState();
}

class _VitalSignsScreenState extends State<VitalSignsScreen> {
  final bp = TextEditingController();
  final pulse = TextEditingController();
  final temperature = TextEditingController();
  final oxygen = TextEditingController();
  bool saved = false;

  @override
  void dispose() {
    bp.dispose();
    pulse.dispose();
    temperature.dispose();
    oxygen.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await AppDatabase.instance.addMedicalRecord({
      'patient_id': 'MDC-10442',
      'blood_pressure': bp.text,
      'heart_rate': int.tryParse(pulse.text),
      'temperature': double.tryParse(temperature.text),
      'oxygen_level': int.tryParse(oxygen.text),
      'recorded_at': DateTime.now().toIso8601String(),
      'sync_status': 'pending',
    });
    if (mounted) setState(() => saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    if (saved) {
      return SuccessView(
        controller: c,
        title: c.text('تم حفظ العلامات الحيوية', 'Vital Signs Saved'),
        detail: c.text(
          'تم تحديث سجل المريض وحفظ البيانات محليًا.',
          'The patient record was updated and saved locally.',
        ),
        onDone: () => c.navigate(AppScreen.doctorRecord),
      );
    }
    return ListPage(
      controller: c,
      title: c.text('العلامات الحيوية', 'Vital Signs'),
      subtitle: c.text(
        'أمينة محمد • زيارة اليوم',
        "Amina Mohammed • Today's visit",
      ),
      children: [
        SafeNote(
          icon: LucideIcons.activity,
          text: c.text(
            'أدخل أحدث القياسات ثم اضغط حفظ.',
            'Enter the latest readings, then tap Save.',
          ),
        ),
        const SizedBox(height: 18),
        ClinicField(
          label: c.text('ضغط الدم', 'Blood Pressure'),
          hint: '120/80 mmHg',
          controller: bp,
        ),
        const SizedBox(height: 15),
        ClinicField(
          label: c.text('نبض القلب', 'Heart Rate'),
          hint: '74 bpm',
          controller: pulse,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 15),
        ClinicField(
          label: c.text('درجة الحرارة', 'Temperature'),
          hint: '36.8 °C',
          controller: temperature,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 15),
        ClinicField(
          label: c.text('الأكسجين', 'Oxygen Level'),
          hint: '98%',
          controller: oxygen,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 22),
        ClinicButton(
          label: c.text('حفظ العلامات الحيوية', 'Save Vital Signs'),
          icon: LucideIcons.check,
          onPressed: _save,
        ),
      ],
    );
  }
}

class DiagnosisScreen extends StatefulWidget {
  const DiagnosisScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<DiagnosisScreen> createState() => _DiagnosisScreenState();
}

class _DiagnosisScreenState extends State<DiagnosisScreen> {
  final diagnosis = TextEditingController();
  final notes = TextEditingController();
  bool saved = false;

  @override
  void dispose() {
    diagnosis.dispose();
    notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await AppDatabase.instance.addMedicalRecord({
      'patient_id': 'MDC-10442',
      'diagnosis': diagnosis.text,
      'notes': notes.text,
      'recorded_at': DateTime.now().toIso8601String(),
      'sync_status': 'pending',
    });
    if (mounted) setState(() => saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    if (saved) {
      return SuccessView(
        controller: c,
        title: c.text('تم حفظ التشخيص', 'Diagnosis Saved'),
        detail: c.text(
          'أُضيف التشخيص إلى السجل الطبي.',
          'The diagnosis was added to the medical record.',
        ),
        onDone: () => c.navigate(AppScreen.doctorRecord),
      );
    }
    return ListPage(
      controller: c,
      title: c.text('التشخيص', 'Diagnosis'),
      subtitle: 'Amina Mohammed • MDC-10442',
      children: [
        ClinicField(
          label: c.text(
            'اسم أو وصف التشخيص',
            'Diagnosis Name or Description',
          ),
          hint: c.text('مثال: ارتفاع ضغط الدم', 'Example: Hypertension'),
          controller: diagnosis,
        ),
        const SizedBox(height: 18),
        ClinicField(
          label: c.text('ملاحظات الطبيب', "Doctor's Notes"),
          hint: c.text(
            'اكتب الملاحظات الطبية بوضوح...',
            'Enter clear medical notes...',
          ),
          controller: notes,
          maxLines: 6,
        ),
        const SizedBox(height: 22),
        ClinicButton(
          label: c.text('حفظ التشخيص', 'Save Diagnosis'),
          icon: LucideIcons.check,
          onPressed: _save,
        ),
      ],
    );
  }
}

class AddPrescriptionScreen extends StatefulWidget {
  const AddPrescriptionScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<AddPrescriptionScreen> createState() => _AddPrescriptionScreenState();
}

class _AddPrescriptionScreenState extends State<AddPrescriptionScreen> {
  final medication = TextEditingController();
  final dosage = TextEditingController();
  final duration = TextEditingController();
  final notes = TextEditingController();
  bool saved = false;

  @override
  void dispose() {
    medication.dispose();
    dosage.dispose();
    duration.dispose();
    notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await AppDatabase.instance.addPrescription({
      'patient_id': 'MDC-10442',
      'medication_name': medication.text,
      'dosage': dosage.text,
      'duration': duration.text,
      'instructions': notes.text,
      'doctor_name': 'Dr. Laila Hassan',
      'prescribed_at': DateTime.now().toIso8601String(),
      'sync_status': 'pending',
    });
    if (mounted) setState(() => saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    if (saved) {
      return SuccessView(
        controller: c,
        title: c.text('تم حفظ الوصفة', 'Prescription Saved'),
        detail: c.text(
          'أُضيفت الوصفة إلى سجل المريض.',
          'The prescription was added to the patient record.',
        ),
        onDone: () => c.navigate(AppScreen.doctorRecord),
      );
    }
    return ListPage(
      controller: c,
      title: c.text('إضافة وصفة طبية', 'Add Prescription'),
      subtitle: c.text(
        'أمينة محمد • الزيارة الحالية',
        'Amina Mohammed • Current visit',
      ),
      children: [
        ClinicField(
          label: c.text('اسم الدواء', 'Medication Name'),
          hint: c.text('أدخل اسم الدواء', 'Enter medication name'),
          icon: LucideIcons.pill,
          controller: medication,
        ),
        const SizedBox(height: 16),
        ClinicField(
          label: c.text('الجرعة', 'Dosage'),
          hint: c.text('مثال: 5 ملغ', 'Example: 5 mg'),
          controller: dosage,
        ),
        const SizedBox(height: 16),
        ClinicField(
          label: c.text('مدة العلاج', 'Duration'),
          hint: c.text('مثال: 30 يومًا', 'Example: 30 days'),
          controller: duration,
        ),
        const SizedBox(height: 16),
        ClinicField(
          label: c.text('ملاحظات', 'Notes'),
          hint: c.text('تعليمات الاستخدام...', 'Usage instructions...'),
          controller: notes,
          maxLines: 4,
        ),
        const SizedBox(height: 22),
        ClinicButton(
          label: c.text('حفظ الوصفة', 'Save Prescription'),
          icon: LucideIcons.check,
          onPressed: _save,
        ),
      ],
    );
  }
}

class TelemedicineScreen extends StatefulWidget {
  const TelemedicineScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<TelemedicineScreen> createState() => _TelemedicineScreenState();
}

class _TelemedicineScreenState extends State<TelemedicineScreen> {
  bool muted = false;
  bool camera = true;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return Scaffold(
      backgroundColor: const Color(0xFF101D22),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.text('د. عمر الحسيني', 'Dr. Omar Al-Husseini'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          c.text('متصل الآن • 08:42', 'Connected • 08:42'),
                          style: const TextStyle(color: Color(0xFF8DE0D3)),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => c.navigate(c.roleDestination),
                    icon: const Icon(LucideIcons.x, color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: const RadialGradient(
                      colors: [Color(0xFF31545B), Color(0xFF1A3036)],
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 128,
                        height: 128,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: ClinicColors.brand,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 4),
                        ),
                        child: const Text(
                          'O',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        c.text('الطبيب الاستشاري', 'Consultant Doctor'),
                        style: const TextStyle(color: Color(0xFFBAD3D6)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _VideoControl(
                    icon: muted ? LucideIcons.micOff : LucideIcons.mic,
                    label: c.text('كتم', 'Mute'),
                    onTap: () => setState(() => muted = !muted),
                  ),
                  _VideoControl(
                    icon: camera ? LucideIcons.video : LucideIcons.videoOff,
                    label: c.text('الكاميرا', 'Camera'),
                    onTap: () => setState(() => camera = !camera),
                  ),
                  _VideoControl(
                    icon: LucideIcons.phone,
                    label: c.text('إنهاء', 'End'),
                    danger: true,
                    onTap: () => c.navigate(c.roleDestination),
                  ),
                  _VideoControl(
                    icon: LucideIcons.messageSquareText,
                    label: c.text('محادثة', 'Chat'),
                    onTap: () {},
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

class _VideoControl extends StatelessWidget {
  const _VideoControl({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: danger ? ClinicColors.danger : Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class ConsultantScreen extends StatelessWidget {
  const ConsultantScreen(this.controller, {super.key});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final requests = [
      (
        controller.text('عاجل', 'Urgent'),
        controller.text('أمينة محمد', 'Amina Mohammed'),
        controller.text(
          'ارتفاع مفاجئ في ضغط الدم',
          'Sudden rise in blood pressure',
        ),
        StatusTone.amber,
      ),
      (
        controller.text('عادي', 'Routine'),
        controller.text('خالد سعيد', 'Khalid Saeed'),
        controller.text(
          'مراجعة جرعة الأنسولين',
          'Review insulin dosage',
        ),
        StatusTone.teal,
      ),
    ];
    return ListPage(
      controller: controller,
      title: controller.text(
        'لوحة الطبيب الاستشاري',
        'Consultant Dashboard',
      ),
      subtitle: controller.text(
        '3 طلبات استشارة بانتظارك',
        '3 consultation requests awaiting you',
      ),
      showMenu: true,
      children: [
        for (final request in requests) ...[
          ClinicCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatusPill(request.$1, tone: request.$4),
                    Text(
                      controller.text('منذ 8 دقائق', '8 minutes ago'),
                      style: const TextStyle(
                        color: ClinicColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  request.$2,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  request.$3,
                  style: const TextStyle(color: ClinicColors.muted),
                ),
                const SizedBox(height: 17),
                Row(
                  children: [
                    Expanded(
                      child: ClinicButton(
                        label: controller.text(
                          'بدء الاستشارة',
                          'Start Consultation',
                        ),
                        icon: LucideIcons.video,
                        onPressed: () =>
                            controller.navigate(AppScreen.telemedicine),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ClinicButton(
                        label: controller.text('فتح السجل', 'Open Record'),
                        icon: LucideIcons.fileHeart,
                        secondary: true,
                        onPressed: () =>
                            controller.navigate(AppScreen.doctorRecord),
                      ),
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: () =>
                      controller.navigate(AppScreen.consultationNotes),
                  icon: const Icon(LucideIcons.messageSquareText),
                  label: Text(
                    controller.text(
                      'ملاحظات الاستشارة',
                      'Consultation Notes',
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

class ConsultationNotesScreen extends StatefulWidget {
  const ConsultationNotesScreen(this.controller, {super.key});
  final AppController controller;

  @override
  State<ConsultationNotesScreen> createState() =>
      _ConsultationNotesScreenState();
}

class _ConsultationNotesScreenState extends State<ConsultationNotesScreen> {
  final summary = TextEditingController();
  final notes = TextEditingController();
  final followUp = TextEditingController();
  bool saved = false;

  @override
  void dispose() {
    summary.dispose();
    notes.dispose();
    followUp.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await AppDatabase.instance.addMedicalRecord({
      'patient_id': 'MDC-10442',
      'diagnosis': summary.text,
      'notes': '${notes.text}\n${followUp.text}',
      'recorded_at': DateTime.now().toIso8601String(),
      'sync_status': 'pending',
    });
    if (mounted) setState(() => saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    if (saved) {
      return SuccessView(
        controller: c,
        title: c.text('تم حفظ الملاحظات', 'Notes Saved'),
        detail: c.text(
          'تمت إضافة الملاحظات إلى سجل المريض.',
          'The notes were added to the patient record.',
        ),
        onDone: () => c.navigate(AppScreen.consultant),
      );
    }
    return ListPage(
      controller: c,
      title: c.text('ملاحظات الاستشارة', 'Consultation Notes'),
      subtitle: c.text(
        'أمينة محمد • استشارة عن بُعد',
        'Amina Mohammed • Telemedicine',
      ),
      children: [
        PatientSummary(
          controller: c,
          trailing: StatusPill(
            c.text('الاستشارة نشطة', 'Active Consultation'),
          ),
        ),
        const SizedBox(height: 18),
        ClinicField(
          label: c.text('ملخص الاستشارة', 'Consultation Summary'),
          hint: c.text('اكتب ملخصًا قصيرًا', 'Enter a short summary'),
          controller: summary,
        ),
        const SizedBox(height: 16),
        ClinicField(
          label: c.text('الملاحظات الطبية', 'Medical Notes'),
          hint: c.text(
            'اكتب الملاحظات والتوصيات...',
            'Enter notes and recommendations...',
          ),
          controller: notes,
          maxLines: 6,
        ),
        const SizedBox(height: 16),
        ClinicField(
          label: c.text('خطة المتابعة', 'Follow-up Plan'),
          hint: c.text(
            'مثال: مراجعة بعد أسبوعين',
            'Example: Review in two weeks',
          ),
          controller: followUp,
        ),
        const SizedBox(height: 22),
        ClinicButton(
          label: c.text('حفظ الملاحظات', 'Save Notes'),
          icon: LucideIcons.check,
          onPressed: _save,
        ),
      ],
    );
  }
}
