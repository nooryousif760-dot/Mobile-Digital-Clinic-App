import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_controller.dart';
import 'core/app_theme.dart';
import 'core/models.dart';
import 'screens/admin_screens.dart';
import 'screens/auth_screens.dart';
import 'screens/clinical_screens.dart';
import 'screens/patient_screens.dart';
import 'widgets/clinic_widgets.dart';

class MobileDigitalClinicApp extends StatefulWidget {
  const MobileDigitalClinicApp({super.key});

  @override
  State<MobileDigitalClinicApp> createState() => _MobileDigitalClinicAppState();
}

class _MobileDigitalClinicAppState extends State<MobileDigitalClinicApp> {
  final controller = AppController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mobile Digital Clinic',
        locale: Locale(controller.isArabic ? 'ar' : 'en'),
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: const [
          GlobalWidgetsLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: ClinicTheme.build(isArabic: controller.isArabic),
        builder: (context, child) => Directionality(
          textDirection:
              controller.isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
        home: _AppShell(controller),
      ),
    );
  }
}

class _AppShell extends StatelessWidget {
  const _AppShell(this.controller);
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final screen = _screen();
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        if (wide) {
          return Row(
            children: [
              SizedBox(width: 320, child: _PrototypeMenu(controller)),
              Expanded(
                child: ColoredBox(
                  color: const Color(0xFFEAF0EF),
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(
                        maxWidth: 432,
                        maxHeight: 860,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: ClinicColors.ink, width: 7),
                        borderRadius: BorderRadius.circular(38),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: screen,
                    ),
                  ),
                ),
              ),
            ],
          );
        }
        return Stack(
          children: [
            screen,
            if (controller.menuOpen) ...[
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => controller.toggleMenu(false),
                  child: ColoredBox(color: Colors.black.withOpacity(.45)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(
                  width: constraints.maxWidth * .88,
                  child: _PrototypeMenu(controller),
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _screen() => switch (controller.screen) {
        AppScreen.splash => SplashScreen(controller),
        AppScreen.onboarding => OnboardingScreen(controller),
        AppScreen.login => AuthScreen(controller),
        AppScreen.signup => AuthScreen(controller, signup: true),
        AppScreen.home => PatientHomeScreen(controller),
        AppScreen.booking => BookingScreen(controller),
        AppScreen.appointments => AppointmentsScreen(controller),
        AppScreen.record => MedicalRecordScreen(controller),
        AppScreen.prescriptions => PrescriptionsScreen(controller),
        AppScreen.labs => LabsScreen(controller),
        AppScreen.notifications => NotificationsScreen(controller),
        AppScreen.map => ClinicMapScreen(controller),
        AppScreen.profile => ProfileScreen(controller),
        AppScreen.field => FieldDashboardScreen(controller),
        AppScreen.dailyAppointments => DailyAppointmentsScreen(controller),
        AppScreen.patientSearch => PatientSearchScreen(controller),
        AppScreen.qrScan => QrScannerScreen(controller),
        AppScreen.doctorRecord => DoctorRecordScreen(controller),
        AppScreen.vitalSigns => VitalSignsScreen(controller),
        AppScreen.diagnosis => DiagnosisScreen(controller),
        AppScreen.addPrescription => AddPrescriptionScreen(controller),
        AppScreen.telemedicine => TelemedicineScreen(controller),
        AppScreen.consultant => ConsultantScreen(controller),
        AppScreen.consultationNotes => ConsultationNotesScreen(controller),
        AppScreen.admin => AdminDashboardScreen(controller),
        AppScreen.inventory => InventoryScreen(controller),
        AppScreen.reports => ReportsScreen(controller),
      };
}

class _PrototypeMenu extends StatelessWidget {
  const _PrototypeMenu(this.controller);
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final screens = switch (controller.role) {
      UserRole.patient => [
          AppScreen.splash,
          AppScreen.onboarding,
          AppScreen.login,
          AppScreen.signup,
          AppScreen.home,
          AppScreen.booking,
          AppScreen.appointments,
          AppScreen.record,
          AppScreen.prescriptions,
          AppScreen.labs,
          AppScreen.notifications,
          AppScreen.map,
          AppScreen.profile,
        ],
      UserRole.field => [
          AppScreen.field,
          AppScreen.dailyAppointments,
          AppScreen.patientSearch,
          AppScreen.qrScan,
          AppScreen.doctorRecord,
          AppScreen.vitalSigns,
          AppScreen.diagnosis,
          AppScreen.addPrescription,
          AppScreen.telemedicine,
        ],
      UserRole.consultant => [
          AppScreen.consultant,
          AppScreen.doctorRecord,
          AppScreen.telemedicine,
          AppScreen.consultationNotes,
        ],
      UserRole.admin => [
          AppScreen.admin,
          AppScreen.inventory,
          AppScreen.reports,
        ],
    };
    return Material(
      color: Colors.white,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            Row(
              children: [
                Expanded(child: Brand(controller, compact: true)),
                IconButton(
                  onPressed: () => controller.toggleMenu(false),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Text(
              controller.text('نوع المستخدم', 'User Role'),
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                for (final role in UserRole.values)
                  ChoiceChip(
                    selected: role == controller.role,
                    onSelected: (_) => controller.setRole(role),
                    label: Text(_roleLabel(role)),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              controller.text('الشاشات', 'Screens'),
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            for (final item in screens)
              ListTile(
                selected: item == controller.screen,
                selectedTileColor: ClinicColors.brand,
                selectedColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                title: Text(
                  _screenLabel(item),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                onTap: () => controller.navigate(item),
              ),
            if (controller.screen == AppScreen.login) ...[
              const SizedBox(height: 20),
              Text(
                controller.text('حالات شاشة الدخول', 'Login States'),
                style: const TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Wrap(
                spacing: 5,
                children: [
                  for (final state in LoginState.values)
                    ChoiceChip(
                      label: Text(state.name),
                      selected: controller.loginState == state,
                      onSelected: (_) => controller.setLoginState(state),
                    ),
                ],
              ),
            ],
            if (controller.screen == AppScreen.home) ...[
              const SizedBox(height: 20),
              Text(
                controller.text(
                  'حالة الاتصال والمزامنة',
                  'Connection & Sync State',
                ),
                style: const TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Wrap(
                spacing: 5,
                children: [
                  for (final state in SyncState.values)
                    ChoiceChip(
                      label: Text(state.name),
                      selected: controller.syncState == state,
                      onSelected: (_) => controller.setSyncState(state),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _roleLabel(UserRole role) => switch (role) {
        UserRole.patient => controller.text('المريض', 'Patient'),
        UserRole.field => controller.text('الطاقم الميداني', 'Field Staff'),
        UserRole.consultant =>
          controller.text('الطبيب الاستشاري', 'Consultant'),
        UserRole.admin => controller.text('مدير النظام', 'Administrator'),
      };

  String _screenLabel(AppScreen screen) {
    final labels = {
      AppScreen.splash: ('شاشة البداية', 'Splash'),
      AppScreen.onboarding: ('الترحيب', 'Onboarding'),
      AppScreen.login: ('تسجيل الدخول', 'Login'),
      AppScreen.signup: ('إنشاء حساب', 'Create Account'),
      AppScreen.home: ('الرئيسية', 'Home'),
      AppScreen.booking: ('حجز موعد', 'Book Appointment'),
      AppScreen.appointments: ('المواعيد', 'Appointments'),
      AppScreen.record: ('السجل الطبي', 'Medical Record'),
      AppScreen.prescriptions: ('الوصفات', 'Prescriptions'),
      AppScreen.labs: ('نتائج الفحوصات', 'Lab Results'),
      AppScreen.notifications: ('الإشعارات', 'Notifications'),
      AppScreen.map: ('موقع العيادة', 'Clinic Location'),
      AppScreen.profile: ('الحساب', 'Profile'),
      AppScreen.field: ('لوحة الطاقم', 'Field Dashboard'),
      AppScreen.dailyAppointments: ('الحجوزات اليومية', 'Daily Appointments'),
      AppScreen.patientSearch: ('البحث عن مريض', 'Patient Search'),
      AppScreen.qrScan: ('مسح QR', 'Scan QR'),
      AppScreen.doctorRecord: ('سجل المريض', 'Patient Record'),
      AppScreen.vitalSigns: ('العلامات الحيوية', 'Vital Signs'),
      AppScreen.diagnosis: ('التشخيص', 'Diagnosis'),
      AppScreen.addPrescription: ('إضافة وصفة', 'Add Prescription'),
      AppScreen.telemedicine: ('الاستشارة عن بعد', 'Telemedicine'),
      AppScreen.consultant: ('طلبات الاستشارة', 'Consultations'),
      AppScreen.consultationNotes: ('ملاحظات الاستشارة', 'Consultation Notes'),
      AppScreen.admin: ('لوحة الإدارة', 'Admin Dashboard'),
      AppScreen.inventory: ('المخزون الدوائي', 'Inventory'),
      AppScreen.reports: ('التقارير', 'Reports'),
    };
    final value = labels[screen]!;
    return controller.isArabic ? value.$1 : value.$2;
  }
}
