# MagicSlides - Flutter App

A Flutter application that generates presentations from topics using the MagicSlides API.

## Features

- ✅ User Authentication (Signup/Login with Supabase)
- ✅ Topic-based Presentation Generation
- ✅ Default and Editable Template Options
- ✅ Advanced Customization (slide count, language, AI images, etc.)
- ✅ Presentation Download
- ✅ Clean MVVM Architecture with Provider

## Prerequisites

- Flutter SDK (3.10.0 or higher)
- Android Studio / VS Code
- MagicSlides API Access ID

## Setup Instructions

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd magicslides
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure API Access ID

Open `lib/services/api/api_constants.dart` and update line 10:

```dart
static const String accessId = 'YOUR_MAGICSLIDES_API_ACCESS_ID';
```

Replace `'YOUR_MAGICSLIDES_API_ACCESS_ID'` with your actual access ID from [MagicSlides](https://www.magicslides.app/docs-api).

### 4. Run the App

```bash
flutter run
```

## How to Use

1. **Sign Up / Login** - Create an account or login with existing credentials
2. **Enter Topic** - Type your presentation topic
3. **Choose Template**:
   - **Default Template** - Quick generation with default settings
   - **Editable Template** - Customize slide count, language, AI images, etc.
4. **Generate** - Click "Generate Presentation"
5. **Download** - Download the generated presentation to your device

## Architecture

### MVVM + Provider

```
lib/
├── auth/                    # Authentication logic
├── models/                  # Data models
│   ├── request/            # API request models
│   └── response/           # API response models
├── services/               # Business logic
│   ├── api/               # API service and constants
│   └── repositories/      # Data repositories
├── viewmodels/            # State management
├── views/                 # UI screens
├── widgets/               # Reusable UI components
└── main.dart             # App entry point
```

### State Management

- **Provider** for dependency injection and state management
- **ChangeNotifier** for reactive updates
- Separation of concerns with ViewModels

## Database

**Supabase** - Cloud-based PostgreSQL database for user authentication

- Email/Password authentication
- Persistent sessions
- Secure credential storage

## API Integration

**MagicSlides API** - Topic to PPT generation

- Endpoint: `https://api.magicslides.app/public/api/ppt_from_topic`
- Supports 60+ templates
- Customizable options (slides, language, AI images, etc.)
- Returns downloadable presentation URL

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  supabase: ^2.10.0
  supabase_flutter: ^2.10.3
  provider: ^6.1.2
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  http: ^1.2.0
  dio: ^5.4.0
  flutter_pdfview: ^1.3.2
  path_provider: ^2.1.2
  permission_handler: ^11.3.0
  open_file: ^3.3.2
```

## Build APK

### Debug APK

```bash
flutter build apk --debug
```

### Release APK

```bash
flutter build apk --release
```

APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

## Known Issues

None currently. All features are working as expected.

## Troubleshooting

### "Internal server error" when generating

- **Cause**: Invalid or missing Access ID
- **Fix**: Update `api_constants.dart` with your actual MagicSlides API access ID

### Download not working

- **Cause**: Storage permissions not granted
- **Fix**: Grant storage permissions when prompted

### App crashes on startup

- **Cause**: Supabase configuration issue
- **Fix**: Verify Supabase URL and anon key in `main.dart`

## License

This project is created for educational purposes.

## Support

For MagicSlides API support, visit: https://www.magicslides.app/docs-api

---

**Built with Flutter** 💙
