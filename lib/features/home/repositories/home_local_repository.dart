import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';

import '../../../core/db/sqflite.dart';
import '../models/post_model.dart';

part 'home_local_repository.g.dart';

@Riverpod(keepAlive: true)
HomeLocalRepository homeLocalRepository(Ref ref) {
  return HomeLocalRepository();
}

class HomeLocalRepository {
  Future<Database> get _db async => AppDatabase.database;
  Future<void> insertPost(PostModel post) async {
    final db = await _db;

    await db.insert(
      'posts',
      post.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> savePosts(List<PostModel> posts) async {
    final db = await _db;

    final batch = db.batch();

    await db.delete('posts');

    for (final post in posts) {
      batch.insert(
        'posts',
        post.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit();
  }

  Future<List<PostModel>> getPosts() async {
    final db = await _db;

    final result = await db.query('posts');

    return result.map((e) => PostModel.fromJson(e)).toList();
  }

  Future<void> savePendingPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    final db = await _db;

    await db.insert('pending_posts', {
      'title': title,
      'body': body,
      'userId': userId,
    });
  }

  Future<List<Map<String, dynamic>>> getPendingPosts() async {
    final db = await _db;

    return await db.query('pending_posts');
  }

  Future<void> deletePendingPost(int id) async {
    final db = await _db;

    await db.delete('pending_posts', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> addFavorite(PostModel post) async {
    final db = await _db;

    await db.insert(
      'favorites',
      post.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(int id) async {
    final db = await _db;

    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<PostModel>> getFavorites() async {
    final db = await _db;

    final result = await db.query('favorites');

    return result.map((e) => PostModel.fromJson(e)).toList();
  }

  Future<bool> isFavorite(int id) async {
    final db = await _db;

    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );

    return result.isNotEmpty;
  }
}
