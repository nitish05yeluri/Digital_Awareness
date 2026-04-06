import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'constants/app_theme.dart';
import 'providers/app_provider.dart';
import 'providers/language_provider.dart';
import 'views/screens/splash_screen.dart';
import 'views/screens/onboarding_screen.dart';
import 'views/screens/login_screen.dart';
import 'views/screens/register_screen.dart';
import 'views/screens/main_screen.dart';
import 'views/screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Hive offline cache ──────────────────────────────────────
  await Hive.initFlutter();
  await Hive.openBox('market_data');
  await Hive.openBox('settings');

  // ── Language preference ─────────────────────────────────────
  final languageProvider = LanguageProvider();
  await languageProvider.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider.value(value: languageProvider),
      ],
      child: const KisanMitraApp(),
    ),
  );
}

class KisanMitraApp extends StatelessWidget {
  const KisanMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuild MaterialApp whenever language changes so theme swaps instantly.
    final lang = context.watch<LanguageProvider>();

    return MaterialApp(
      title: 'Kisan Mitra',
      debugShowCheckedModeBanner: false,

      // ── Theme swaps between Poppins (English) & Material Black (Telugu) ──
      theme: lang.isTelugu ? AppTheme.teluguTheme() : AppTheme.englishTheme(),

      // ── Named routes ────────────────────────────────────────
      initialRoute: '/splash',
      routes: {
        '/splash':     (_) => const SplashScreen(nextRoute: '/onboarding'),
        '/onboarding': (_) => const OnboardingScreen(),
        '/login':      (_) => const LoginScreen(),
        '/home':       (_) => const MainScreen(),
        '/register':   (_) => const RegisterScreen(),
        '/profile':    (_) => const ProfileScreen(),
      },
    );
  }
}
