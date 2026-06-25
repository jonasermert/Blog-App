# Jonas Theme

Tailwind-inspirierte Flutter Theme-Architektur mit:

- `tokens/` für primitive Design Tokens
- `extensions/` für semantische ThemeExtensions
- `components/` für wiederverwendbare UI-Bausteine
- `responsive/` für Tailwind-artige Breakpoints
- `utils/` für `context.colors`, `context.spacing`, `context.radius`, `context.text`, `context.shadows`

## Verwendung

```dart
MaterialApp(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system,
  home: const MyPage(),
);
```

```dart
Text('Hello', style: context.text.displayLg)
SizedBox(height: context.spacing.lg)
TwButton.primary(label: 'Get started', onPressed: () {})
TwThemeSwitch(isDark: isDark, onChanged: setThemeMode)
```
