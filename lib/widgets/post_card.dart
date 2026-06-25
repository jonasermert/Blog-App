import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../models/blog_post.dart';
import '../providers/blog_provider.dart';
import '../screens/post_detail_screen.dart';
import 'favorite_button.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final BlogPost post;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd.MM.yyyy').format(post.createdAt);
    final preview = post.content.length > 140
        ? '${post.content.substring(0, 140)}...'
        : post.content;

    return TwCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => PostDetailScreen(postId: post.id)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  post.title,
                  style: context.text.title.copyWith(
                    color: context.colors.text,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              FavoriteButton(post: post),
            ],
          ),
          SizedBox(height: context.spacing.sm),
          Text(
            preview,
            style: context.text.body.copyWith(color: context.colors.textMuted),
          ),
          SizedBox(height: context.spacing.lg),
          Row(
            children: [
              TwBadge(label: formattedDate, icon: Icons.calendar_today_rounded),
              const Spacer(),
              IconButton(
                tooltip: 'Löschen',
                onPressed: () => context.read<BlogProvider>().deletePost(post.id),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: context.colors.destructive,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
