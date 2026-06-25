import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jonas_theme/jonas_theme.dart';
import 'package:provider/provider.dart';

import '../providers/blog_provider.dart';
import '../widgets/favorite_button.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({super.key, required this.postId});

  final String postId;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BlogProvider>();
    final post = provider.postById(postId);

    if (post == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Beitrag wurde gelöscht.')),
      );
    }

    final formattedDate = DateFormat('dd.MM.yyyy HH:mm').format(post.createdAt);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beitrag'),
        actions: [
          FavoriteButton(post: post),
          IconButton(
            tooltip: 'Löschen',
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () async {
              final navigator = Navigator.of(context);
              await context.read<BlogProvider>().deletePost(post.id);
              navigator.pop();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(context.spacing.lg),
          children: [
            TwBadge(label: formattedDate, icon: Icons.schedule_rounded),
            SizedBox(height: context.spacing.lg),
            Text(
              post.title,
              style: context.text.display.copyWith(
                color: context.colors.text,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: context.spacing.xl),
            Text(
              post.content,
              style: context.text.bodyLg.copyWith(color: context.colors.text),
            ),
          ],
        ),
      ),
    );
  }
}
