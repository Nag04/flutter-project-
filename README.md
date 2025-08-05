# NGO Volunteer App

A cross-platform mobile application built with Flutter for NGO volunteer registration and information.

## Features

- **Home Page**: Welcome message, NGO information, mission statement, and impact statistics
- **Volunteer Registration**: Form with name, phone, and city validation
- **Navigation Drawer**: Easy navigation between screens
- **Responsive Design**: Works on both Android and iOS devices
- **Form Validation**: Comprehensive input validation and error handling
- **Professional UI**: Clean, modern design with NGO-appropriate color scheme

## Screenshots

The app includes:
- Welcome screen with NGO logo and mission
- Detailed information about the organization's focus areas
- Impact statistics and call-to-action sections
- Volunteer registration form with validation
- Success confirmation dialogs
- Navigation drawer with additional options

## Technical Details

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **Platforms**: Android & iOS
- **Architecture**: Stateful widgets with form validation
- **UI Components**: Material Design components
- **Navigation**: Drawer navigation pattern

## Project Structure

```
lib/
├── main.dart                 # App entry point and main navigation
├── screens/
│   ├── home_screen.dart      # Home page with NGO information
│   └── volunteer_form_screen.dart # Volunteer registration form
```

## Setup Instructions

### Prerequisites

1. Install Flutter SDK (3.0 or higher)
2. Install Android Studio or VS Code with Flutter extensions
3. Set up Android SDK and/or Xcode for iOS development

### Installation

1. Clone or download the project files
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Connect a device or start an emulator
5. Run `flutter run` to launch the app

### Building for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## App Configuration

### Android Configuration
- Package name: `com.hopefoundation.ngo_volunteer_app`
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 34 (Android 14)

### iOS Configuration
- Bundle identifier: Set in Xcode project
- Minimum iOS version: 11.0
- Display name: "Hope Foundation"

## Form Validation

The volunteer registration form includes:
- **Name**: Required, minimum 2 characters, letters and spaces only
- **Phone**: Required, 10-15 digits, supports various formats
- **City**: Required, minimum 2 characters, letters, spaces, hyphens, and periods

## Customization

### Changing NGO Information
Edit the content in `lib/screens/home_screen.dart`:
- Organization name
- Mission statement
- Focus areas
- Impact statistics
- Contact information

### Updating Colors and Theme
Modify the theme in `lib/main.dart`:
- Primary color: `Color(0xFF2E7D32)` (Green)
- Secondary colors and gradients
- Button styles and input decorations

### Adding New Fields
To add more fields to the volunteer form:
1. Add new TextEditingController in `volunteer_form_screen.dart`
2. Create new TextFormField with appropriate validation
3. Update the success dialog to display new information

## Dependencies

- `flutter`: SDK
- `cupertino_icons`: iOS-style icons
- `flutter_lints`: Code analysis

## Testing

The app includes:
- Form validation testing
- UI responsiveness across different screen sizes
- Navigation flow testing
- Input formatting and sanitization

## Future Enhancements

Potential improvements:
- Backend integration for form submission
- Email verification system
- Push notifications
- Volunteer opportunity matching
- Event calendar integration
- Photo upload functionality
- Multi-language support

## Support

For technical support or questions about the app:
- Review the code documentation
- Check Flutter official documentation
- Test on both Android and iOS devices
- Validate form inputs thoroughly

## License

This project is created for educational and NGO purposes. Feel free to modify and adapt for your organization's needs.