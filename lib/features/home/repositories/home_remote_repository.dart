import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/constants/server_constants.dart';
import '../../../core/failure/failure.dart';
import '../models/post_model.dart';

part 'home_remote_repository.g.dart';

@riverpod
HomeRemoteRepository homeRemoteRepository(Ref ref) {
  return HomeRemoteRepository();
}

class HomeRemoteRepository {
  final Dio dio = Dio();

  Future<Either<AppFailure, List<PostModel>>> fetchPosts() async {
    try {
      final response = await dio.get(
        '${ServerConstants.serverUrl}posts',
        queryParameters: {'_limit': 10},
      );

      if (response.statusCode != 200) {
        return Left(
          AppFailure('Request failed with status: ${response.statusCode}'),
        );
      }

      final List<PostModel> posts = (response.data as List)
          .map((e) => PostModel.fromJson(e))
          .toList();

      return Right(posts);
    } catch (e) {
      return Left(handleError(e));
    }
  }

  Future<Either<AppFailure, PostModel>> createPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    try {
      final response = await dio.post(
        '${ServerConstants.serverUrl}posts',
        data: {'title': title, 'body': body, 'userId': userId},
        options: Options(
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
        ),
      );

      if (response.statusCode != 201) {
        return Left(
          AppFailure('Request failed with status: ${response.statusCode}'),
        );
      }

      final post = PostModel.fromJson(response.data);

      return Right(post);
    } catch (e) {
      return Left(handleError(e));
    }
  }
}
