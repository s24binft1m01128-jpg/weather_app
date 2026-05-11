# Google Maps Setup Guide

The weather app now uses **Google Maps** for the Radar screen instead of OpenStreetMap. To make the map functional, you need to configure Google Maps API keys for both Android and iOS.

## 🔑 Getting Your API Keys

### Step 1: Create a Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable the **Maps SDK for Android** and **Maps SDK for iOS** APIs:
   - Click "Manage APIs"
   - Search for "Maps SDK for Android"
   - Click "Enable"
   - Repeat for "Maps SDK for iOS"

### Step 2: Create API Keys

1. Go to **Credentials** in the Cloud Console
2. Click **Create Credentials** → **API Key**
3. You now have an API key - copy it

### Step 3: Add API Key to Android

**Option A: Using AndroidManifest.xml (Current Setup)**

- Edit `android/app/src/main/AndroidManifest.xml`
- Find the line: `android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"`
- Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` with your actual API key

**Example:**

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyDxxxxxxxxxxxxxxxxxxxxxxxxxxx" />
```

### Step 4: Add API Key to iOS

- Edit `ios/Runner/Info.plist`
- Find the line: `<string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>`
- Replace `YOUR_GOOGLE_MAPS_API_KEY_HERE` with your actual API key

**Example:**

```xml
<key>com.google.ios.API_KEY</key>
<string>AIzaSyDxxxxxxxxxxxxxxxxxxxxxxxxxxx</string>
```

## 🔒 Securing Your API Key (Recommended)

1. **Enable API Key Restrictions** in Google Cloud Console:
   - Go to **Credentials** → Your API Key
   - Set **Application restrictions**:
     - **Android apps**: Add your package name (com.weatherwave.app) and SHA-1 certificate fingerprint
     - **iOS apps**: Add your Bundle ID (com.weatherwave.app)

2. **Restrict API Usage**:
   - Under "API restrictions", select "Maps SDK for Android" and "Maps SDK for iOS"

## 🧪 Testing

1. Run the app: `flutter run`
2. Navigate to the **Radar Map** screen
3. You should see an interactive Google Map with the current location marker

## ❓ Troubleshooting

### Map Shows Grey/Black Screen

- API key is invalid or not configured
- Check AndroidManifest.xml and Info.plist are correctly updated
- Verify API keys are enabled in Google Cloud Console

### "E/PlatformViewsController" Error

- Google Maps API key is missing from AndroidManifest.xml
- Ensure the `<meta-data>` tag is inside the `<application>` tag

### Maps Work on Emulator but not Device

- Check API key restrictions - may need to disable restrictions for testing
- Verify package name and SHA-1 fingerprint match

## 📝 Get SHA-1 Fingerprint for Android

Run this command to get your app's SHA-1 fingerprint:

```bash
cd android
./gradlew signingReport
```

Look for the "SHA-1" line and add it to your API key restrictions in Google Cloud Console.

## 🚀 Deployment

Before publishing:

1. Create separate API keys for development and production
2. Enable all necessary API restrictions
3. Test on both Android and iOS devices
4. Monitor API usage in Google Cloud Console to avoid unexpected charges
