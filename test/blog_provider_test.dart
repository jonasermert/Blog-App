import 'dart:io';

import 'package:blogapp/models/blog_post.dart';
import 'package:blogapp/providers/blog_provider.dart';
import 'package:blogapp/services/blog_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory directory;
  late BlogStorageService storage;
  late BlogProvider provider;

  Future<void> openBlog() async {
    storage = BlogStorageService();
    await storage.init();
    provider = BlogProvider(storage);
  }

  Future<void> reopenBlog() async {
    provider.dispose();
    await Hive.close();
    await openBlog();
  }

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('blogapp_test_');
    Hive.init(directory.path);
    await openBlog();
  });

  tearDown(() async {
    provider.dispose();
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test('Speichert Titel, Inhalt und Favoriten über Neustarts hinweg', () async {
    expect(provider.posts, isEmpty);
    await provider.addPost(title: '  Erfurt ', content: '  Grüße 👋  ');
    final post = provider.posts.single;
    expect(provider.favorites, isEmpty);

    await provider.toggleFavorite(post.id);
    await reopenBlog();

    final saved = provider.favorites.single;
    expect(saved.id, post.id);
    expect(saved.title, 'Erfurt');
    expect(saved.content, 'Grüße 👋');
    expect(
      saved.createdAt.millisecondsSinceEpoch,
      post.createdAt.millisecondsSinceEpoch,
    );

    await provider.toggleFavorite(saved.id);
    await reopenBlog();
    expect(provider.favorites, isEmpty);
    expect(provider.posts.single.isFavorite, isFalse);
  });

  test('Entfernt einen gelöschten Beitrag auch aus den Favoriten', () async {
    await provider.addPost(title: 'Eins', content: 'Bleibt');
    await provider.addPost(title: 'Zwei', content: 'Wird gelöscht');
    final id = provider.posts.singleWhere((post) => post.title == 'Zwei').id;
    await provider.toggleFavorite(id);
    expect(provider.favorites.single.id, id);

    await provider.deletePost(id);
    expect(provider.postById(id), isNull);
    expect(provider.favorites, isEmpty);
    await reopenBlog();
    expect(provider.posts.single.title, 'Eins');
    expect(provider.favorites, isEmpty);
  });

  test(
    'Sortiert nach Erstellungsdatum unabhängig von der Schreibreihenfolge',
    () async {
      for (final day in [2, 1, 3]) {
        await storage.add(
          BlogPost(
            id: 'post-$day',
            title: 'Tag $day',
            content: 'Inhalt',
            createdAt: DateTime(2026, 1, day),
          ),
        );
      }
      await reopenBlog();
      expect(provider.posts.map((post) => post.title), [
        'Tag 3',
        'Tag 2',
        'Tag 1',
      ]);
    },
  );
}
