import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/blog_post.dart';
import '../services/blog_storage_service.dart';

class BlogProvider extends ChangeNotifier {
  BlogProvider(this._storage) {
    _posts = _storage.getAll();
  }

  final BlogStorageService _storage;
  final _uuid = const Uuid();
  List<BlogPost> _posts = [];

  List<BlogPost> get posts => List.unmodifiable(_posts);

  List<BlogPost> get favorites =>
      _posts.where((post) => post.isFavorite).toList(growable: false);

  BlogPost? postById(String id) {
    try {
      return _posts.firstWhere((post) => post.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addPost({required String title, required String content}) async {
    final post = BlogPost(
      id: _uuid.v4(),
      title: title.trim(),
      content: content.trim(),
      createdAt: DateTime.now(),
    );

    await _storage.add(post);
    _posts = _storage.getAll();
    notifyListeners();
  }

  Future<void> deletePost(String id) async {
    await _storage.delete(id);
    _posts = _storage.getAll();
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final post = postById(id);
    if (post == null) return;

    post.isFavorite = !post.isFavorite;
    await _storage.save(post);
    _posts = _storage.getAll();
    notifyListeners();
  }
}
