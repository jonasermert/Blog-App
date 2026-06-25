import 'package:flutter/material.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../models/blog_post.dart';
import '../providers/blog_provider.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.post});

  final BlogPost post;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: post.isFavorite ? 'Favorit entfernen' : 'Als Favorit markieren',
      onPressed: () => context.read<BlogProvider>().toggleFavorite(post.id),
      icon: Icon(
        post.isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        color: post.isFavorite ? context.colors.primary : context.colors.textMuted,
      ),
    );
  }
}
