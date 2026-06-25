import 'package:flutter/material.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../providers/blog_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/post_card.dart';
import 'add_post_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<BlogProvider>().posts;
    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && context.isDark);

    return Scaffold(
      appBar: AppBar(
        title: const Text('BlogApp'),
        actions: [
          IconButton(
            tooltip: 'Favoriten',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
            icon: const Icon(Icons.bookmarks_rounded),
          ),
          Padding(
            padding: EdgeInsets.only(right: context.spacing.md),
            child: TwThemeSwitch(
              isDark: isDark,
              onChanged: (value) =>
                  onThemeModeChanged(value ? ThemeMode.dark : ThemeMode.light),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: posts.isEmpty
            ? const EmptyState(
                title: 'Noch keine Beiträge',
                message: 'Erstelle deinen ersten Blogbeitrag über den Plus-Button.',
                icon: Icons.edit_note_rounded,
              )
            : ListView.separated(
                padding: EdgeInsets.all(context.spacing.lg),
                itemBuilder: (context, index) => PostCard(post: posts[index]),
                separatorBuilder: (_, __) => SizedBox(height: context.spacing.md),
                itemCount: posts.length,
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddPostScreen()),
        ),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Beitrag'),
      ),
    );
  }
}
