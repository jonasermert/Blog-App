# BlogApp

Eine kleine Flutter-Blog-App ohne Login. Beiträge werden lokal mit Hive gespeichert.

## Features

- Beiträge hinzufügen
- Beiträge löschen
- Beiträge als Favorit/Lesezeichen markieren
- Favoriten-Übersicht
- Detailansicht
- Lokale Speicherung mit Hive
- Light/Dark Mode
- Lokales `jonas_theme` Package

## Start

```bash
flutter create .
flutter pub get
flutter run
```

## Struktur

```text
lib/
  main.dart
  models/
  providers/
  screens/
  services/
  widgets/
packages/
  jonas_theme/
```
