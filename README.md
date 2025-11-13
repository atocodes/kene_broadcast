# Kene Broadcast

A cross-platform Flutter application designed as a multi social-media posting tool for design and creative projects.

## Overview

Kene Broadcast is being built as a multi social-media posting application that aims to let you author and publish design-focused posts across several platforms from a single codebase. The project scaffolds core features (post creation, media handling, scheduling hooks and channel management) and provides a foundation for adding platform adapters.

Important: At the moment this repository contains only the Telegram integration. Other social media platforms (Twitter/X, Instagram, Facebook, Mastodon, etc.) are planned and under development — see the Roadmap section.

## Key features

- Single authoring surface for text + images
- Channel and profile integration (Telegram supported now)
- Forms and widgets for announcement and dynamic posts
- Pluggable architecture for adding more platforms
- Basic services for network, storage, and notification handling

## Prerequisites

- Flutter SDK 3.24 or later
- Dart SDK (included with Flutter)
- Platform-specific development tools when building for that platform:
   - **iOS**: Xcode 12.0 or later
   - **Android**: Android Studio with Android SDK
   - **Windows**: Visual Studio 2019 or later with C++ tools

## App keys / Credentials (for new cloners)

This project requires a small set of keys and configuration values to connect to services and platform APIs. For local development you can populate the values inside `lib/core/common/appkeys.dart`, but keep secrets out of source control in production. Consider using environment variables, a secure store, or CI/CD secret management for production deployments.

Required values (examples / placeholders):

- apiToken: a server API token used by the app backend (string)
- baseUrl: base URL for the backend API
- CHANNELUSERNAME: the Telegram channel username (e.g. @yourchannel)
- TELEGRAMBOTOKEN: the Telegram bot token (format: 123456:ABC-DEF...)

Suggested minimal `appkeys.dart` template (replace the placeholders):

```dart
class AppKeys {
   // Telegram-specific settings
   // Replace with your channel username (include the leading @ if you prefer)
   static String CHANNELUSERNAME = "@your_channel_username";

   // Replace with your Telegram Bot Token from BotFather
   // Format: 123456789:AAEx... (keep this secret)
   static String TELEGRAMBOTOKEN = "REPLACE_WITH_TELEGRAM_BOT_TOKEN";
}
```

Notes and best practices:

- Never commit real bot tokens or API secrets to a public repository.
- For local testing it's ok to temporarily add your keys to `appkeys.dart`, but add appropriate ignore rules (or use a private branch).
- Prefer environment-backed configuration for CI and production.

## Getting Started

1. Install Flutter (follow the official guide):

```bash
# https://docs.flutter.dev/get-started/install
```

2. Clone and setup the project:

```bash
git clone <repository-url>
cd kene_broadcast
flutter pub get
```

3. Add your credentials (see App keys / Credentials above). For quick local testing you can edit `lib/core/common/appkeys.dart` and populate the placeholder values.

4. Run the app on a device or emulator:

```bash
flutter run
```

## Project Structure

```
kene_broadcast/
├── lib/                    # Main application code (features, core services)
├── android/                # Android-specific files
├── ios/                    # iOS-specific files
├── windows/                # Windows-specific files
├── test/                   # Unit and widget tests
├── analysis_options.yaml   # Dart analyzer configuration
└── pubspec.yaml            # Project dependencies
```

## Roadmap

- [x] Telegram integration (current)
- [ ] Twitter/X integration
- [ ] Instagram integration
- [ ] Facebook/Meta integration
- [ ] Mastodon integration
- [ ] Scheduling & retry logic across platforms
- [ ] Secure credential storage and CI secrets integration

If you'd like to contribute an adapter for another platform, follow the existing `feature/social_media` architecture: platform-specific datasource -> repository impl -> usecase -> presentation widget/adapter.

## Development

### Code Analysis

```bash
flutter analyze
```

### Testing

```bash
flutter test
```

### Building

```bash
# Build for release
flutter build apk          # Android
flutter build ios          # iOS
flutter build windows      # Windows
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and analysis
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
