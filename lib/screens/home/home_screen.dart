import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../core/utils.dart';
import '../../data/models/weather_model.dart';
import '../../providers/weather_provider.dart';
import 'widgets/condition_icon.dart';
import 'widgets/daily_forecast_card.dart';
import 'widgets/temperature_display.dart';
import '../drawer/app_drawer.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _currentCountry = 'GB';
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _refresh() async {
    final currentCity = ref.read(currentCityProvider);
    setState(() => _isRefreshing = true);
    try {
      await ref.refresh(weatherProvider(currentCity).future);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Weather updated'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to refresh: $e'),
            duration: const Duration(seconds: 3),
            backgroundColor: ERROR_RED,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRefreshing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentCity = ref.watch(currentCityProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _refresh,
            color: PRIMARY_ORANGE,
            backgroundColor: CARD_BG_COLOR,
            child: ListView(
              padding: const EdgeInsets.all(SCREEN_PADDING),
              children: [
                // Header
                Builder(
                  builder: (scaffoldContext) =>
                      _buildHeader(scaffoldContext, currentCity),
                ),
                const SizedBox(height: 24),

                // Weather Data
                ref.watch(weatherProvider(currentCity)).when(
                      data: (weather) => _buildWeatherContent(weather),
                      loading: () => _buildLoadingState(),
                      error: (error, stack) => _buildErrorState(error),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String currentCity) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
        Column(
          children: [
            Text(
              _currentCountry.isNotEmpty
                  ? '$currentCity, $_currentCountry'
                  : currentCity,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              DateFormat('MMM dd, yyyy').format(DateTime.now()),
              style: const TextStyle(
                fontSize: 12,
                color: SECONDARY_TEXT,
              ),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.grid_3x3, color: Colors.white),
              onPressed: () {
                // Grid view toggle (future feature)
              },
            ),
            IconButton(
              icon: _isRefreshing
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(PRIMARY_ORANGE),
                      ),
                    )
                  : const Icon(Icons.refresh, color: Colors.white),
              onPressed: _isRefreshing ? null : _refresh,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeatherContent(WeatherModel weather) {
    _currentCountry = weather.country;

    return Column(
      children: [
        // Condition
        Text(
          weather.condition.toUpperCase(),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: PRIMARY_ORANGE,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),

        // Weather Icon and Temperature
        Column(
          children: [
            ConditionIcon(
              conditionCode: weather.conditionCode,
              size: 100,
            ),
            const SizedBox(height: 24),
            TemperatureDisplay(temperature: weather.temperature),
          ],
        ),
        const SizedBox(height: 32),

        // Hourly Forecast
        _buildHourlyForecast(),
        const SizedBox(height: 24),

        // Daily Forecast
        DailyForecastCard(forecastDays: weather.forecastDays),
        const SizedBox(height: 24),

        // Details Card
        _buildDetailsCard(weather),
        const SizedBox(height: 24),

        // Wind & Pressure Card
        _buildWindPressureCard(weather),
      ],
    );
  }

  Widget _buildHourlyForecast() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Next 2 hours forecast >',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: PRIMARY_ORANGE,
          ),
        ),
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Hourly forecast coming soon'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: const Icon(Icons.arrow_forward, color: PRIMARY_ORANGE),
        ),
      ],
    );
  }

  Widget _buildDetailsCard(WeatherModel weather) {
    final isFahrenheit = ref.watch(temperatureUnitProvider) as bool? ?? false;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(CARD_PADDING),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
                'Feels Like',
                TemperatureUtils.formatTemperature(
                  weather.feelsLike,
                  isFahrenheit: isFahrenheit,
                )),
            const SizedBox(height: 12),
            _buildDetailRow(
                'Humidity', '${weather.humidity.toStringAsFixed(0)}%'),
            const SizedBox(height: 12),
            _buildDetailRow(
                'Visibility', DistanceUtils.formatDistance(weather.visibility)),
            const SizedBox(height: 12),
            _buildDetailRow(
                'Pressure', '${weather.pressure.toStringAsFixed(0)} mbar'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: SECONDARY_TEXT,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildWindPressureCard(WeatherModel weather) {
    final isMph = ref.watch(speedUnitProvider) as bool? ?? false;

    return GestureDetector(
      onTap: () {
        context.push('/wind-pressure');
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(CARD_PADDING),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.wind_power, color: PRIMARY_ORANGE, size: 24),
                  Text(
                    'Wind & Pressure',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'View >',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: PRIMARY_ORANGE,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                SpeedUtils.formatSpeed(weather.windSpeed, isMph: isMph),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                weather.beaufortScale,
                style: const TextStyle(
                  fontSize: 14,
                  color: SECONDARY_TEXT,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60),
          CircularProgressIndicator(color: PRIMARY_ORANGE),
          SizedBox(height: 24),
          Text(
            'Loading weather...',
            style: TextStyle(
              fontSize: 16,
              color: SECONDARY_TEXT,
            ),
          ),
          SizedBox(height: 60),
        ],
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          const Icon(
            Icons.error_outline,
            size: 64,
            color: ERROR_RED,
          ),
          const SizedBox(height: 24),
          const Text(
            'Failed to load weather',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              error.toString(),
              style: const TextStyle(
                fontSize: 12,
                color: SECONDARY_TEXT,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _refresh,
            child: const Text('Retry'),
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}
