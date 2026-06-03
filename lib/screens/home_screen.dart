import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../utils/google_maps_web_support.dart';

class WeatherInfo {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final String label;

  WeatherInfo({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.label,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  late Future<WeatherInfo> _weatherFuture;
  int _groupSize = 2;
  int _tripDays = 1;

  static const LatLng _curugPosition = LatLng(-7.1038, 106.8475);
  static const CameraPosition _initialCamera = CameraPosition(
    target: _curugPosition,
    zoom: 14.0,
    tilt: 45,
  );

  static const List<Map<String, String>> _travelGuideItems = [
    {
      'title': 'Rencana Wisata Praktis',
      'description':
          'Waktu terbaik berkunjung saat sore mulai dingin dan suasana lebih tenang.',
    },
    {
      'title': 'Persiapan Ringan',
      'description':
          'Bawa alas kaki anti selip, jas hujan tipis, dan perlengkapan dokumentasi.',
    },
    {
      'title': 'Tips Lokal',
      'description':
          'Coba jajanan khas Sukabumi setelah menjelajah Curug Cikaso.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _weatherFuture = _fetchWeather();
  }

  Future<WeatherInfo> _fetchWeather() async {
    const url =
        'https://api.open-meteo.com/v1/forecast?latitude=-7.1038&longitude=106.8475&current_weather=true&timezone=auto';
    try {
      final response = await http.get(Uri.parse(url));
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final data = body['current_weather'] as Map<String, dynamic>?;
      if (data == null) throw Exception('Weather response invalid');
      final code = data['weathercode'] as int;
      return WeatherInfo(
        temperature: (data['temperature'] as num).toDouble(),
        windSpeed: (data['windspeed'] as num).toDouble(),
        weatherCode: code,
        label: _weatherLabel(code),
      );
    } catch (_) {
      return WeatherInfo(
        temperature: 24.0,
        windSpeed: 6.4,
        weatherCode: 2,
        label: 'Berawan Ringan',
      );
    }
  }

  String _weatherLabel(int code) {
    switch (code) {
      case 0:
        return 'Cerah';
      case 1:
      case 2:
      case 3:
        return 'Berawan';
      case 45:
      case 48:
        return 'Kabut';
      case 51:
      case 53:
      case 55:
        return 'Gerimis';
      case 61:
      case 63:
      case 65:
        return 'Hujan ringan';
      case 71:
      case 73:
      case 75:
        return 'Salju';
      case 95:
      case 96:
      case 99:
        return 'Badai Petir';
      default:
        return 'Berawan Ringan';
    }
  }

  String _formatCurrency(int value) {
    final text = value.toString();
    final buffer = StringBuffer();
    final digits = text.split('');
    for (var i = 0; i < digits.length; i++) {
      final position = digits.length - i;
      buffer.write(digits[i]);
      if (position > 1 && position % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp ${buffer.toString()}';
  }

  void _changeGroupSize(int delta) {
    setState(() {
      _groupSize = max(1, _groupSize + delta);
    });
  }

  void _changeTripDays(int delta) {
    setState(() {
      _tripDays = max(1, _tripDays + delta);
    });
  }

  Future<void> _refreshWeather() async {
    setState(() {
      _weatherFuture = _fetchWeather();
    });
  }

  Future<void> _animateMap() async {
    final controller = await _mapController.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        const CameraPosition(target: _curugPosition, zoom: 15.6, tilt: 60),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: AppColors.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: _buildHeroBanner(),
            ),
            title: const Text('Curug Cikaso'),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh_outlined, color: Colors.white),
                onPressed: _refreshWeather,
                tooltip: 'Segarkan cuaca',
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Cuaca Live',
                      'Informasi cuaca langsung di lokasi Curug Cikaso'),
                  const SizedBox(height: 12),
                  _buildWeatherCard(),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Panduan Pengunjung',
                      'Persiapan dan tips penting sebelum berangkat ke Curug Cikaso.'),
                  const SizedBox(height: 12),
                  _buildVisitorCard(),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Panduan Wisata Pintar',
                      'Fitur ringan agar perjalananmu lebih nyaman.'),
                  const SizedBox(height: 12),
                  _buildTravelPlanCard(),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Kalkulator Biaya',
                      'Estimasi biaya perjalanan secara instan.'),
                  const SizedBox(height: 12),
                  _buildBudgetCard(),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Peta Interaktif',
                      'Google Maps terintegrasi penuh untuk navigasi.'),
                  const SizedBox(height: 12),
                  _buildMapCard(),
                  const SizedBox(height: 24),
                  _buildFooterNote(),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark,
            AppColors.primary,
            AppColors.secondary,
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 40,
            left: 20,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.accentGlow.withValues(alpha: 0.35),
                    Colors.transparent
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 120,
            right: 24,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.neon.withValues(alpha: 0.25),
                    Colors.transparent
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                Text(
                  'Selamat datang di Curug Cikaso',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Temukan rencana perjalanan yang lebih sederhana dan terpercaya untuk menjelajah hidden gem Sukabumi.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildWeatherCard() {
    return _buildCard(
      child: FutureBuilder<WeatherInfo>(
        future: _weatherFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const SizedBox(
              height: 140,
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final weather = snapshot.data;
          if (weather == null) {
            return const SizedBox(
              height: 140,
              child: Center(
                child: Text('Data cuaca tidak tersedia.',
                    style: TextStyle(color: AppColors.textSecondary)),
              ),
            );
          }
          return SizedBox(
            height: 140,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        weather.label,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${weather.temperature.toStringAsFixed(1)}°C',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Angin ${weather.windSpeed.toStringAsFixed(1)} km/jam',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.wb_sunny_outlined,
                    color: AppColors.accent, size: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildVisitorCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.info_outline, color: AppColors.accent, size: 28),
              SizedBox(width: 12),
              Text(
                'Tips Pengunjung',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _buildGuideItem(
            'Datang pagi untuk melihat Curug Cikaso sebelum ramai.',
          ),
          const SizedBox(height: 12),
          _buildGuideItem(
            'Gunakan alas kaki nyaman dan siapkan perlindungan cuaca.',
          ),
          const SizedBox(height: 12),
          _buildGuideItem(
            'Bawa minuman, jaga kebersihan, dan hormati lingkungan.',
          ),
          const SizedBox(height: 18),
          const Text(
            'Gunakan cuaca live dan peta interaktif untuk merencanakan perjalanan dengan lebih baik.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTravelPlanCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Panduan Wisata Pintar',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 14),
          ..._travelGuideItems.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildTravelGuideTile(
                item['title']!,
                item['description']!,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Panduan sederhana ini membantu Anda merencanakan perjalanan Curug Cikaso dengan lebih nyaman dan aman.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTravelGuideTile(String title, String description) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.check, color: AppColors.accent, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetCard() {
    final estimatedCost = _groupSize * _tripDays * 125000;
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.calculate_outlined, color: AppColors.accent, size: 28),
              SizedBox(width: 12),
              Text(
                'Hitung Biaya Perjalanan',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _buildCounterField('Orang', _groupSize,
                  () => _changeGroupSize(-1), () => _changeGroupSize(1)),
              const SizedBox(width: 12),
              _buildCounterField('Hari', _tripDays, () => _changeTripDays(-1),
                  () => _changeTripDays(1)),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.trending_up,
                    color: AppColors.accent, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Estimasi biaya untuk $_groupSize orang selama $_tripDays hari',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Text(
                  _formatCurrency(estimatedCost),
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapCard() {
    if (kIsWeb && !isGoogleMapsApiAvailable) {
      return _buildWebMapFallbackCard();
    }

    return _buildMapWidgetCard();
  }

  Widget _buildMapWidgetCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.map_outlined, color: AppColors.accent, size: 28),
              SizedBox(width: 12),
              Text(
                'Peta Interaktif',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: GoogleMap(
                initialCameraPosition: _initialCamera,
                onMapCreated: (controller) {
                  _mapController.complete(controller);
                },
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                markers: {
                  const Marker(
                    markerId: MarkerId('curug'),
                    position: _curugPosition,
                    infoWindow: InfoWindow(title: 'Curug Cikaso'),
                  ),
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Tap ikon peta untuk melihat lokasi Curug Cikaso di Google Maps.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _buildActionButton(Icons.location_on_outlined, _animateMap),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWebMapFallbackCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.map_outlined, color: AppColors.accent, size: 28),
              SizedBox(width: 12),
              Text(
                'Peta Interaktif',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: AppColors.primarySurface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_off_outlined,
                        size: 42, color: AppColors.textSecondary),
                    SizedBox(height: 12),
                    Text(
                      'Peta web tidak tersedia saat API key Google Maps belum dikonfigurasi.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Buka Google Maps untuk melihat lokasi Curug Cikaso secara langsung.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _buildActionButton(Icons.open_in_new_outlined, _openGoogleMaps),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _openGoogleMaps() async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${_curugPosition.latitude},${_curugPosition.longitude}',
    );
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Tidak dapat membuka Google Maps.');
    }
  }

  Widget _buildFooterNote() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        'Mulai eksplorasi dengan membuat akun, menyimpan rekomendasi, dan merencanakan perjalanan lebih mudah.',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildGuideItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 4),
          child: Icon(Icons.check_circle_outline,
              color: AppColors.accent, size: 18),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: AppColors.surfaceVariant,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Icon(icon, color: AppColors.accent, size: 22),
        ),
      ),
    );
  }

  Widget _buildCounterField(
      String label, int value, VoidCallback onDec, VoidCallback onInc) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  onPressed: onDec,
                  icon:
                      const Icon(Icons.remove, color: AppColors.textSecondary),
                  splashRadius: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                Expanded(
                  child: Text(
                    '$value',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onInc,
                  icon: const Icon(Icons.add, color: AppColors.textSecondary),
                  splashRadius: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.borderLight, width: 0.5),
      ),
      child: child,
    );
  }
}
