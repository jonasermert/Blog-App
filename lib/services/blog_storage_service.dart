import 'package:hive_flutter/hive_flutter.dart';

import '../models/blog_post.dart';

class BlogStorageService {
  static const String boxName = 'blog_posts';

  late final Box<BlogPost> _box;

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(BlogPostAdapter());
    }
    _box = await Hive.openBox<BlogPost>(boxName);
  }

  List<BlogPost> getAll() {
    final posts = _box.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return posts;
  }

  Future<void> add(BlogPost post) => _box.put(post.id, post);

  Future<void> delete(String id) => _box.delete(id);

  Future<void> save(BlogPost post) => post.save();
}
