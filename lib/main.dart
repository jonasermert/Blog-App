import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import 'providers/blog_provider.dart';
import 'screens/home_screen.dart';
import 'services/blog_storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final storage = BlogStorageService();
  await storage.init();

  runApp(BlogApp(storage: storage));
}

class BlogApp extends StatefulWidget {
  const BlogApp({super.key, required this.storage});

  final BlogStorageService storage;

  @override
  State<BlogApp> createState() => _BlogAppState();
}

class _BlogAppState extends State<BlogApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BlogProvider(widget.storage),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Jonas Blog',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
        home: HomeScreen(
          themeMode: _themeMode,
          onThemeModeChanged: _setThemeMode,
        ),
      ),
    );
  }
}
