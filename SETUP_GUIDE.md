# NGO Volunteer App - Setup Guide

## Quick Start

This Flutter app is ready to run on both Android and iOS devices. Follow these steps to get started:

## Prerequisites

1. **Flutter SDK** (3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add Flutter to your PATH

2. **Development Environment**
   - Android Studio (for Android development)
   - Xcode (for iOS development, macOS only)
   - VS Code with Flutter extension (optional)

3. **Device Setup**
   - Android device with USB debugging enabled, or Android emulator
   - iOS device with developer profile, or iOS simulator

## Installation Steps

### 1. Verify Flutter Installation
```bash
flutter doctor
```
This command checks your environment and displays a report of the status of your Flutter installation.

### 2. Get Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
# For development (debug mode)
flutter run

# For Android specifically
flutter run -d android

# For iOS specifically (macOS only)
flutter run -d ios
```

### 4. Build for Production

**Android APK:**
```bash
flutter build apk --release
```
The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

**iOS (macOS only):**
```bash
flutter build ios --release
```

## Project Structure

```
ngo_volunteer_app/
├── lib/
│   ├── main.dart                 # App entry point
│   └── screens/
│       ├── home_screen.dart      # Home page
│       └── volunteer_form_screen.dart # Registration form
├── android/                      # Android-specific files
├── ios/                         # iOS-specific files
├── test/                        # Unit and widget tests
├── pubspec.yaml                 # Dependencies and assets
└── README.md                    # Documentation
```

## App Features

### Home Screen
- Welcome message with NGO branding
- Mission statement and focus areas
- Impact statistics
- Call-to-action for volunteer registration

### Volunteer Registration
- Form with name, phone, and city fields
- Comprehensive input validation
- Success confirmation dialog
- Form clearing functionality

### Navigation
- Drawer navigation between screens
- About and Contact information dialogs
- Consistent app branding throughout

## Customization

### Changing NGO Information
1. Edit `lib/screens/home_screen.dart`
2. Update organization name, mission, and statistics
3. Modify contact information in `lib/main.dart`

### Updating App Theme
1. Edit theme configuration in `lib/main.dart`
2. Change primary colors and styling
3. Update app name in `android/app/src/main/AndroidManifest.xml` and `ios/Runner/Info.plist`

### Adding New Features
1. Create new screen files in `lib/screens/`
2. Add navigation options in `lib/main.dart`
3. Update dependencies in `pubspec.yaml` if needed

## Testing

Run the included tests:
```bash
flutter test
```

The test suite includes:
- Widget rendering tests
- Navigation flow tests
- Form validation tests
- User interaction tests

## Troubleshooting

### Common Issues

1. **Flutter Doctor Issues**
   - Follow the specific instructions provided by `flutter doctor`
   - Ensure all required tools are installed

2. **Build Failures**
   - Clean the project: `flutter clean`
   - Get dependencies again: `flutter pub get`
   - Try building again

3. **Device Connection Issues**
   - Check USB debugging is enabled (Android)
   - Verify device is recognized: `flutter devices`
   - Try restarting ADB: `adb kill-server && adb start-server`

4. **iOS Build Issues (macOS)**
   - Open `ios/Runner.xcworkspace` in Xcode
   - Configure signing and provisioning profiles
   - Build from Xcode first, then try Flutter

### Performance Tips

1. **Debug Mode**: Use `flutter run` for development
2. **Release Mode**: Use `flutter run --release` for performance testing
3. **Profile Mode**: Use `flutter run --profile` for performance profiling

## Deployment

### Android Play Store
1. Build release APK: `flutter build apk --release`
2. Or build App Bundle: `flutter build appbundle --release`
3. Upload to Google Play Console

### iOS App Store
1. Build for iOS: `flutter build ios --release`
2. Open in Xcode and archive
3. Upload to App Store Connect

## Support

For technical issues:
1. Check Flutter documentation: https://flutter.dev/docs
2. Review error messages carefully
3. Test on multiple devices/emulators
4. Validate form inputs thoroughly

## Next Steps

After successful setup:
1. Test all app features
2. Customize content for your NGO
3. Add backend integration if needed
4. Prepare for app store submission
5. Plan for user feedback and updates

Happy coding! 🚀