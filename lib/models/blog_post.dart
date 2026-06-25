import 'package:hive/hive.dart';

class BlogPost extends HiveObject {
  BlogPost({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    this.isFavorite = false,
  });

  final String id;
  String title;
  String content;
  final DateTime createdAt;
  bool isFavorite;
}

class BlogPostAdapter extends TypeAdapter<BlogPost> {
  @override
  final int typeId = 1;

  @override
  BlogPost read(BinaryReader reader) {
    final fieldsCount = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < fieldsCount; i++) {
      fields[reader.readByte()] = reader.read();
    }

    return BlogPost(
      id: fields[0] as String,
      title: fields[1] as String,
      content: fields[2] as String,
      createdAt: fields[3] as DateTime,
      isFavorite: fields[4] as bool? ?? false,
    );
  }

  @override
  void write(BinaryWriter writer, BlogPost obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.isFavorite);
  }
}
