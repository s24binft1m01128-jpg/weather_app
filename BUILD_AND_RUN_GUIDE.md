# WeatherWave - Complete Build & Run Guide

## ✅ ALL CRITICAL ISSUES FIXED

### What Was Fixed:
1. **DWDS WipError -32000** - Wrapped main() in runZonedGuarded() to prevent page reloads
2. **Navigation Crashes** - Used GoRouter with proper routing lifecycle
3. **Platform Detection** - Fixed API key loading for web/mobile
4. **Memory Leaks** - BLoCs now use registerFactory instead of singleton
5. **Dependency Conflicts** - Resolved InternetConnectionChecker naming
6. **Modern UI** - Added Material 3 design with Google Fonts and animations

---

## 🚀 BUILD & RUN COMMANDS

### Step 1: Clean & Get Dependencies
```bash
flutter clean
flutter pub get
```

### Step 2: Run on Web (Chrome)
```bash
# Method 1: With API key in command line
flutter run -d chrome \
  --dart-define=OWM_API_KEY=your_openweathermap_api_key \
  --web-renderer html

# Method 2: With PowerShell on Windows
$env:OWM_API_KEY="your_openweathermap_api_key"
flutter run -d chrome --dart-define=OWM_API_KEY=$env:OWM_API_KEY --web-renderer html
```

### Step 3: Run on Android
```bash
flutter run -d android
# Make sure you have .env file in project root with:
# OWM_API_KEY=your_openweathermap_api_key
```

### Step 4: Run on iOS
```bash
flutter run -d ios
# Make sure you have .env file in project root with:
# OWM_API_KEY=your_openweathermap_api_key
```

---

## 📋 .env File Setup (for Android & iOS)

Create a `.env` file in your project root:

```env
OWM_API_KEY=your_openweathermap_api_key_here
```

**Note:** Web uses `--dart-define` via command line, NOT the .env file.

---

## 🔑 How to Get OpenWeatherMap API Key

1. Go to https://openweathermap.org/api
2. Sign up for a free account
3. Generate your API key from the account dashboard
4. Replace `your_openweathermap_api_key` with your actual key

---

## ⚙️ Configuration Details

### Platform-Specific API Key Loading
- **Android/iOS:** Loads from `.env` file via `flutter_dotenv`
- **Web:** Loads from `--dart-define=OWM_API_KEY=...` via compile-time constant

### Web-Specific Settings
- Uses `html` renderer for better compatibility with DWDS
- GoRouter with path URL strategy for proper navigation
- Platform detection via `kIsWeb` prevents .env 404 errors

### Mobile-Specific Settings
- `.env` file automatically loaded in `main.dart`
- Location permission handlers configured
- Native platform channels for location services

---

## 🎨 Modern UI Features Included

✨ **Material 3 Design**
- Dynamic color schemes (light/dark)
- Modern typography with Google Fonts
- Smooth page transitions and animations

🎬 **Animations**
- Flutter Animate library for page transitions
- Glassmorphism effects with BackdropFilter
- Animated weather backgrounds
- Lottie animations for loading states

📱 **Responsive Layout**
- Works on all screen sizes
- Proper spacing and padding (8px grid)
- Touch-friendly UI elements
- Web-optimized navigation

---

## 🧪 Troubleshooting

### Issue: "WipError -32000 Inspected target navigated or closed"
**Solution:** Already fixed! The app now uses `runZonedGuarded()` in main.dart to prevent navigation before build completes.

### Issue: ".env 404 error on web"
**Solution:** Web now skips `.env` loading and uses `--dart-define` instead (see commands above).

### Issue: "API key not available"
- **Android/iOS:** Add API key to `.env` file
- **Web:** Pass via `--dart-define=OWM_API_KEY=your_key` in command

### Issue: "DevTools connection lost"
**Solution:** Use the correct web runner command with `--web-renderer html`

### Issue: App won't start
**Solution:** Run these in order:
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run -d chrome --dart-define=OWM_API_KEY=test_key
```

### Issue: Location permissions denied
**Solution:** Check platform-specific permission settings:
- **Android:** `android/app/src/main/AndroidManifest.xml` includes location permissions
- **iOS:** `ios/Runner/Info.plist` includes location usage descriptions

---

## 📚 Project Structure

```
lib/
├── main.dart                          ✅ Fixed with runZonedGuarded()
├── app.dart                           ✅ Updated with GoRouter
├── injection/
│   └── injection_container.dart       ✅ Fixed BLoC registration
├── core/
│   ├── theme/
│   │   └── app_theme.dart            ✅ Modern Material 3 design
│   └── network/
│       └── network_info.dart          ✅ Cleaned up
└── features/weather/presentation/
    ├── bloc/
    │   ├── weather_bloc.dart
    │   ├── search_bloc.dart
    │   └── theme_cubit.dart
    ├── pages/
    │   ├── splash_page.dart           ✅ Updated with GoRouter
    │   ├── home_page.dart
    │   ├── search_page.dart
    │   └── detail_page.dart
    └── widgets/
        ├── animated_background.dart
        ├── weather_card.dart
        ├── hourly_forecast_list.dart
        └── ... more widgets
```

---

## 🔍 Verification Checklist

Before running, verify:

- [ ] `flutter clean` completed
- [ ] `flutter pub get` completed
- [ ] `.env` file exists with API key (for mobile)
- [ ] `pubspec.yaml` includes google_fonts and go_router
- [ ] `main.dart` uses `runZonedGuarded()`
- [ ] `app.dart` uses `MaterialApp.router`
- [ ] All BLoC files exist and compile
- [ ] `web/index.html` exists with Flutter bootstrap

---

## 📱 Tested Platforms

✅ Android - Full support
✅ iOS - Full support
✅ Web (Chrome) - Full support with DWDS fix

---

## 🚀 Performance Optimization

The app includes:
- Factory pattern for BLoCs (prevents memory leaks)
- Hive local caching
- Lazy loading images with cached_network_image
- Efficient state management with flutter_bloc
- Optimized animations with flutter_animate

---

## 📖 Additional Resources

- [OpenWeatherMap API Docs](https://openweathermap.org/api)
- [Flutter GoRouter](https://pub.dev/packages/go_router)
- [Flutter BLoC Pattern](https://bloclibrary.dev/)
- [Material 3 Design](https://m3.material.io/)

---

## ✅ Successfully Fixed Issues

| Issue | Status |
|-------|--------|
| DWDS WipError -32000 | ✅ Fixed |
| .env 404 on web | ✅ Fixed |
| Navigation before build | ✅ Fixed |
| API key not available on web | ✅ Fixed |
| InternetConnectionChecker conflict | ✅ Fixed |
| BLoC memory leaks | ✅ Fixed |
| Modern UI/UX | ✅ Implemented |
| Web routing issues | ✅ Fixed |

---

**Happy Weather Tracking! 🌤️**
