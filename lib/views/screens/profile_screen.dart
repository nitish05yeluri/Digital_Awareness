import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/language_provider.dart';

/// Kisan Mitra — Farmer Profile Screen
/// Displays farmer credentials, farm assets, and application settings.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(lang.t('profile_label')),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
            // ── Farmer ID Card ────────────────────────────────────────
            _FarmerIdCard(lang: lang),
            const SizedBox(height: 24),

            // ── Farm Assets Section ───────────────────────────────────
            const _SectionHeader(title: 'Farm Assets'),
            const SizedBox(height: 12),
            const _AssetRow(icon: Icons.landscape_rounded, label: 'Total Land', val: '5.5 Acres'),
            const _AssetRow(icon: Icons.water_drop_rounded, label: 'Irrigation', val: 'Tube Well'),
            const _AssetRow(icon: Icons.agriculture_rounded, label: 'Equipment', val: 'Tractor, Plough'),

            const SizedBox(height: 32),

            // ── Settings Section ──────────────────────────────────────
            const _SectionHeader(title: 'Settings'),
            const SizedBox(height: 12),
            _SettingsTile(
              icon: Icons.language_rounded,
              title: 'App Language',
              subtitle: lang.isTelugu ? 'తెలుగు' : 'English',
              onTap: () => lang.toggleLanguage(),
            ),
            _SettingsTile(
              icon: Icons.notifications_active_rounded,
              title: 'Mandi Price Alerts',
              subtitle: 'Enabled for Wheat, Rice',
              onTap: () {},
            ),
            _SettingsTile(
              icon: Icons.cloud_done_rounded,
              title: 'Offline Mode',
              subtitle: 'Auto-sync enabled',
              onTap: () {},
            ),

            const SizedBox(height: 48),

            // ── Logout ────────────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
                icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                label: const Text('Logout', style: TextStyle(color: AppColors.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('App Version 1.0.0', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            const SizedBox(height: 100),
          ],
        ),
      ),
    ),
  ),
);
}
}

class _FarmerIdCard extends StatelessWidget {
  final LanguageProvider lang;
  const _FarmerIdCard({required this.lang});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow.withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: const Icon(Icons.person_rounded, size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text(
            'Gurpreet Singh',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20, color: AppColors.textPrimary),
          ),
          const Text(
            'Farmer ID: KM-984210',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on_rounded, size: 16, color: AppColors.primary),
              SizedBox(width: 6),
              Text('Ludhiana, Punjab', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.textPrimary),
      ),
    );
  }
}

class _AssetRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String val;
  const _AssetRow({required this.icon, required this.label, required this.val});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(width: 16),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
            const Spacer(),
            Text(val, style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _SettingsTile({required this.icon, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary, size: 24),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.border),
    );
  }
}
