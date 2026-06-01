# Hikepedia

Hikepedia is a Flutter app for browsing hiking trails and basic trail-planning
information. It presents local trail cards, trail detail pages, gear links, and
external map directions in a simple mobile-friendly interface.

## Features

- Trail browsing screen with images and quick details
- Trail detail pages with distance, elevation, difficulty, estimated time, and
  descriptions
- External Google Maps direction links
- Gear/resource links
- Dark themed Flutter UI
- Android, web, and Windows project targets included

## Tech Stack

- Flutter
- Dart
- `url_launcher` for opening map and product links

## Project Structure

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | App entry point and theme setup |
| `lib/screens/home_screen.dart` | Main trail browsing experience |
| `lib/screens/trail_detail_screen.dart` | Trail detail page |
| `assets/images/` | App image assets |

## Run Locally

```powershell
flutter pub get
flutter run
```

To choose a target device:

```powershell
flutter devices
flutter run -d <device-id>
```

## Notes

This app was created as a university Flutter project. Image assets are included
for the local demo experience; confirm image ownership or replace them with
licensed assets before using the project commercially.
