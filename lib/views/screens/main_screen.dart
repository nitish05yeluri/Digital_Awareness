import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/language_provider.dart';
import '../../providers/app_provider.dart';
import 'home_screen.dart';
import 'weather_screen.dart';
import 'crops_screen.dart';
import 'market_screen.dart';
import '../widgets/voice_overlay.dart';

/// Top-level navigation shell containing the 4-tab Bottom Nav Bar.
/// Uses IndexedStack to preserve scroll/state across tabs.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const List<Widget> _screens = [
    HomeScreen(),
    WeatherScreen(),
    CropsScreen(),
    MarketScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);
    final app = Provider.of<AppProvider>(context);

    // Responsive: On web/desktop, we cap the width to 500px for a "mobile" feel
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Stack(
            children: [
              IndexedStack(
                index: app.selectedTabIndex,
                children: _screens,
              ),
              const VoiceOverlay(), // Show on top when app.isListening is true
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: BottomNavigationBar(
              elevation: 0, // Handled by container
              currentIndex: app.selectedTabIndex,
              onTap: (i) => app.setTabIndex(i),
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_rounded),
                  label: lang.t('nav_home'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.wb_sunny_rounded),
                  label: lang.t('nav_weather'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.grass_rounded),
                  label: lang.t('nav_crops'),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.storefront_rounded),
                  label: lang.t('nav_market'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
