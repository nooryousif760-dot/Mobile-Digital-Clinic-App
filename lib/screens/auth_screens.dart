import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app_controller.dart';
import '../core/app_theme.dart';
import '../core/models.dart';
import '../widgets/clinic_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen(this.controller, {super.key});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B9685), ClinicColors.brandDark],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -100,
                right: -100,
                child: _orb(300),
              ),
              Positioned(
                bottom: 50,
                left: -100,
                child: _orb(250),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: LanguageSwitcher(controller),
                    ),
                    const Spacer(),
                    Container(
                      width: 98,
                      height: 98,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.17),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Icon(
                        LucideIcons.ambulance,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      controller.text(
                        'الرعاية الصحية أقرب إليك',
                        'Healthcare Closer to You',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      controller.text(
                        'العيادة الرقمية المتنقلة',
                        'MOBILE DIGITAL CLINIC',
                      ),
                      style: const TextStyle(
                        color: Color(0xFFB9EFE7),
                        fontSize: 12,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      controller.text(
                        'إدارة المواعيد والسجلات الطبية والخدمات الصحية بسهولة، حتى في المناطق التي تعاني من ضعف أو انقطاع الإنترنت.',
                        'Manage appointments, medical records, and healthcare services easily, even in areas with limited or no internet connectivity.',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFE1F7F3),
                        height: 1.8,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () =>
                            controller.navigate(AppScreen.onboarding),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: ClinicColors.brandDark,
                        ),
                        child: Text(controller.text('متابعة', 'Continue')),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _orb(double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          shape: BoxShape.circle,
        ),
      );
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen(this.controller, {super.key});

  final AppController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int step = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final slides = [
      (
        LucideIcons.fileHeart,
        c.text('سجلك الطبي في مكان واحد', 'Your Medical Record in One Place'),
        c.text(
          'اطّلع على تاريخك الطبي والوصفات ونتائج الفحوصات بأمان.',
          'Access your medical history, prescriptions, and lab results securely.',
        ),
      ),
      (
        LucideIcons.calendarDays,
        c.text('احجز موعدك بسهولة', 'Book Your Appointment Easily'),
        c.text(
          'اختر اليوم والوقت والموقع المناسب في خطوات بسيطة.',
          'Choose a suitable date, time, and location in a few simple steps.',
        ),
      ),
      (
        LucideIcons.wifiOff,
        c.text(
          'يعمل حتى عند انقطاع الإنترنت',
          'Works Even When Offline',
        ),
        c.text(
          'تابع العمل بأمان، وستتم مزامنة بياناتك تلقائيًا عند عودة الاتصال.',
          'Keep working safely. Your data will sync automatically when connectivity returns.',
        ),
      ),
    ];
    final slide = slides[step];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 20, 28, 28),
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => c.navigate(AppScreen.login),
                  child: Text(c.text('تخطي', 'Skip')),
                ),
              ),
              const Spacer(),
              Container(
                width: 270,
                height: 270,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFDEF3EF),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  width: 190,
                  height: 190,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF8FCFC6),
                      width: 2,
                    ),
                  ),
                  child: Icon(slide.$1, size: 80, color: ClinicColors.brand),
                ),
              ),
              const SizedBox(height: 36),
              Text(
                slide.$2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                slide.$3,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: ClinicColors.muted,
                  fontSize: 16,
                  height: 1.8,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: index == step ? 30 : 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: index == step
                          ? ClinicColors.brand
                          : const Color(0xFFCBD5E1),
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ClinicButton(
                  label: step == 2
                      ? c.text('ابدأ الآن', 'Get Started')
                      : c.text('التالي', 'Next'),
                  onPressed: () {
                    if (step < 2) {
                      setState(() => step++);
                    } else {
                      c.navigate(AppScreen.login);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthScreen extends StatelessWidget {
  const AuthScreen(this.controller, {this.signup = false, super.key});

  final AppController controller;
  final bool signup;

  @override
  Widget build(BuildContext context) {
    if (signup) return _Signup(controller);
    final loading = controller.loginState == LoginState.loading;
    final disabled = controller.loginState == LoginState.disabled;
    final error = controller.loginState == LoginState.error;
    final success = controller.loginState == LoginState.success;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFBFDFD), Color(0xFFEDF7F5)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: LanguageSwitcher(controller),
              ),
              const SizedBox(height: 28),
              Brand(controller),
              const SizedBox(height: 35),
              Text(
                controller.text('تسجيل الدخول', 'Login'),
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                controller.text(
                  'مرحبًا بك، يرجى تسجيل الدخول للوصول إلى حسابك',
                  'Welcome back, please log in to access your account',
                ),
                style: const TextStyle(
                  color: ClinicColors.muted,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 28),
              if (success)
                _LoginSuccess(controller)
              else ...[
                ClinicField(
                  label: controller.text(
                    'رقم الهاتف أو البريد الإلكتروني',
                    'Phone Number or Email',
                  ),
                  hint: controller.text(
                    'أدخل رقم الهاتف أو البريد الإلكتروني',
                    'Enter your phone number or email',
                  ),
                  icon: LucideIcons.user,
                  enabled: !disabled && !loading,
                ),
                const SizedBox(height: 18),
                ClinicField(
                  label: controller.text('كلمة المرور', 'Password'),
                  hint: controller.text(
                    'أدخل كلمة المرور',
                    'Enter your password',
                  ),
                  icon: LucideIcons.lockKeyhole,
                  password: true,
                  enabled: !disabled && !loading,
                  error: error
                      ? controller.text(
                          'بيانات تسجيل الدخول غير صحيحة.',
                          'Invalid login information.',
                        )
                      : null,
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Checkbox(value: true, onChanged: disabled ? null : (_) {}),
                    Text(controller.text('تذكرني', 'Remember me')),
                    const Spacer(),
                    TextButton(
                      onPressed: disabled ? null : () {},
                      child: Text(
                        controller.text(
                          'نسيت كلمة المرور؟',
                          'Forgot password?',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClinicButton(
                  label: loading
                      ? controller.text(
                          'جارٍ تسجيل الدخول...',
                          'Logging in...',
                        )
                      : controller.text('تسجيل الدخول', 'Login'),
                  icon: loading ? LucideIcons.loader : LucideIcons.shieldCheck,
                  onPressed: disabled || loading
                      ? null
                      : () => controller.setLoginState(LoginState.success),
                ),
                const SizedBox(height: 14),
                TextButton(
                  onPressed: () => controller.navigate(AppScreen.signup),
                  child: Text(
                    controller.text(
                      'ليس لديك حساب؟ إنشاء حساب جديد',
                      "Don't have an account? Create a new account",
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    LucideIcons.shieldCheck,
                    size: 16,
                    color: ClinicColors.brand,
                  ),
                  const SizedBox(width: 7),
                  Flexible(
                    child: Text(
                      controller.text(
                        'دخول آمن ومشفّر لحماية بياناتك الصحية',
                        'Secure, encrypted access to protect your health data',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginSuccess extends StatelessWidget {
  const _LoginSuccess(this.controller);

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ClinicCard(
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          const SoftIcon(LucideIcons.check),
          const SizedBox(height: 18),
          Text(
            controller.text('تم تسجيل الدخول بنجاح', 'Login successful'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            controller.text(
              'سيتم توجيهك إلى حسابك الآن.',
              'You will be redirected to your account.',
            ),
            textAlign: TextAlign.center,
            style: const TextStyle(color: ClinicColors.muted),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ClinicButton(
              label: controller.text(
                'متابعة إلى حسابي',
                'Continue to My Account',
              ),
              onPressed: () => controller.navigate(controller.roleDestination),
            ),
          ),
        ],
      ),
    );
  }
}

class _Signup extends StatelessWidget {
  const _Signup(this.controller);

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: LanguageSwitcher(controller),
            ),
            const SizedBox(height: 20),
            Brand(controller),
            const SizedBox(height: 32),
            Text(
              controller.text('إنشاء حساب جديد', 'Create a New Account'),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              controller.text(
                'أدخل بياناتك للبدء في استخدام خدمات العيادة',
                'Enter your details to start using clinic services',
              ),
              style: const TextStyle(color: ClinicColors.muted),
            ),
            const SizedBox(height: 28),
            ClinicField(
              label: controller.text('الاسم الكامل', 'Full Name'),
              hint: controller.text('الاسم كما في الهوية', 'Name as on ID'),
              icon: LucideIcons.user,
            ),
            const SizedBox(height: 18),
            ClinicField(
              label: controller.text('رقم الهاتف', 'Phone Number'),
              hint: '05xxxxxxxx',
              icon: LucideIcons.phone,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ClinicField(
                    label: controller.text('تاريخ الميلاد', 'Date of Birth'),
                    hint: controller.text('يوم / شهر / سنة', 'DD / MM / YYYY'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ClinicField(
                    label: controller.text('الجنس', 'Gender'),
                    hint: controller.text('اختر', 'Select'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ClinicField(
              label: controller.text('العنوان', 'Address'),
              hint: controller.text('المدينة، الحي', 'City, neighborhood'),
              icon: LucideIcons.mapPin,
            ),
            const SizedBox(height: 18),
            ClinicField(
              label: controller.text('كلمة المرور', 'Password'),
              hint: '••••••••',
              icon: LucideIcons.lockKeyhole,
              password: true,
            ),
            const SizedBox(height: 18),
            ClinicField(
              label: controller.text(
                'تأكيد كلمة المرور',
                'Confirm Password',
              ),
              hint: controller.text(
                'أعد كتابة كلمة المرور',
                'Re-enter password',
              ),
              icon: LucideIcons.shieldCheck,
              password: true,
            ),
            const SizedBox(height: 25),
            ClinicButton(
              label: controller.text('إنشاء الحساب', 'Create Account'),
              onPressed: () => controller.navigate(AppScreen.home),
            ),
            TextButton(
              onPressed: () => controller.navigate(AppScreen.login),
              child: Text(
                controller.text(
                  'لديك حساب؟ تسجيل الدخول',
                  'Already have an account? Login',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
