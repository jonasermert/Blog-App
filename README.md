# BlogApp

Mit BlogApp kannst du ohne Konto Beiträge schreiben und löschen, Details lesen und Favoriten markieren. Die App speichert die Daten lokal mit Hive. Du kannst zwischen hellem und dunklem Design wechseln.

## Web-Version nutzen

Lade das Web-Archiv und die SHA-256-Prüfsumme aus den [GitHub-Releases](https://github.com/jonasermert/Blog-App/releases) herunter. Die [Anleitung zu v1.0.0](releases/v1.0.0.md) beschreibt die Prüfung und den lokalen Start.

Verwende beim nächsten Start dasselbe Browserprofil und dieselbe Adresse einschließlich Port, damit du deine Beiträge wiederfindest. Beim Löschen der Websitedaten gehen sie verloren.

## Entwickeln

Für Version 1.0.0 verwenden wir Flutter 3.44.1 mit Dart 3.12.1. Das lokale Paket `packages/jonas_theme` ist Teil des Repositorys.

```bash
flutter pub get --enforce-lockfile
flutter run -d chrome
```

## Web-Release bauen

Unter macOS und Linux benötigst du zusätzlich Bash, `zip`, `unzip` und `shasum`.

```bash
bash tool/build_web_release.sh
```

Das Skript prüft die gesperrten Abhängigkeiten, führt die statische Analyse und die Tests aus und baut die App mit lokalem CanvasKit. In `build/release/` liegen anschließend das geprüfte ZIP und die zugehörige SHA-256-Datei.

## Auf GitHub veröffentlichen

Ein Push auf einen Branch wie `release/v1.0.0`, der eine Datei unter `releases/v*.md` ändert, startet den [Release-Workflow](.github/workflows/release.yml). **Die Veröffentlichung erfolgt vor dem Merge.** Ergänze die Release-Notizen daher erst, wenn der Stand zur Veröffentlichung bereit ist.

Der Branch muss zur Version aus `pubspec.yaml` ohne Buildnummer passen. Für `1.0.0+1` erwartet der Workflow `release/v1.0.0` und `releases/v1.0.0.md`. Nach erfolgreichem Build veröffentlicht GitHub Actions das geprüfte Archiv und die Prüfsumme am getesteten Commit. Bestehende Releases werden nicht überschrieben.

## Schriften

Die App enthält [Inter](https://github.com/google/fonts/tree/main/ofl/inter) und [Roboto](https://github.com/google/fonts/tree/main/ofl/roboto) unter der SIL Open Font License 1.1. Die Lizenztexte liegen unter [assets/fonts](assets/fonts).
