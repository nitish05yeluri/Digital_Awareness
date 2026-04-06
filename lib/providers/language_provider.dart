import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Supported locales
enum AppLanguage { english, telugu }

/// Kisan Mitra — Language Provider
///
/// Manages the active language (English / Telugu) and exposes:
/// - [locale]        → current Flutter Locale
/// - [language]      → current AppLanguage enum value
/// - [isTelugu]      → convenience bool
/// - [t(key)]        → string-map based translation lookup
/// - [toggleLanguage] → flips between the two languages and persists the choice
class LanguageProvider with ChangeNotifier {
  static const _prefKey = 'app_language';

  AppLanguage _language = AppLanguage.english;

  AppLanguage get language => _language;
  bool get isTelugu => _language == AppLanguage.telugu;

  Locale get locale =>
      _language == AppLanguage.english ? const Locale('en') : const Locale('te');

  // ── Initialise from persisted preference ─────────────────────────────
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefKey);
    if (saved == 'te') {
      _language = AppLanguage.telugu;
      notifyListeners();
    }
  }

  // ── Toggle ──────────────────────────────────────────────────────────
  Future<void> toggleLanguage() async {
    _language = isTelugu ? AppLanguage.english : AppLanguage.telugu;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, isTelugu ? 'te' : 'en');
    notifyListeners();
  }

  // ── String map translation ──────────────────────────────────────────
  String t(String key) {
    final map = isTelugu ? _teluguStrings : _englishStrings;
    return map[key] ?? key;
  }

  // ── English strings ─────────────────────────────────────────────────
  static const Map<String, String> _englishStrings = {
    // App
    'app_name':           'Kisan Mitra',
    'app_tagline':        "Farmer's Digital Companion",

    // Onboarding
    'onb_title_1':        'Know Your Market',
    'onb_body_1':         'Get live and offline crop prices from nearby Mandis so you never sell at a loss.',
    'onb_title_2':        'Weather at Your Fingertips',
    'onb_body_2':         'Check 5-day forecasts tailored to your farm location and plan your harvest.',
    'onb_title_3':        'Your Farm, Your Voice',
    'onb_body_3':         'Ask any question in your language using the voice assistant — no typing needed.',
    'get_started':        'Get Started',
    'next':               'Next',
    'skip':               'Skip',

    // Login
    'login_title':        'Welcome Back',
    'login_subtitle':     'Sign in to your Kisan Mitra account',
    'phone_label':        'Mobile Number',
    'phone_hint':         'Enter your 10-digit number',
    'password_label':     'Password',
    'password_hint':      'Enter your password',
    'login_btn':          'Sign In',
    'register_prompt':    "Don't have an account? ",
    'register_link':      'Register',
    'forgot_password':    'Forgot Password?',

    // Home
    'greeting_morning':   'Good Morning',
    'greeting_afternoon': 'Good Afternoon',
    'greeting_evening':   'Good Evening',
    'farmer_label':       'Farmer',
    'search_hint':        'Search crops, prices...',
    'status_online':      'Online',
    'status_offline':     'Offline',
    'quick_actions':      'Quick Actions',
    'today_rates':        "Today's Rates",
    'market_prices':      'Market Prices',
    'market_subtitle':    'Live Mandi rates',
    'weather_label':      'Weather',
    'weather_subtitle':   '5-day forecast',
    'crops_label':        'My Crops',
    'crops_subtitle':     'Track & manage',
    'profile_label':      'Profile',
    'profile_subtitle':   'Farmer ID & assets',

    // Market
    'market_screen_title': 'Mandi Prices',
    'price_per_quintal':   '₹ / Quintal',

    // Weather
    'weather_screen_title': 'Weather Forecast',

    // Crops
    'crops_screen_title':   'My Crops',

    // Navigation
    'nav_home':    'Home',
    'nav_weather': 'Weather',
    'nav_crops':   'Crops',
    'nav_market':  'Market',

    // Misc
    'loading':           'Loading...',
    'no_data':           'No data available',
    'retry':             'Retry',
    'offline_msg':       'Showing cached data',
    'language_toggle':   'తెలుగు',
    'voice_nav_market':  'Opening market prices...',
    'voice_nav_weather': "Showing today's weather forecast...",
    'voice_nav_crops':   'Opening your crops list...',
    'voice_not_understood': "I didn't quite get that, please try saying 'market' or 'weather'",
    'voice_listening':   'Listening...',
    // Registration
    'reg_title':         'Farmer Registration',
    'reg_step':          'Step',
    'full_name':         'Full Name',
    'email_addr':        'Email Address (Optional)',
    'dob_label':         'Date of Birth',
    'location_title':    'Location Details',
    'state_label':       'State',
    'district_label':    'District',
    'mandal_label':      'Mandal / Taluk',
    'village_label':     'Village / City',
    'pincode_label':     'PIN Code',
    'farm_size_label':   'Total Farm Size',
    'unit_label':        'Unit',
    'land_type_label':   'Land Ownership',
    'primary_crops_label': 'Primary Crops',
    'water_source_label': 'Water Source',
    'farmer_cat_label':  'Farmer Category',
    'pref_lang_label':   'Preferred Language',
    'notif_consent':     'SMS & WhatsApp Updates',
    'register_btn':      'Complete Registration',
    'back_btn':          'Back',
  };

  // ── Telugu strings ──────────────────────────────────────────────────
  static const Map<String, String> _teluguStrings = {
    // App
    'app_name':           'కిసాన్ మిత్ర',
    'app_tagline':        'రైతు యొక్క డిజిటల్ సహాయకుడు',

    // Onboarding
    'onb_title_1':        'మీ మార్కెట్‌ను తెలుసుకోండి',
    'onb_body_1':         'దగ్గరలోని మండీల నుండి లైవ్ మరియు ఆఫ్‌లైన్ పంట ధరలు పొందండి.',
    'onb_title_2':        'వాతావరణం మీ చేతిలో',
    'onb_body_2':         'మీ వ్యవసాయ స్థానానికి అనుగుణంగా 5-రోజుల అంచనాలు చూడండి.',
    'onb_title_3':        'మీ వ్యవసాయం, మీ గొంతు',
    'onb_body_3':         'వాయిస్ అసిస్టెంట్ ద్వారా మీ భాషలో ఏ ప్రశ్నైనా అడగండి.',
    'get_started':        'ప్రారంభించండి',
    'next':               'తదుపరి',
    'skip':               'దాటు',

    // Login
    'login_title':        'తిరిగి స్వాగతం',
    'login_subtitle':     'మీ కిసాన్ మిత్ర ఖాతాకు సైన్ ఇన్ చేయండి',
    'phone_label':        'మొబైల్ నంబర్',
    'phone_hint':         'మీ 10 అంకెల నంబర్ నమోదు చేయండి',
    'password_label':     'పాస్‌వర్డ్',
    'password_hint':      'మీ పాస్‌వర్డ్ నమోదు చేయండి',
    'login_btn':          'సైన్ ఇన్',
    'register_prompt':    'ఖాతా లేదా? ',
    'register_link':      'నమోదు చేయండి',
    'forgot_password':    'పాస్‌వర్డ్ మర్చిపోయారా?',

    // Home
    'greeting_morning':   'శుభోదయం',
    'greeting_afternoon': 'శుభ మధ్యాహ్నం',
    'greeting_evening':   'శుభ సాయంత్రం',
    'farmer_label':       'రైతు',
    'search_hint':        'పంటలు, ధరలు వెతకండి...',
    'status_online':      'ఆన్‌లైన్',
    'status_offline':     'ఆఫ్‌లైన్',
    'quick_actions':      'త్వరిత చర్యలు',
    'today_rates':        'నేటి ధరలు',
    'market_prices':      'మార్కెట్ ధరలు',
    'market_subtitle':    'లైవ్ మండీ రేట్లు',
    'weather_label':      'వాతావరణం',
    'weather_subtitle':   '5-రోజుల అంచనా',
    'crops_label':        'నా పంటలు',
    'crops_subtitle':     'ట్రాక్ & నిర్వహించు',
    'profile_label':      'ప్రొఫైల్',
    'profile_subtitle':   'రైతు ID & ఆస్తులు',

    // Market
    'market_screen_title': 'మండీ ధరలు',
    'price_per_quintal':   '₹ / క్విం',

    // Weather
    'weather_screen_title': 'వాతావరణ అంచనా',

    // Crops
    'crops_screen_title':   'నా పంటలు',

    // Navigation
    'nav_home':    'హోమ్',
    'nav_weather': 'వాతావరణం',
    'nav_crops':   'పంటలు',
    'nav_market':  'మార్కెట్',

    // Misc
    'loading':           'లోడ్ అవుతోంది...',
    'no_data':           'డేటా అందుబాటులో లేదు',
    'retry':             'మళ్ళీ ప్రయత్నించు',
    'offline_msg':       'కాష్ చేయబడిన డేటా చూపిస్తోంది',
    'language_toggle':   'English',  // shows English label while in Telugu
  };
}
