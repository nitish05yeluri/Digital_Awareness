import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/language_provider.dart';
import '../../models/farmer_profile.dart';
import '../../services/storage_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  bool _isLoading = false;

  // Step 1: Personal
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _dobController = TextEditingController();

  // Step 2: Location
  String _selectedState = 'Andhra Pradesh';
  String _selectedDistrict = 'Guntur';
  final _mandalController = TextEditingController();
  final _villageController = TextEditingController();
  final _pinController = TextEditingController();

  // Step 3: Farm
  final _sizeController = TextEditingController();
  String _selectedUnit = 'Acres';
  final String _landType = 'Own Land';
  final List<String> _selectedCrops = [];
  String _waterSource = 'Bore Well';
  final String _farmerCategory = 'Small';

  // Step 4: Preferences
  String _prefLang = 'English';
  bool _notifConsent = true;

  final List<String> _districts = [
    'Guntur', 'Krishna', 'Tirupati', 'Visakhapatnam', 'Chittoor', 
    'Anantapur', 'Kurnool', 'Nellore', 'Prakasam', 'Srikakulam'
  ];

  final List<String> _crops = [
    'Rice', 'Wheat', 'Cotton', 'Maize', 'Tomato', 'Groundnut', 'Sugarcane', 'Chili'
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _dobController.dispose();
    _mandalController.dispose();
    _villageController.dispose();
    _pinController.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _completeRegistration();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _completeRegistration() async {
    setState(() => _isLoading = true);
    
    final profile = FarmerProfile(
      uid: StorageService.generateUID(),
      fullName: _nameController.text,
      mobileNumber: _mobileController.text,
      email: _emailController.text.isEmpty ? null : _emailController.text,
      dob: _dobController.text,
      state: _selectedState,
      district: _selectedDistrict,
      mandal: _mandalController.text,
      village: _villageController.text,
      pinCode: _pinController.text,
      farmSize: double.tryParse(_sizeController.text) ?? 0.0,
      unit: _selectedUnit,
      landType: _landType,
      primaryCrops: _selectedCrops,
      waterSource: _waterSource,
      category: _farmerCategory,
      preferredLanguage: _prefLang,
      notificationsConsent: _notifConsent,
    );

    await StorageService.saveProfile(profile);
    
    if (!mounted) return;
    setState(() => _isLoading = false);
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(lang.t('reg_title')),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Column(
            children: [
              // ── Progress Indicator ──────────────────────────────────
              _buildProgressHeader(lang),
              
              // ── Wizard Pages ────────────────────────────────────────
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (i) => setState(() => _currentStep = i),
                  children: [
                    _buildStep1(lang),
                    _buildStep2(lang),
                    _buildStep3(lang),
                    _buildStep4(lang),
                  ],
                ),
              ),
              
              // ── Navigation Buttons ──────────────────────────────────
              _buildNavButtons(lang),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressHeader(LanguageProvider lang) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${lang.t('reg_step')} ${_currentStep + 1} of 4',
                style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
              Text('${((_currentStep + 1) / 4 * 100).toInt()}%'),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (_currentStep + 1) / 4,
            backgroundColor: AppColors.border,
            color: AppColors.primary,
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1(LanguageProvider lang) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildField(lang.t('full_name'), _nameController, Icons.person_rounded),
          const SizedBox(height: 20),
          _buildField(lang.t('phone_label'), _mobileController, Icons.phone_rounded, keyboard: TextInputType.phone),
          const SizedBox(height: 20),
          _buildField(lang.t('email_addr'), _emailController, Icons.email_rounded, keyboard: TextInputType.emailAddress),
          const SizedBox(height: 20),
          _buildField(lang.t('dob_label'), _dobController, Icons.calendar_today_rounded, hint: 'DD/MM/YYYY'),
        ],
      ),
    );
  }

  Widget _buildStep2(LanguageProvider lang) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('State', style: TextStyle(fontWeight: FontWeight.w600)),
            DropdownButton<String>(
              value: _selectedState,
              isExpanded: true,
              items: ['Andhra Pradesh', 'Telangana', 'Karnataka']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedState = v!),
            ),
            const SizedBox(height: 20),
            const Text('District', style: TextStyle(fontWeight: FontWeight.w600)),
            DropdownButton<String>(
              value: _selectedDistrict,
              isExpanded: true,
              items: _districts
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => _selectedDistrict = v!),
            ),
            const SizedBox(height: 20),
            _buildField(lang.t('mandal_label'), _mandalController, Icons.map_rounded),
            const SizedBox(height: 20),
            _buildField(lang.t('village_label'), _villageController, Icons.home_rounded),
            const SizedBox(height: 20),
            _buildField(lang.t('pincode_label'), _pinController, Icons.pin_drop_rounded, keyboard: TextInputType.number),
          ],
      ),
    );
  }

  Widget _buildStep3(LanguageProvider lang) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildField(lang.t('farm_size_label'), _sizeController, Icons.landscape_rounded, keyboard: TextInputType.number),
          const SizedBox(height: 20),
          const Text('Unit', style: TextStyle(fontWeight: FontWeight.w600)),
          Wrap(
            spacing: 8,
            children: ['Acres', 'Hectares', 'Guntha', 'Bigha'].map((u) {
              final active = _selectedUnit == u;
              return ChoiceChip(
                label: Text(u),
                selected: active,
                onSelected: (s) => setState(() => _selectedUnit = u),
                selectedColor: AppColors.primary.withOpacity(0.2),
                labelStyle: TextStyle(color: active ? AppColors.primary : AppColors.textPrimary),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text('Primary Crops', style: TextStyle(fontWeight: FontWeight.w600)),
          Wrap(
            spacing: 8,
            children: _crops.map((c) {
              final active = _selectedCrops.contains(c);
              return FilterChip(
                label: Text(c),
                selected: active,
                onSelected: (s) {
                  setState(() {
                    if (s) {
                      _selectedCrops.add(c);
                    } else {
                      _selectedCrops.remove(c);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          const Text('Water Source', style: TextStyle(fontWeight: FontWeight.w600)),
          DropdownButton<String>(
            value: _waterSource,
            isExpanded: true,
            items: ['Bore Well', 'Canal', 'Tube Well', 'Rainfall']
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => _waterSource = v!),
          ),
        ],
      ),
    );
  }

  Widget _buildStep4(LanguageProvider lang) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lang.t('pref_lang_label'), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 12),
          ...['English', 'Telugu', 'Hindi'].map((l) => RadioListTile<String>(
                title: Text(l),
                value: l,
                groupValue: _prefLang,
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _prefLang = v!),
              )),
          const SizedBox(height: 32),
          SwitchListTile(
            title: Text(lang.t('notif_consent')),
            subtitle: const Text('Stay updated with Mandi prices and Weather alerts'),
            value: _notifConsent,
            activeThumbColor: AppColors.primary,
            onChanged: (v) => setState(() => _notifConsent = v),
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl, IconData icon, {TextInputType keyboard = TextInputType.text, String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        TextField(
          controller: ctrl,
          keyboardType: keyboard,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildNavButtons(LanguageProvider lang) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _prevStep,
                child: Text(lang.t('back_btn')),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _nextStep,
              child: _isLoading 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : Text(_currentStep == 3 ? lang.t('register_btn') : lang.t('next')),
            ),
          ),
        ],
      ),
    );
  }
}
