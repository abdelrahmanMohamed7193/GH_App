# Aqarat

Real-estate mobile app (Android & iOS) built with Flutter.

## Stack
- State management: `flutter_bloc` (Cubit)
- DI: `get_it`
- Networking: `dio`
- Localization: `easy_localization` (Arabic / English, keys in `lib/lang/`)
- Responsive UI: `flutter_screenutil`

## Structure
- `lib/core/` – shared services, theme, router, widgets
- `lib/features/<feature>/` – `data/` (models, repos) and `presentation/` (cubits, views, widgets)

## Run
```bash
flutter pub get
flutter run
```

## Checks
```bash
flutter analyze
flutter test
```
