import 'package:flutter/material.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../providers/blog_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/post_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<BlogProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Favoriten')),
      body: SafeArea(
        child: favorites.isEmpty
            ? const EmptyState(
                title: 'Keine Favoriten',
                message: 'Markiere Beiträge mit dem Lesezeichen-Symbol.',
                icon: Icons.bookmark_border_rounded,
              )
            : ListView.separated(
                padding: EdgeInsets.all(context.spacing.lg),
                itemBuilder: (context, index) => PostCard(post: favorites[index]),
                separatorBuilder: (_, __) => SizedBox(height: context.spacing.md),
                itemCount: favorites.length,
              ),
      ),
    );
  }
}
