import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/language_provider.dart';

/// Kisan Mitra — Weather Screen
/// A premium dashboard showing local weather with agricultural insights.
class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Weather App Bar ──────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            backgroundColor: const Color(0xFF1976D2),
            flexibleSpace: FlexibleSpaceBar(
              background: _WeatherHero(lang: lang),
            ),
          ),

          // ── Agricultural Insight Card ───────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFBBDEFB)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Color(0xFF1976D2)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Farmer Insight',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0D47A1),
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Good weather for Wheat irrigation today. Moderate winds expected at night.',
                            style: TextStyle(
                              color: const Color(0xFF1565C0).withOpacity(0.8),
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Section: Hourly Forecast ────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Text(
                'Hourly Forecast',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 110,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, i) => _HourlyItem(
                  time: '${(DateTime.now().hour + i) % 12 + 1} ${((DateTime.now().hour + i) % 24) >= 12 ? 'PM' : 'AM'}',
                  temp: '${28 + i % 4}°',
                  icon: i % 3 == 0 ? Icons.wb_sunny_rounded : Icons.cloud_queue_rounded,
                  isActive: i == 0,
                ),
              ),
            ),
          ),

          // ── Section: 7-Day Forecast ─────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
              child: Text(
                '7-Day Forecast',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) => _ForecastRow(index: i),
                childCount: 7,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Detailed Hero Header
// ──────────────────────────────────────────────────────────────
class _WeatherHero extends StatelessWidget {
  final LanguageProvider lang;
  const _WeatherHero({required this.lang});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1976D2), Color(0xFF42A5F5), Color(0xFF64B5F6)],
        ),
      ),
      child: const SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              'Chandigarh, India',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '32°C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 84,
                fontWeight: FontWeight.w800,
                fontFamily: 'Poppins',
              ),
            ),
            Text(
              'Sunny · High: 34° Low: 22°',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatItem(Icons.water_drop_rounded, '62%', 'Humidity'),
                _StatItem(Icons.air_rounded, '14 km/h', 'Wind'),
                _StatItem(Icons.wb_sunny_rounded, 'High', 'UV Index'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String val;
  final String label;
  const _StatItem(this.icon, this.val, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 6),
        Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 13)),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Hourly Item
// ──────────────────────────────────────────────────────────────
class _HourlyItem extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;
  final bool isActive;

  const _HourlyItem({
    required this.time,
    required this.temp,
    required this.icon,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isActive ? AppColors.primary : AppColors.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? Colors.white70 : AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Icon(icon, color: isActive ? Colors.white : AppColors.primary, size: 24),
          const SizedBox(height: 8),
          Text(
            temp,
            style: TextStyle(
              fontSize: 16,
              color: isActive ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
//  Forecast Row
// ──────────────────────────────────────────────────────────────
class _ForecastRow extends StatelessWidget {
  final int index;
  const _ForecastRow({required this.index});

  @override
  Widget build(BuildContext context) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final dayName = days[(DateTime.now().weekday + index) % 7];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Text(
              index == 0 ? 'Today' : dayName,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
          ),
          const Spacer(),
          Icon(
            index % 4 == 0 ? Icons.cloud_rounded : Icons.wb_sunny_rounded,
            color: index % 4 == 0 ? Colors.grey : AppColors.secondary,
            size: 22,
          ),
          const SizedBox(width: 8),
          Text(
            index % 4 == 0 ? 'Cloudy' : 'Sunny',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const Spacer(),
          const Text('34°', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(width: 12),
          const Text('22°', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
        ],
      ),
    );
  }
}
