import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vote_app/home/navigation/navigationbar.dart';
import 'package:vote_app/home/provider/voteprovider.dart';
import 'package:vote_app/home/util/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:vote_app/home/util/region.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => VoteProvider(),
      child: const VoteApp(),
    ),
  );
}

class VoteApp extends StatelessWidget {
  const VoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تطبيق التصويت',
      theme: ThemeData(
        primaryColor: AppColors.primaryColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          secondary: const Color(0xFFFF6584),
        ),
        fontFamily: 'Tajawal',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: const Color(0xFF6C63FF), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 20,
          ),
          labelStyle: const TextStyle(color: Color(0xFF6C63FF)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF6C63FF),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      ),
      home:
          // CandidateGrid(),
          //   ResultsPage(),
          // MainNavigationPage(),
          // HomePage(),
          // LebanonRegionMapPage(),
          AuthPage(),
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'SA'),
    );
  }
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with TickerProviderStateMixin {
  bool isLogin = true;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void toggleForm() {
    setState(() {
      isLogin = !isLogin;
      _animationController.reset();
      _animationController.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return isLogin
        ? LoginPage(onSwitch: toggleForm, animation: _animation)
        : SignupPage(onSwitch: toggleForm, animation: _animation);
  }
}

// ======================= LOGIN PAGE ========================
class LoginPage extends StatefulWidget {
  final VoidCallback onSwitch;
  final Animation<double> animation;

  const LoginPage({super.key, required this.onSwitch, required this.animation});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool isPasswordVisible = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: size.height * 0.35,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Lottie.network(
                        'https://assets10.lottiefiles.com/packages/lf20_jcikwtux.json',
                        height: size.height * 0.35,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 0,
                      right: 0,
                      child: Text(
                            'مرحباً بك',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(2, 2),
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          )
                          .animate()
                          .fade(duration: 600.ms)
                          .slideY(begin: -0.2, end: 0, duration: 600.ms),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: FadeTransition(
                  opacity: widget.animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(widget.animation),
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: usernameController,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                labelText: 'اسم المستخدم',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: const Icon(FontAwesomeIcons.user),
                                suffixIcon:
                                    usernameController.text.isNotEmpty
                                        ? IconButton(
                                          icon: const Icon(Icons.clear),
                                          onPressed:
                                              () => usernameController.clear(),
                                        )
                                        : null,
                              ),
                            ).animate().fade(delay: 200.ms, duration: 500.ms),
                            const SizedBox(height: 20),
                            TextField(
                              controller: passwordController,
                              obscureText: !isPasswordVisible,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                labelText: 'كلمة المرور',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: const Icon(FontAwesomeIcons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    isPasswordVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isPasswordVisible = !isPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                            ).animate().fade(delay: 300.ms, duration: 500.ms),
                            const SizedBox(height: 15),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton(
                                onPressed: () {
                                  // Implement forgot password logic
                                },
                                child: const Text(
                                  'نسيت كلمة المرور؟',
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                            ).animate().fade(delay: 400.ms, duration: 500.ms),
                            const SizedBox(height: 25),
                            SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed:
                                        isLoading
                                            ? null
                                            : () async {
                                              setState(() {
                                                isLoading = true;
                                              });

                                              // Simulate API call
                                              await Future.delayed(
                                                const Duration(seconds: 1),
                                              );

                                              if (mounted) {
                                                setState(() {
                                                  isLoading = false;
                                                });

                                                final userProvider =
                                                    Provider.of<VoteProvider>(
                                                      context,
                                                      listen: false,
                                                    );
                                                userProvider.setUserName(
                                                  usernameController.text,
                                                );

                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) =>
                                                            const LebanonRegionMapPage(),
                                                  ),
                                                );
                                              }
                                            },
                                    child:
                                        isLoading
                                            ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            )
                                            : const Text('تسجيل الدخول'),
                                  ),
                                )
                                .animate()
                                .fade(delay: 500.ms, duration: 500.ms)
                                .slideY(begin: 0.5, end: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'ليس لديك حساب؟',
                    style: TextStyle(color: Colors.black54),
                  ),
                  TextButton(
                    onPressed: widget.onSwitch,
                    child: const Text(' إنشاء حساب'),
                  ),
                ],
              ).animate(delay: 600.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Expanded(
                    child: Divider(indent: 60, endIndent: 10, thickness: 1),
                  ),
                  const Text(
                    'أو التسجيل بواسطة',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Expanded(
                    child: Divider(indent: 10, endIndent: 60, thickness: 1),
                  ),
                ],
              ).animate(delay: 700.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton(FontAwesomeIcons.google, Colors.red),
                  const SizedBox(width: 20),
                  _buildSocialButton(
                    FontAwesomeIcons.facebook,
                    Colors.blue.shade900,
                  ),
                  const SizedBox(width: 20),
                  _buildSocialButton(FontAwesomeIcons.twitter, Colors.blue),
                ],
              ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, Color color) {
    return InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(50),
          child: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 24),
          ),
        )
        .animate()
        .slideY(begin: -0.2, end: 0.0, duration: 600.ms)
        // .scale(begin: 0.8, end: 1, duration: 300.ms, curve: Curves.elasticOut)
        .shimmer(delay: 800.ms, duration: 1800.ms);
  }
}

// ======================= SIGNUP PAGE ========================
class SignupPage extends StatefulWidget {
  final VoidCallback onSwitch;
  final Animation<double> animation;

  const SignupPage({
    super.key,
    required this.onSwitch,
    required this.animation,
  });

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: size.height * 0.25,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Lottie.network(
                        'https://assets10.lottiefiles.com/packages/lf20_jcikwtux.json',
                        height: size.height * 0.25,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 0,
                      right: 0,
                      child: Text(
                            'إنشاء حساب جديد',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(2, 2),
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          )
                          .animate()
                          .fade(duration: 600.ms)
                          .slideY(begin: -0.2, end: 0, duration: 600.ms),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: FadeTransition(
                  opacity: widget.animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.2),
                      end: Offset.zero,
                    ).animate(widget.animation),
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: nameController,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: const InputDecoration(
                                labelText: 'الاسم الكامل',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: Icon(FontAwesomeIcons.userAlt),
                              ),
                            ).animate().fade(delay: 100.ms, duration: 500.ms),
                            const SizedBox(height: 15),
                            TextField(
                              controller: emailController,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: const InputDecoration(
                                labelText: 'البريد الإلكتروني',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: Icon(FontAwesomeIcons.envelope),
                              ),
                            ).animate().fade(delay: 200.ms, duration: 500.ms),
                            const SizedBox(height: 15),
                            TextField(
                              controller: passwordController,
                              obscureText: !isPasswordVisible,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                labelText: 'كلمة المرور',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: const Icon(FontAwesomeIcons.lock),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    isPasswordVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isPasswordVisible = !isPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                            ).animate().fade(delay: 300.ms, duration: 500.ms),
                            const SizedBox(height: 15),
                            TextField(
                              controller: confirmPasswordController,
                              obscureText: !isConfirmPasswordVisible,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.right,
                              decoration: InputDecoration(
                                labelText: 'تأكيد كلمة المرور',
                                floatingLabelAlignment:
                                    FloatingLabelAlignment.center,
                                prefixIcon: const Icon(
                                  FontAwesomeIcons.lockOpen,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    isConfirmPasswordVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      isConfirmPasswordVisible =
                                          !isConfirmPasswordVisible;
                                    });
                                  },
                                ),
                              ),
                            ).animate().fade(delay: 400.ms, duration: 500.ms),
                            const SizedBox(height: 30),
                            SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed:
                                        isLoading
                                            ? null
                                            : () async {
                                              // Validate password match
                                              if (passwordController.text !=
                                                  confirmPasswordController
                                                      .text) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'كلمات المرور غير متطابقة',
                                                      textDirection:
                                                          TextDirection.rtl,
                                                      textAlign:
                                                          TextAlign.right,
                                                    ),
                                                    backgroundColor: Colors.red,
                                                  ),
                                                );
                                                return;
                                              }

                                              setState(() {
                                                isLoading = true;
                                              });

                                              // Simulate API call
                                              await Future.delayed(
                                                const Duration(seconds: 1),
                                              );

                                              if (mounted) {
                                                setState(() {
                                                  isLoading = false;
                                                });

                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder:
                                                        (context) =>
                                                            const MainNavigationPage(),
                                                  ),
                                                );
                                              }
                                            },
                                    child:
                                        isLoading
                                            ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                              ),
                                            )
                                            : const Text('إنشاء حساب'),
                                  ),
                                )
                                .animate()
                                .fade(delay: 500.ms, duration: 500.ms)
                                .slideY(begin: 0.5, end: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'لديك حساب بالفعل؟',
                    style: TextStyle(color: Colors.black54),
                  ),
                  TextButton(
                    onPressed: widget.onSwitch,
                    child: const Text(' تسجيل الدخول'),
                  ),
                ],
              ).animate(delay: 600.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Expanded(
                    child: Divider(indent: 60, endIndent: 10, thickness: 1),
                  ),
                  const Text(
                    'أو التسجيل بواسطة',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const Expanded(
                    child: Divider(indent: 10, endIndent: 60, thickness: 1),
                  ),
                ],
              ).animate(delay: 700.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialButton(FontAwesomeIcons.google, Colors.red),
                  const SizedBox(width: 20),
                  _buildSocialButton(
                    FontAwesomeIcons.facebook,
                    Colors.blue.shade900,
                  ),
                  const SizedBox(width: 20),
                  _buildSocialButton(FontAwesomeIcons.twitter, Colors.blue),
                ],
              ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, Color color) {
    return InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(50),
          child: Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 24),
          ),
        )
        .animate()
        .slideY(begin: -0.2, end: 0.0, duration: 600.ms)
        // .scale(begin: 0.8, end: 1, duration: 300.ms, curve: Curves.elasticOut)
        .shimmer(delay: 800.ms, duration: 1800.ms);
  }
}

// Add to pubspec.yaml:
/*
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.5
  flutter_animate: ^4.2.0
  font_awesome_flutter: ^10.5.0
  lottie: ^2.6.0
  
fonts:
  - family: Tajawal
    fonts:
      - asset: assets/fonts/Tajawal-Regular.ttf
      - asset: assets/fonts/Tajawal-Bold.ttf
        weight: 700
      - asset: assets/fonts/Tajawal-Medium.ttf
        weight: 500
*/
