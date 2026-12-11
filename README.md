# Zekr

A Flutter azkar app: browse the adhkar by category, read them one at a time with a tap counter, and keep favorites on the device.

![Flutter](https://img.shields.io/badge/Flutter-172033?style=flat-square) ![Dart](https://img.shields.io/badge/Dart-172033?style=flat-square) ![Cubit](https://img.shields.io/badge/Cubit-172033?style=flat-square) ![Shared Preferences](https://img.shields.io/badge/Shared%20Preferences-172033?style=flat-square)

## Features

- **Home screen** with the main categories and a shortcut into the full list.
- **15 categories of adhkar** bundled as JSON assets (morning, evening, sleep, after prayer, ruqyah, anxiety, rizq, rain, travel-related and more) — everything works offline, with no account or backend.
- **Reading screen** showing one zikr per page, with swipe navigation and previous/next buttons.
- **Tap counter** on each zikr card: counts up to the zikr's repeat target, with a progress ring, and resets when the count is reached.
- **Favorites**: add any zikr from the reading screen, remove it by swiping in the favorites tab. Favorites are stored locally with Shared Preferences.
- Quranic text styling and bundled Arabic fonts (Amiri for Quranic text, Cairo for the interface).
- Responsive layout with `flutter_screenutil`.

## Tech stack

Flutter, Dart, `flutter_bloc` (Cubit), `dart_either` for result handling, `shared_preferences` for local favorites, `flutter_svg`, `percent_indicator`, `auto_size_text`, `flutter_screenutil`.

## Project structure

```text
lib/
  core/          constants, helpers, routing, themes (colors, text styles)
  data/          datasources and repositories for azkar, categories and favorites
  models/        azkar, category and zikr models
  view/ui/
    screens/     home, categories, details, favorites, search, settings, splash, onboarding
    widgets/     zikr card, bottom navigation bar, next/previous buttons, Quranic text
  view_model/    azkar_cubit, favorite_cubit
assets/
  json/categories.json          category list and file paths
  json/azkar-ar/*.json          the adhkar themselves
  fonts/, imgs/, svgs/          fonts and decorations
```

## Status

Working end to end: home, categories, the reading screen with the counter, and favorites.

Still in progress: the search, settings and onboarding screens are routed but are placeholders for now. The app is Arabic-only.

## Run locally

### Requirements

- Flutter SDK with Dart compatible with `^3.11.3` (the constraint in `pubspec.yaml`).
- A configured Android emulator or connected device.

### Get the project

```bash
git clone https://github.com/Mo123elsayed/zekr.git
cd zekr
flutter pub get
```

### Configuration

No API key, backend or configuration needed. All content is bundled in `assets/json/`.

### Start the app

```bash
flutter run
```

## Author

Mohamed Elsayed — Junior Flutter Developer

- Portfolio: [mo123elsayed.github.io/my-portofolio](https://mo123elsayed.github.io/my-portofolio/)
- LinkedIn: [muhammedelsayed-dev](https://www.linkedin.com/in/muhammedelsayed-dev)
- Email: muhammed.elsayed.usc@gmail.com
