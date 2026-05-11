import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../providers/weather_provider.dart';

class FullRadarScreen extends ConsumerStatefulWidget {
  const FullRadarScreen({super.key});

  @override
  ConsumerState<FullRadarScreen> createState() => _FullRadarScreenState();
}

class _FullRadarScreenState extends ConsumerState<FullRadarScreen> {
  late TextEditingController _searchController;
  String _selectedCity = 'London';
  late GoogleMapController _mapController;
  bool _apiKeyConfigured = true;

  final List<String> _popularCities = [
    'London',
    'New York',
    'Tokyo',
    'Paris',
    'Sydney',
    'Dubai',
    'Singapore',
    'Moscow',
    'Toronto',
    'Berlin',
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _selectCity(String city) {
    setState(() {
      _selectedCity = city;
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: Stack(
          children: [
            // Map or Placeholder
            ref.watch(weatherProvider(_selectedCity)).when(
                  data: (weather) => Stack(
                    children: [
                      // Google Map (requires API key configuration)
                      GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(weather.latitude, weather.longitude),
                          zoom: 10,
                        ),
                        markers: {
                          Marker(
                            markerId: const MarkerId('current-location'),
                            position:
                                LatLng(weather.latitude, weather.longitude),
                            infoWindow: InfoWindow(
                              title: '${weather.cityName}, ${weather.country}',
                              snippet:
                                  '${weather.temperature.round()}° ${weather.description}',
                            ),
                          ),
                        },
                        onMapCreated: (controller) {
                          _mapController = controller;
                        },
                        mapToolbarEnabled: true,
                        myLocationEnabled: false,
                        zoomControlsEnabled: true,
                      ),
                      // Weather Info Card Overlay
                      Positioned(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        child: Card(
                          color: CARD_BG_COLOR,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${weather.cityName}, ${weather.country}',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          weather.description,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: SECONDARY_TEXT,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${weather.temperature.round()}°C',
                                          style: const TextStyle(
                                            fontSize: 32,
                                            fontWeight: FontWeight.bold,
                                            color: PRIMARY_ORANGE,
                                          ),
                                        ),
                                        Text(
                                          'Feels ${weather.feelsLike.round()}°C',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: SECONDARY_TEXT,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    _buildWeatherDetail(
                                      Icons.water_drop,
                                      '${weather.humidity}%',
                                      'Humidity',
                                    ),
                                    _buildWeatherDetail(
                                      Icons.air,
                                      '${weather.windSpeed.round()} km/h',
                                      'Wind',
                                    ),
                                    _buildWeatherDetail(
                                      Icons.compress,
                                      '${weather.pressure} mb',
                                      'Pressure',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  loading: () => Container(
                    color: DARK_BG_COLOR,
                    child: const Center(
                      child: CircularProgressIndicator(color: PRIMARY_ORANGE),
                    ),
                  ),
                  error: (error, _) => Container(
                    color: DARK_BG_COLOR,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 48,
                            color: Color(0xFFEF5350),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error loading map',
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            error.toString(),
                            style: const TextStyle(
                              fontSize: 12,
                              color: SECONDARY_TEXT,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            // Header with Search and Back Button
            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.go('/');
                            }
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: CARD_BG_COLOR,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: 'Search city, country...',
                              hintStyle: const TextStyle(
                                color: SECONDARY_TEXT,
                              ),
                              prefixIcon: const Icon(
                                Icons.location_on,
                                color: PRIMARY_ORANGE,
                              ),
                              filled: true,
                              fillColor: CARD_BG_COLOR,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onChanged: (value) {
                              setState(() {});
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  // City Suggestions
                  if (_searchController.text.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Popular Cities',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: PRIMARY_ORANGE,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _popularCities
                                .map(
                                  (city) => GestureDetector(
                                    onTap: () => _selectCity(city),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: _selectedCity == city
                                              ? PRIMARY_ORANGE
                                              : CARD_BG_COLOR,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                        color: _selectedCity == city
                                            ? PRIMARY_ORANGE.withOpacity(0.1)
                                            : CARD_BG_COLOR,
                                      ),
                                      child: Text(
                                        city,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: _selectedCity == city
                                              ? PRIMARY_ORANGE
                                              : Colors.white,
                                          fontWeight: _selectedCity == city
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: PRIMARY_ORANGE, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: SECONDARY_TEXT,
          ),
        ),
      ],
    );
  }
}
