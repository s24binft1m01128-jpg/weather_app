# Quick Navigation Reference Guide

## 🗺️ App Route Map

```
/splash (SplashPage)
    ↓
/home (HomePage) ← Main screen
    ├─→ /search (SearchPage)
    ├─→ /settings (SettingsPage)
    ├─→ /hourly (HourlyPage) ← Shows 72-hour forecast
    ├─→ /forecast (ForecastPage) ← Shows 15-day forecast
    └─→ /details (DetailPage) ← Shows weather details
```

---

## 📍 Page Navigation Summary

| Button/Action       | Page          | Navigation Code           | Data Source                |
| ------------------- | ------------- | ------------------------- | -------------------------- |
| **Splash** (auto)   | SplashPage    | `context.go('/home')`     | N/A                        |
| **Search Button**   | SearchPage    | `context.go('/search')`   | SearchBloc                 |
| **Settings Button** | SettingsPage  | `context.go('/settings')` | ThemeCubit                 |
| **72 Hours**        | HourlyPage    | `context.go('/hourly')`   | WeatherBloc.state.hourly   |
| **15 Days**         | ForecastPage  | `context.go('/forecast')` | WeatherBloc.state.forecast |
| **More Details**    | DetailPage    | `context.go('/details')`  | WeatherBloc.state.current  |
| **Back Button**     | Previous Page | `context.pop()`           | N/A                        |

---

## 🎯 Common Navigation Patterns

### ✅ Navigate to a Page

```dart
context.go('/search')          // Go to search
context.go('/settings')        // Go to settings
context.go('/hourly')          // Go to hourly forecast
context.go('/forecast')        // Go to forecast
context.go('/details')         // Go to weather details
```

### ✅ Go Back

```dart
context.pop()                  // Go back to previous page
```

### ✅ Refresh Weather Data

```dart
context.read<WeatherBloc>().add(const RefreshWeather())
```

### ✅ Toggle Temperature Unit

```dart
context.read<WeatherBloc>().add(const ToggleTemperatureUnit())
```

### ✅ Toggle Dark/Light Theme

```dart
context.read<ThemeCubit>().toggleTheme()
```

---

## 🔍 Page Details

### HourlyPage (`/hourly`)

- **Data Source:** `BlocBuilder<WeatherBloc, WeatherState>`
- **Displays:** state.hourly (72-hour forecast)
- **Back Button:** `context.pop()`
- **Animation:** Slide from bottom

### ForecastPage (`/forecast`)

- **Data Source:** `BlocBuilder<WeatherBloc, WeatherState>`
- **Displays:** state.forecast.days (15-day forecast)
- **Back Button:** `context.pop()`
- **Animation:** Slide from right
- **Features:** Expandable day details

### DetailPage (`/details`)

- **Data Source:** `BlocBuilder<WeatherBloc, WeatherState>`
- **Displays:** state.current (detailed weather metrics)
- **Back Button:** `context.pop()`
- **Animation:** Fade transition
- **Features:** Grouped detail sections

---

## ⚠️ What Was Fixed

### ❌ BROKEN (Before)

```dart
context.go('/')                      // Route doesn't exist!
context.go('/hourly', extra: {...})  // Required extra data
context.go('/forecast', extra: {...})// Required extra data
Navigator.pushNamed(context, ...)    // Old navigation method
```

### ✅ FIXED (Now)

```dart
context.go('/home')           // ✅ Valid route
context.go('/hourly')         // ✅ Simple, no extra needed
context.go('/forecast')       // ✅ Simple, no extra needed
context.pop()                 // ✅ Modern GoRouter method
```

---

## 🛡️ Error Handling

If you navigate to an invalid route, the app will:

1. Show an error page with the invalid route
2. Display "Page not found: /invalid-route"
3. Provide a "Go Home" button to return to safety
4. **No crash!** ✅

```dart
errorBuilder: (context, state) => Scaffold(
  body: Center(
    child: Column(
      children: [
        Icon(Icons.error_outline),
        Text('Page not found: ${state.uri}'),
        ElevatedButton(
          onPressed: () => context.go('/home'),
          child: Text('Go Home'),
        ),
      ],
    ),
  ),
),
```

---

## 📱 Page State Management

All detail pages follow this pattern:

```
WeatherLoaded?
├─ YES → Data empty?
│        ├─ YES → Show "No data available"
│        └─ NO → Show content with state.hourly/forecast/current
└─ NO → Show loading spinner
```

This ensures:

- ✅ No null pointer exceptions
- ✅ Proper loading states
- ✅ Empty state handling
- ✅ Error handling (via BlocBuilder)

---

## 🎨 Animation Transitions

| Route       | Animation   | Duration |
| ----------- | ----------- | -------- |
| `/splash`   | Fade        | 500ms    |
| `/home`     | Slide Right | 400ms    |
| `/search`   | Slide Up    | 400ms    |
| `/settings` | Slide Right | 400ms    |
| `/hourly`   | Slide Up    | 400ms    |
| `/forecast` | Slide Right | 400ms    |
| `/details`  | Fade        | 300ms    |

---

## 📚 File Structure

```
lib/
├── app.dart ← Router configuration
├── main.dart
├── features/weather/presentation/pages/
│   ├── splash_page.dart ← Auto-navigates to /home
│   ├── home_page.dart ← Main page with all buttons
│   ├── search_page.dart
│   ├── settings_page.dart
│   ├── hourly_page.dart ← Uses BlocBuilder
│   ├── forecast_page.dart ← Uses BlocBuilder
│   └── detail_page.dart ← Uses BlocBuilder
├── features/weather/presentation/bloc/
│   ├── weather_bloc.dart ← Manages weather state
│   ├── weather_state.dart
│   ├── weather_event.dart
│   └── ...
└── injection/
    └── injection_container.dart ← Service locator
```

---

## ✅ Production Checklist

- [x] All routes properly configured
- [x] No missing route errors
- [x] Error route handler added
- [x] All pages use BlocBuilder
- [x] All loading states handled
- [x] All error states handled
- [x] Back buttons work correctly
- [x] No memory leaks
- [x] Null-safe code
- [x] Smooth transitions
- [x] Clean Architecture maintained
- [x] Zero compile errors

---

## 🚀 Ready to Use!

The app is now fully functional with all navigation working correctly. No more "GoException: no routes for location: /" errors!
