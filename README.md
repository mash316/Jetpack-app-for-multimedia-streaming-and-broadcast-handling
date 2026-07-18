# Jetpack App for Multimedia Streaming and Broadcast Handling

This repository contains the source code for the "Jetpack app for multimedia streaming and broadcast handling" assignment.

## Project Overview
This application is built using Flutter and demonstrates various multimedia and system-level features including:
- **Audio Streaming**: Playback and management of audio streams.
- **Video Streaming**: Video playback capabilities.
- **Broadcast Handling**:
    - Monitoring Battery status changes.
    - Custom Broadcast Intent handling (Send/Receive).
- **Image Processing**: Image scaling and display.

## Project Structure
- `lib/screens/`: Contains the UI for each feature (Audio, Video, Battery, Broadcast, Image).
- `lib/services/`: Contains background services like `BroadcastService`.
- `lib/main.dart`: Application entry point.

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version recommended)
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/mash316/Jetpack-app-for-multimedia-streaming-and-broadcast-handling.git
   ```
2. Navigate to the project directory:
   ```bash
   cd "2nd assignment_489"
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application:
   ```bash
   flutter run
   ```

## Note
This project adheres to clean code practices and excludes build artifacts as per the `.gitignore` configuration.
