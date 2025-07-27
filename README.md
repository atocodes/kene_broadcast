# ATO Designs

A Flutter application for design and creative projects.

## Overview

ATO Designs is a cross-platform Flutter application that provides a foundation for design-focused mobile applications. Built with Flutter 3.24, it supports iOS, Android, Windows, and other platforms.

## Features

- Cross-platform compatibility (iOS, Android, Windows)
- Modern Flutter architecture
- Material Design and iOS-style widgets
- Built-in internationalization support
- Development tools integration

## Prerequisites

- Flutter SDK 3.24 or later
- Dart SDK (included with Flutter)
- Platform-specific development tools:
  - **iOS**: Xcode 12.0 or later
  - **Android**: Android Studio with Android SDK
  - **Windows**: Visual Studio 2019 or later with C++ tools

## Getting Started

1. **Install Flutter**
   ```bash
   # Follow the official Flutter installation guide
   # https://docs.flutter.dev/get-started/install
   ```

2. **Clone and setup the project**
   ```bash
   git clone <repository-url>
   cd ato_designs
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # Run on connected device/emulator
   flutter run
   
   # Run on specific platform
   flutter run -d windows
   flutter run -d ios
   flutter run -d android
   ```

## Project Structure

```
ato_designs/
├── lib/                    # Main application code
├── android/               # Android-specific files
├── ios/                   # iOS-specific files  
├── windows/               # Windows-specific files
├── test/                  # Unit and widget tests
├── analysis_options.yaml # Dart analyzer configuration
└── pubspec.yaml          # Project dependencies
```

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

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Guide](https://dart.dev/guides)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Material Design Guidelines](https://material.io/design)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and analysis
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
