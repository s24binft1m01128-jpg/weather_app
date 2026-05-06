import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';
import '../widgets/animated_background.dart';
import '../widgets/app_drawer.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/custom_error_widget.dart';
import '../widgets/custom_top_bar.dart';
import '../widgets/daily_forecast_tile.dart';
import '../widgets/hourly_detail_sheet.dart';
import '../widgets/shimmer_loader.dart';
import '../widgets/weather_detail_grid.dart';
import '../widgets/wind_and_pressure_section.dart';
import '../widgets/wind_details_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;
  late GlobalKey _hourlyKey;
  late GlobalKey _dailyKey;

  bool _isGridView = false;
  int? _expandedDayIndex;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _hourlyKey = GlobalKey();
    _dailyKey = GlobalKey();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToHourly() {
    final RenderBox renderBox =
        _hourlyKey.currentContext?.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero).dy;
    _scrollController.animateTo(
      _scrollController.offset + position - 100,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _showHourlyDetail(context, hour) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => HourlyDetailSheet(
        hour: hour,
        isCelsius: context.read<WeatherBloc>().state is WeatherLoaded
            ? (context.read<WeatherBloc>().state as WeatherLoaded).isCelsius
            : true,
      ),
    );
  }

  void _showWindDetails(context) {
    final state = context.read<WeatherBloc>().state;
    if (state is WeatherLoaded) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (context) => WindDetailsSheet(
          weather: state.current,
          isCelsius: state.isCelsius,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocConsumer<WeatherBloc, WeatherState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is WeatherInitial || state is WeatherLoading) {
          return Scaffold(body: ShimmerLoader(isDark: isDark));
        }

        if (state is WeatherError) {
          return Scaffold(
            body: CustomErrorWidget(
              failure: state.failure,
              onRetry: () {
                context.read<WeatherBloc>().add(const LoadWeatherByLocation());
              },
            ),
          );
        }

        if (state is WeatherLoaded) {
          final isDay = DateHelper.isDaytime(state.current.dt);
          final textPrimary =
              isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;

          return Scaffold(
            drawer: const AppDrawer(),
            body: AnimatedBackground(
              weatherCode: state.current.weatherCode,
              isDay: isDay,
              child: RefreshIndicator(
                onRefresh: () async {
                  context.read<WeatherBloc>().add(const RefreshWeather());
                  await Future.delayed(const Duration(seconds: 2));
                },
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    // ✅ Custom top bar
                    SliverToBoxAdapter(
                      child: CustomTopBar(
                        cityName: state.current.cityName,
                        dateTime: state.current.dt,
                        onMenuPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                        onGridPressed: () {
                          setState(() => _isGridView = !_isGridView);
                        },
                        onRefreshPressed: () {
                          context
                              .read<WeatherBloc>()
                              .add(const RefreshWeather());
                        },
                      ),
                    ),

                    // ✅ Main content
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Column(
                          children: [
                            // ✅ Current weather (tappable for unit toggle)
                            GestureDetector(
                              onTap: () {
                                context
                                    .read<WeatherBloc>()
                                    .add(const ToggleTemperatureUnit());
                              },
                              child: CurrentWeatherCard(
                                weather: state.current,
                                isCelsius: state.isCelsius,
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ✅ Temperature unit indicator
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.darkBgCard,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.darkCardBorder
                                      .withValues(alpha: 0.5),
                                  width: 0.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    state.isCelsius ? '°C' : '°F',
                                    style: AppTextStyles.label(
                                        color: AppColors.darkAccentWarm),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.touch_app,
                                    size: 12,
                                    color: AppColors.darkAccentWarm
                                        .withValues(alpha: 0.6),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),

                            // ✅ Hourly forecast
                            if (state.hourly.isNotEmpty) ...[
                              GestureDetector(
                                onTap: _scrollToHourly,
                                child: Text(
                                  'Next 2 hours forecast >',
                                  style: AppTextStyles.bodySmall(
                                    color: AppColors.darkAccentWarm,
                                  ).copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                              const SizedBox(height: 32),
                            ],

                            if (state.hourly.isNotEmpty)
                              Container(
                                key: _hourlyKey,
                                child: _HourlySection(
                                  hourlyData: state.hourly,
                                  isCelsius: state.isCelsius,
                                  onCardTap: (hour) =>
                                      _showHourlyDetail(context, hour),
                                  onMore72Tap: () {
                                    context.go(
                                      '/hourly',
                                      extra: {
                                        'hourlyData': state.hourly,
                                        'isCelsius': state.isCelsius,
                                      },
                                    );
                                  },
                                ),
                              ),

                            if (state.hourly.isNotEmpty)
                              const SizedBox(height: 32),

                            // ✅ Daily forecast
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Daily Forecast',
                                  style: AppTextStyles.headline(
                                      color: textPrimary),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context.go(
                                      '/forecast',
                                      extra: {
                                        'forecast': state.forecast,
                                        'isCelsius': state.isCelsius,
                                      },
                                    );
                                  },
                                  child: Text(
                                    '15 Days >',
                                    style: AppTextStyles.bodySmall(
                                      color: AppColors.darkAccentWarm,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            Column(
                              key: _dailyKey,
                              children: state.forecast.days
                                  .asMap()
                                  .entries
                                  .map(
                                    (entry) => GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _expandedDayIndex =
                                              _expandedDayIndex == entry.key
                                                  ? null
                                                  : entry.key;
                                        });
                                      },
                                      child: DailyForecastTile(
                                        day: entry.value,
                                        isCelsius: state.isCelsius,
                                        index: entry.key,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),

                            const SizedBox(height: 32),

                            // ✅ Details grid
                            GestureDetector(
                              onTap: () => context.go('/details'),
                              child: WeatherDetailGrid(
                                weather: state.current,
                                isCelsius: state.isCelsius,
                              ),
                            ),

                            const SizedBox(height: 32),

                            // ✅ Wind & Pressure (tappable for details)
                            GestureDetector(
                              onTap: () => _showWindDetails(context),
                              child: WindAndPressureSection(
                                weather: state.current,
                                isCelsius: state.isCelsius,
                              ),
                            ),

                            const SizedBox(height: 32),

                            // ✅ Radar section
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.darkBgCard
                                    : AppColors.lightBgCard,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.darkCardBorder
                                      : AppColors.lightCardBorder,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Radar',
                                        style: AppTextStyles.headline(
                                            color: textPrimary),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Weather map preview',
                                        style: AppTextStyles.bodySmall(
                                          color: isDark
                                              ? AppColors.darkTextSecondary
                                              : AppColors.lightTextSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Text(
                                      'Detail >',
                                      style: AppTextStyles.bodySmall(
                                        color: AppColors.darkAccentWarm,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Scaffold(
          body: CustomErrorWidget(
            failure: const ServerFailure('Unknown error'),
            onRetry: () {
              context.read<WeatherBloc>().add(const LoadWeatherByLocation());
            },
          ),
        );
      },
    );
  }
}

class _HourlySection extends StatelessWidget {
  final List hourlyData;
  final bool isCelsius;
  final Function(dynamic) onCardTap;
  final VoidCallback onMore72Tap;

  const _HourlySection({
    required this.hourlyData,
    required this.isCelsius,
    required this.onCardTap,
    required this.onMore72Tap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final cardBg = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;
    final cardBorder =
        isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Hourly Forecast',
                style: AppTextStyles.headline(color: textPrimary),
              ),
              GestureDetector(
                onTap: onMore72Tap,
                child: Text(
                  '72 Hours >',
                  style:
                      AppTextStyles.bodySmall(color: AppColors.darkAccentWarm),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: hourlyData.length.clamp(0, 24),
              itemBuilder: (context, index) {
                final hour = hourlyData[index];
                return GestureDetector(
                  onTap: () => onCardTap(hour),
                  child: HourlyForecastCard(
                    hour: hour,
                    isCelsius: isCelsius,
                    index: index,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class HourlyForecastCard extends StatelessWidget {
  final dynamic hour;
  final bool isCelsius;
  final int index;

  const HourlyForecastCard({super.key, 
    required this.hour,
    required this.isCelsius,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final cardBg = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;
    final cardBorder =
        isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder;

    final isNow = index == 0;
    final timeLabel = isNow ? 'Now' : DateHelper.formatTime(hour.dt);

    final tempDisplay = isCelsius
        ? '${hour.temperature.toStringAsFixed(0)}°'
        : '${UnitConverter.celsiusToFahrenheit(hour.temperature).toStringAsFixed(0)}°';

    const rainProb = 20; // Replace with actual calculation

    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isNow
            ? (isDark
                ? AppColors.darkAccent.withValues(alpha: 0.2)
                : AppColors.lightAccent.withValues(alpha: 0.15))
            : cardBg.withValues(alpha: 0.5),
        border: Border.all(
          color: isNow
              ? (isDark ? AppColors.darkAccent : AppColors.lightAccent)
              : cardBorder.withValues(alpha: 0.5),
          width: isNow ? 1.5 : 0.5,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(timeLabel, style: AppTextStyles.label(color: textSecondary)),
          const Text(
            '🌤️',
            style: TextStyle(fontSize: 24),
          ),
          Text(
            tempDisplay,
            style: AppTextStyles.bodySmall(color: textPrimary)
                .copyWith(fontWeight: FontWeight.w600),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('💧', style: TextStyle(fontSize: 12)),
              const SizedBox(width: 2),
              Text('$rainProb%',
                  style: AppTextStyles.label(color: textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}
