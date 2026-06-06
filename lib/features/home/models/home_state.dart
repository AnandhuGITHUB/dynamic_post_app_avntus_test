import 'post_model.dart';

class HomeState {
  final List<PostModel> posts;
  final bool fromCache;

  const HomeState({this.posts = const [], this.fromCache = false});

  HomeState copyWith({List<PostModel>? posts, bool? fromCache}) {
    return HomeState(
      posts: posts ?? this.posts,
      fromCache: fromCache ?? this.fromCache,
    );
  }
}
