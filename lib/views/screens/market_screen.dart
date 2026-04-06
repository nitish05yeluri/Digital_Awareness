// ════════════════════════════════════════════════════════════════════
//  Kisan Mitra — బాజార్ భావ్ (Market Prices Screen)
//  Live prices from data.gov.in Agmarknet API
// ════════════════════════════════════════════════════════════════════

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/language_provider.dart';

// ════════════════════════════════════════════════════════════════════
//  DATA MODEL
// ════════════════════════════════════════════════════════════════════
class CropPrice {
  final String commodity;
  final String commodityTelugu;
  final String market;
  final String state;
  final double minPrice;
  final double maxPrice;
  final double modalPrice;
  final String variety;
  final String arrivalDate;

  CropPrice({
    required this.commodity,
    required this.commodityTelugu,
    required this.market,
    required this.state,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.variety,
    required this.arrivalDate,
  });

  factory CropPrice.fromJson(Map<String, dynamic> json) {
    final name = (json['commodity'] ?? '').toString();
    return CropPrice(
      commodity: name,
      commodityTelugu: _teluguName(name),
      market: json['market'] ?? '',
      state: json['state'] ?? '',
      minPrice: double.tryParse(json['min_price']?.toString() ?? '0') ?? 0,
      maxPrice: double.tryParse(json['max_price']?.toString() ?? '0') ?? 0,
      modalPrice:
          double.tryParse(json['modal_price']?.toString() ?? '0') ?? 0,
      variety: json['variety'] ?? '',
      arrivalDate: json['arrival_date'] ?? '',
    );
  }

  // Telugu crop name map — expand as needed
  static String _teluguName(String english) {
    const map = {
      'Rice': 'వరి',
      'Paddy': 'వరి',
      'Wheat': 'గోధుమ',
      'Maize': 'మొక్కజొన్న',
      'Cotton': 'పత్తి',
      'Tomato': 'టమాటా',
      'Onion': 'ఉల్లిపాయ',
      'Potato': 'బంగాళదుంప',
      'Chilli': 'మిరపకాయ',
      'Groundnut': 'వేరుశెనగ',
      'Soyabean': 'సోయాబీన్',
      'Turmeric': 'పసుపు',
      'Jowar': 'జొన్న',
      'Bajra': 'సజ్జ',
      'Sunflower': 'పొద్దుతిరుగుడు',
      'Sugarcane': 'చెరకు',
      'Banana': 'అరటి',
      'Mango': 'మామిడి',
      'Brinjal': 'వంకాయ',
      'Cabbage': 'క్యాబేజీ',
      'Cauliflower': 'కాలీఫ్లవర్',
      'Bitter gourd': 'కాకరకాయ',
      'Bottle gourd': 'సొరకాయ',
      'Lady finger': 'బెండకాయ',
      'Lemon': 'నిమ్మకాయ',
      'Garlic': 'వెల్లుల్లి',
      'Ginger': 'అల్లం',
      'Green gram': 'పెసలు',
      'Black gram': 'మినుమ',
      'Red gram': 'కందిపప్పు',
    };
    for (final entry in map.entries) {
      if (english.toLowerCase().contains(entry.key.toLowerCase())) {
        return entry.value;
      }
    }
    return english;
  }

  String get unit {
    // Agmarknet returns prices per quintal (100 kg).
    // Convert to /kg for vegetables so the number is human-friendly.
    final veggies = [
      'tomato', 'onion', 'potato', 'chilli', 'brinjal',
      'cabbage', 'cauliflower', 'bitter', 'bottle', 'lady', 'lemon', 'banana'
    ];
    final isVeggie =
        veggies.any((v) => commodity.toLowerCase().contains(v));
    return isVeggie ? '/kg' : '/q';
  }

  double get displayPrice {
    final isVeggie = unit == '/kg';
    return isVeggie ? modalPrice / 100 : modalPrice;
  }
}

// ════════════════════════════════════════════════════════════════════
//  API SERVICE
// ════════════════════════════════════════════════════════════════════
class MarketPriceService {
  // Replace with your own key from data.gov.in for unlimited records
  static const String _apiKey =
      '579b464db66ec23bdd000001cdd3946e44ce4aad7209ff7b23ac571b';
  static const String _resourceId =
      '9ef84268-d588-465a-a308-a864a43d0070';
  static const String _baseUrl =
      'https://api.data.gov.in/resource/$_resourceId';

  /// Fetch live mandi prices.
  /// [state]     — e.g. "Andhra Pradesh" or "Telangana"
  /// [market]    — e.g. "Guntur" (optional, pass null for all)
  /// [commodity] — e.g. "Rice" (optional)
  /// [limit]     — sample key max = 10; your own key can use 100+
  static Future<List<CropPrice>> fetchPrices({
    String state = 'Andhra Pradesh',
    String? market,
    String? commodity,
    int limit = 10,
  }) async {
    final params = <String, String>{
      'api-key': _apiKey,
      'format': 'json',
      'limit': limit.toString(),
      'filters[State]': state,
      if (market != null && market.isNotEmpty) 'filters[Market]': market,
      if (commodity != null && commodity.isNotEmpty)
        'filters[Commodity]': commodity,
    };

    final uri = Uri.parse(_baseUrl).replace(queryParameters: params);

    try {
      final response =
          await http.get(uri).timeout(const Duration(seconds: 12));
      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final records = decoded['records'] as List<dynamic>? ?? [];
      return records
          .map((r) => CropPrice.fromJson(r as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw Exception('Request timed out — check your connection');
    } catch (e) {
      throw Exception('Failed to fetch prices: $e');
    }
  }

  static List<String> get availableStates => [
        'Andhra Pradesh',
        'Telangana',
        'Karnataka',
        'Tamil Nadu',
        'Maharashtra',
        'Madhya Pradesh',
        'Rajasthan',
        'Punjab',
        'Haryana',
        'Uttar Pradesh',
      ];

  static List<String> marketsForState(String state) {
    const map = {
      'Andhra Pradesh': ['Guntur', 'Vijayawada', 'Kurnool', 'Tirupati', 'Nellore'],
      'Telangana':      ['Hyderabad', 'Warangal', 'Nizamabad', 'Karimnagar', 'Khammam'],
      'Karnataka':      ['Bangalore', 'Mysore', 'Hubli', 'Belgaum'],
      'Tamil Nadu':     ['Chennai', 'Coimbatore', 'Madurai', 'Salem'],
      'Maharashtra':    ['Mumbai', 'Pune', 'Nagpur', 'Nashik'],
    };
    return map[state] ?? [];
  }
}

// ════════════════════════════════════════════════════════════════════
//  MARKET SCREEN
// ════════════════════════════════════════════════════════════════════
class MarketScreen extends StatefulWidget {
  const MarketScreen({super.key});

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  // ── Colours — mirror AppColors exactly ──────────────────────────
  static const Color _kGreen     = Color(0xFF2D6A2D);
  static const Color _kGreenDark = Color(0xFF1B5E20);
  static const Color _kBg        = Color(0xFFF5F0E8);
  static const Color _kCard      = Color(0xFFFFFFFF);
  static const Color _kRed       = Color(0xFFD32F2F);
  static const Color _kText      = Color(0xFF1A1A1A);
  static const Color _kSub       = Color(0xFF666666);
  static const Color _kDivider   = Color(0xFFE0DDD6);

  // ── State ────────────────────────────────────────────────────────
  List<CropPrice> _prices = [];
  bool  _loading    = true;
  bool  _refreshing = false;
  String? _error;
  String _selectedState  = 'Andhra Pradesh';
  String _selectedMarket = '';
  Timer? _autoRefresh;
  DateTime? _lastUpdated;

  // Previous prices for change-% calculation (delta between fetches).
  // In production, replace with Firestore-cached historical data.
  final Map<String, double> _previousPrices = {};

  @override
  void initState() {
    super.initState();
    _loadPrices();
    // Auto-refresh every 30 minutes
    _autoRefresh = Timer.periodic(
      const Duration(minutes: 30),
      (_) => _loadPrices(silent: true),
    );
  }

  @override
  void dispose() {
    _autoRefresh?.cancel();
    super.dispose();
  }

  Future<void> _loadPrices({bool silent = false}) async {
    if (!silent) {
      setState(() { _loading = true; _error = null; });
    } else {
      setState(() => _refreshing = true);
    }

    try {
      final prices = await MarketPriceService.fetchPrices(
        state: _selectedState,
        market: _selectedMarket.isEmpty ? null : _selectedMarket,
      );

      // Archive previous prices before swapping
      for (final p in _prices) {
        _previousPrices[p.commodity] = p.modalPrice;
      }

      setState(() {
        _prices      = prices;
        _loading     = false;
        _refreshing  = false;
        _lastUpdated = DateTime.now();
        _error       = null;
      });
    } catch (e) {
      setState(() {
        _error      = e.toString().replaceAll('Exception: ', '');
        _loading    = false;
        _refreshing = false;
      });
    }
  }

  double _changePercent(CropPrice p) {
    final prev = _previousPrices[p.commodity];
    if (prev == null || prev == 0) return 0;
    return ((p.modalPrice - prev) / prev) * 100;
  }

  CropPrice? get _bestPriceCrop {
    if (_prices.isEmpty) return null;
    return _prices.reduce((a, b) => a.modalPrice > b.modalPrice ? a : b);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: _buildAppBar(context),
      body: _loading ? _buildLoader() : _buildBody(),
    );
  }

  // ── AppBar ───────────────────────────────────────────────────────
  AppBar _buildAppBar(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context, listen: false);

    return AppBar(
      backgroundColor: _kGreenDark,
      foregroundColor: Colors.white,
      elevation: 0,
      // No BackButton — this is a BottomNav tab, not a pushed route
      automaticallyImplyLeading: false,
      title: Text(
        lang.t('market_screen_title'),
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      actions: [
        // Refresh spinner / button
        if (_refreshing)
          const Padding(
            padding: EdgeInsets.all(14),
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: Colors.white),
            ),
          )
        else
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _loadPrices,
            tooltip: 'Refresh prices',
          ),

        // Language toggle — wired to LanguageProvider
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: TextButton(
            onPressed: () => lang.toggleLanguage(),
            style: TextButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.15),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            ),
            child: Text(
              lang.t('language_toggle'),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  // ── Loading ──────────────────────────────────────────────────────
  Widget _buildLoader() => const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: _kGreen),
            SizedBox(height: 16),
            Text(
              'ధరలు లోడ్ అవుతున్నాయి...',
              style: TextStyle(color: _kSub, fontSize: 14),
            ),
          ],
        ),
      );

  // ── Main body ────────────────────────────────────────────────────
  Widget _buildBody() => RefreshIndicator(
        color: _kGreen,
        onRefresh: _loadPrices,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMarketDropdown(),
                    const SizedBox(height: 14),
                    _buildDateRow(),
                    const SizedBox(height: 12),
                    if (_error != null) _buildErrorBanner(),
                    if (_error == null && _bestPriceCrop != null)
                      _buildBestPriceBanner(),
                    const SizedBox(height: 16),
                    if (_prices.isEmpty && _error == null)
                      _buildEmptyState()
                    else if (_prices.isNotEmpty)
                      _buildTableHeader(),
                  ],
                ),
              ),
            ),
            if (_prices.isNotEmpty)
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) {
                    if (i == _prices.length) return _buildFooter();
                    return _buildPriceTile(_prices[i], i);
                  },
                  childCount: _prices.length + 1,
                ),
              ),
          ],
        ),
      );

  // ── State + Market dropdowns ─────────────────────────────────────
  Widget _buildMarketDropdown() {
    final markets = ['', ...MarketPriceService.marketsForState(_selectedState)];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kDivider),
      ),
      child: Row(
        children: [
          // State picker
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedState,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: _kGreen),
                style: const TextStyle(
                    color: _kText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500),
                items: MarketPriceService.availableStates
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _selectedState  = v;
                    _selectedMarket = '';
                  });
                  _loadPrices();
                },
              ),
            ),
          ),

          Container(width: 1, height: 28, color: _kDivider),
          const SizedBox(width: 8),

          // Market filter
          const Icon(Icons.storefront_rounded, color: _kGreen, size: 18),
          const SizedBox(width: 6),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value:
                    markets.contains(_selectedMarket) ? _selectedMarket : '',
                isExpanded: true,
                hint: const Text('All Markets',
                    style: TextStyle(fontSize: 13, color: _kSub)),
                icon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: _kGreen),
                style: const TextStyle(color: _kText, fontSize: 14),
                items: markets
                    .map((m) => DropdownMenuItem(
                          value: m,
                          child: Text(m.isEmpty ? 'All Markets' : m),
                        ))
                    .toList(),
                onChanged: (v) {
                  setState(() => _selectedMarket = v ?? '');
                  _loadPrices();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Date + last-updated row ──────────────────────────────────────
  Widget _buildDateRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            DateFormat('dd MMM yyyy').format(DateTime.now()),
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: _kText),
          ),
          if (_lastUpdated != null)
            Row(
              children: [
                const Icon(Icons.circle, color: Color(0xFF4CAF50), size: 8),
                const SizedBox(width: 4),
                Text(
                  'Updated ${DateFormat('hh:mm a').format(_lastUpdated!)}',
                  style: const TextStyle(fontSize: 11, color: _kSub),
                ),
              ],
            ),
        ],
      );

  // ── Best price banner (green card at top) ────────────────────────
  Widget _buildBestPriceBanner() {
    final best = _bestPriceCrop!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: _kGreen,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.trending_up_rounded,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ఈరోజు ఉత్తమ ధర',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  '${best.commodityTelugu} — ₹${best.displayPrice.toStringAsFixed(0)}${best.unit}',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.85), fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              best.market,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  // ── Error banner ─────────────────────────────────────────────────
  Widget _buildErrorBanner() => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF3E0),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFFFCC80)),
        ),
        child: Row(
          children: [
            const Icon(Icons.wifi_off_rounded,
                color: Color(0xFFE65100), size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ధరలు లోడ్ కాలేదు',
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Color(0xFFBF360C)),
                  ),
                  Text(
                    _error ?? '',
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFFE65100)),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: _loadPrices,
              child: const Text('Retry',
                  style: TextStyle(color: Color(0xFFE65100))),
            ),
          ],
        ),
      );

  // ── Table header ─────────────────────────────────────────────────
  Widget _buildTableHeader() => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'పంట',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _kSub),
              ),
            ),
            Text(
              'మార్కెట్',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _kSub),
            ),
            SizedBox(width: 50),
            Text(
              'మార్పు',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _kSub),
            ),
          ],
        ),
      );

  // ── Price tile ───────────────────────────────────────────────────
  Widget _buildPriceTile(CropPrice price, int index) {
    final change     = _changePercent(price);
    final isUp       = change >= 0;
    final changeColor = change == 0
        ? _kSub
        : isUp ? _kGreen : _kRed;
    final changeIcon = change == 0
        ? Icons.remove
        : isUp
            ? Icons.arrow_upward_rounded
            : Icons.arrow_downward_rounded;

    return Column(
      children: [
        if (index == 0)
          const Divider(height: 1, color: _kDivider, thickness: 1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Crop name + modal price
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      price.commodityTelugu,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _kText),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '₹${price.displayPrice.toStringAsFixed(0)}${price.unit}',
                      style: const TextStyle(fontSize: 13, color: _kSub),
                    ),
                  ],
                ),
              ),

              // Market name
              Expanded(
                flex: 2,
                child: Text(
                  price.market,
                  style: const TextStyle(fontSize: 12, color: _kSub),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // Change %
              SizedBox(
                width: 64,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(changeIcon, color: changeColor, size: 14),
                    const SizedBox(width: 2),
                    Text(
                      change == 0
                          ? '—'
                          : '${isUp ? '+' : ''}${change.toStringAsFixed(1)}%',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: changeColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: _kDivider, thickness: 1),
      ],
    );
  }

  // ── Empty state ──────────────────────────────────────────────────
  Widget _buildEmptyState() => const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              Icon(Icons.search_off_rounded, size: 48, color: _kSub),
              SizedBox(height: 12),
              Text(
                'ఈ మార్కెట్లో ధరలు లేవు',
                style: TextStyle(fontSize: 15, color: _kSub),
              ),
              SizedBox(height: 6),
              Text(
                'మరో మార్కెట్ ఎంచుకోండి',
                style: TextStyle(fontSize: 13, color: _kSub),
              ),
            ],
          ),
        ),
      );

  // ── Footer ───────────────────────────────────────────────────────
  Widget _buildFooter() => const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'డేటా: Agmarknet / data.gov.in',
              style: TextStyle(fontSize: 11, color: _kSub),
            ),
            SizedBox(height: 4),
            Text(
              'Sample key: max 10 records. Generate your key at data.gov.in for full data.',
              style: TextStyle(fontSize: 10, color: _kSub),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
          ],
        ),
      );
}
