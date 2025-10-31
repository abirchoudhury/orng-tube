# YouTube Clone - Offline Video Player

A cross-platform offline video player app for iOS and Android built with Flutter. This parental control solution allows curated video viewing without exposure to YouTube's algorithm.

## Features

### Core Functionality
- **Offline Video Playback**: Play videos with standard controls (play/pause, seek, fullscreen, quality selection, subtitles)
- **Video Transfer Methods**: 
  - Manual file transfer via USB/Files app
  - Web upload interface over local WiFi
- **Video Management**: Folder organization, thumbnails, search by filename, sort options, favorites system
- **Resume Playback**: Continue from last watched position

### Video Compression
- **Automatic Compression**: Quality presets (High/Medium/Low: 720p/480p/360p)
- **Batch Compression Manager**: Pause/resume functionality
- **Storage Manager**: Shows compression savings
- **Smart Compression**: WiFi-only, charging-only options

### User Interface
- **Modern UI**: Material 3 design with grid/list views
- **Dark Mode**: Light and dark theme support
- **Child-Friendly Design**: Large tap targets, clear icons, simple navigation
- **Responsive**: Works on mobile and web platforms

## Technical Stack

- **Flutter/Dart**: Cross-platform development
- **Riverpod**: State management with Freezed for UI states
- **GetIt**: Dependency injection
- **AutoRoute**: Type-safe navigation
- **SQLite**: Local database storage
- **FFmpeg**: Video compression
- **Shelf**: HTTP server for web upload
- **Chewie**: Video player controls

## Architecture

The app follows Clean Architecture principles with feature-based organization:

```
lib/
├── core/
│   ├── constants/
│   ├── extensions/
│   ├── theme/
│   └── utils/
├── features/
│   ├── video_player/
│   ├── video_library/
│   ├── video_upload/
│   ├── compression/
│   └── settings/
└── main.dart
```

## Getting Started

### Prerequisites
- Git (for cloning Flutter)
- Android Studio / VS Code
- Physical device for testing (recommended)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/abirchoudhury/orng-tube.git
cd youtube-clone
```

2. Set up Flutter environment (project-local installation):
```bash
# Windows Command Prompt
setup_flutter_env.bat

# Windows PowerShell
.\setup_flutter_env.ps1
```

3. Install dependencies:
```bash
flutter pub get
```

4. Generate code:
```bash
dart run build_runner build --delete-conflicting-outputs
```

5. Run the app:
```bash
flutter run
```

### Project-Local Flutter Installation

This project includes Flutter SDK locally in the `flutter/` directory. This ensures:
- Consistent Flutter version across all developers
- No global Flutter installation conflicts
- Easy project setup and deployment

The Flutter SDK is automatically downloaded and configured when you run the setup scripts.

### Platform Setup

#### Android
- Minimum SDK: 21
- Target SDK: 34
- Permissions: Storage access

#### iOS
- Minimum iOS: 12.0
- Permissions: Photo library access

## Usage

### Adding Videos
1. **Manual Transfer**: Copy video files to the app's documents directory
2. **Web Upload**: Use the web interface to upload videos over WiFi

### Video Management
- Browse videos in grid or list view
- Search by filename
- Sort by date, duration, size, etc.
- Add videos to favorites
- Organize into folders

### Compression
- Enable auto-compression in settings
- Choose quality preset (High/Medium/Low)
- Monitor compression progress
- View storage savings

## Database Schema

- **videos**: Video metadata and file information
- **folders**: Video organization
- **favorites**: User's favorite videos
- **compression_queue**: Compression job tracking

## Development

### Code Generation
Run code generation after making changes to:
- Freezed models
- AutoRoute routes
- JSON serialization

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Testing
```bash
# Unit tests
flutter test

# Integration tests
flutter test integration_test/
```

### Linting
```bash
flutter analyze
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Privacy

This app stores all data locally on the device. No data is sent to external servers. Videos and metadata remain private and secure.
