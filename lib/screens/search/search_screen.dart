import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../core/utils.dart';
import '../../data/models/weather_model.dart';
import '../../providers/weather_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late TextEditingController _searchController;
  late FocusNode _focusNode;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _focusNode = FocusNode();
    Future.microtask(() => _focusNode.requestFocus());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _performSearch(String city) async {
    if (city.trim().isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a city name'),
          backgroundColor: ERROR_RED,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => _isSearching = true);

    try {
      // This validates the city by fetching weather and adds to recent searches
      final weather = await ref.read(addSearchProvider(city).future);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            weather.country.isNotEmpty
                ? 'Weather loaded for ${weather.cityName}, ${weather.country}'
                : 'Weather loaded for ${weather.cityName}',
          ),
          backgroundColor: SUCCESS_GREEN,
          duration: const Duration(seconds: 2),
        ),
      );

      // Navigate back to home
      if (mounted && context.mounted) {
        context.go('/');
      }
    } catch (e) {
      if (!mounted) return;

      String errorMessage = 'Failed to find city';
      if (e is NotFoundException) {
        errorMessage = 'City not found. Try: London, GB or New York, US';
      } else if (e is ApiException) {
        errorMessage = 'Invalid API key — check configuration';
      } else if (e is NetworkException) {
        errorMessage = 'No internet connection';
      } else if (e is TimeoutException) {
        errorMessage = 'Connection timeout. Try again';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: ERROR_RED,
          duration: const Duration(seconds: 3),
        ),
      );

      debugError('Search failed: $e');
    } finally {
      if (mounted) {
        setState(() => _isSearching = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (didPop) {},
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(gradient: AppTheme.bgGradient),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(SCREEN_PADDING),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.go('/');
                            }
                          },
                          child: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Text(
                            'Search City',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Search Field
                    TextField(
                      controller: _searchController,
                      focusNode: _focusNode,
                      style: const TextStyle(color: Colors.white),
                      onChanged: (value) {
                        setState(() {});
                      },
                      onSubmitted: (value) {
                        _performSearch(value);
                      },
                      decoration: InputDecoration(
                        hintText:
                            'City name or City, Country\n(e.g. London, GB)',
                        hintStyle: const TextStyle(color: SECONDARY_TEXT),
                        prefixIcon: const Icon(
                          Icons.location_city_rounded,
                          color: PRIMARY_ORANGE,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                child: const Icon(
                                  Icons.close,
                                  color: PRIMARY_ORANGE,
                                ),
                              )
                            : null,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(CARD_BORDER_RADIUS),
                          borderSide:
                              const BorderSide(color: Colors.transparent),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(CARD_BORDER_RADIUS),
                          borderSide:
                              const BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(CARD_BORDER_RADIUS),
                          borderSide:
                              const BorderSide(color: FOCUS_PURPLE, width: 2),
                        ),
                        filled: true,
                        fillColor: CARD_BG_COLOR,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                      textInputAction: TextInputAction.search,
                    ),
                    const SizedBox(height: 16),

                    // Autocomplete Suggestions
                    if (_searchController.text.length >= 3)
                      ref.watch(geocodingProvider(_searchController.text)).when(
                            data: (results) => results.isNotEmpty
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Suggestions',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: SECONDARY_TEXT,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: results
                                            .map(
                                              (result) => GestureDetector(
                                                onTap: () {
                                                  // Automatically search when suggestion is tapped
                                                  _performSearch(
                                                      result.searchValue);
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: PRIMARY_ORANGE,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Text(
                                                    result.displayName,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ),
                                      const SizedBox(height: 24),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                            loading: () => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation(
                                      PRIMARY_ORANGE.withOpacity(0.7)),
                                ),
                              ),
                            ),
                            error: (_, __) => const SizedBox.shrink(),
                          ),

                    // Search Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: PRIMARY_ORANGE,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(CARD_BORDER_RADIUS),
                          ),
                        ),
                        onPressed: _isSearching
                            ? null
                            : () => _performSearch(_searchController.text),
                        child: _isSearching
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation(Colors.black),
                                ),
                              )
                            : const Text(
                                'Search',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Recent Searches
                    ref.watch(recentSearchesProvider).when(
                          data: (searches) => searches.isNotEmpty
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Recent Searches',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: searches
                                          .map(
                                            (city) => GestureDetector(
                                              onTap: () {
                                                _searchController.text = city;
                                                _performSearch(city);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 8,
                                                ),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: PRIMARY_ORANGE,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  city,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    ),
                                  ],
                                )
                              : Container(),
                          loading: () => const CircularProgressIndicator(
                            color: PRIMARY_ORANGE,
                          ),
                          error: (_, __) => Container(),
                        ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
