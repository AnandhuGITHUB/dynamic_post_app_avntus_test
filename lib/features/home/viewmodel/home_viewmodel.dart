import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/connectivity_provider.dart';
import '../models/home_state.dart';
import '../models/post_model.dart';
import '../repositories/home_local_repository.dart';
import '../repositories/home_remote_repository.dart';

part 'home_viewmodel.g.dart';

@riverpod
class HomeViewModel extends _$HomeViewModel {
  late HomeRemoteRepository _repository;

  @override
  FutureOr<HomeState> build() async {
    _repository = ref.watch(homeRemoteRepositoryProvider);
    final localRepository = ref.watch(homeLocalRepositoryProvider);
    final isOnline = await ref.read(isOnlineProvider.future);
    if (!isOnline) {
      final cachedPosts = await localRepository.getPosts();
      return HomeState(posts: cachedPosts, fromCache: true);
    }

    final result = await _repository.fetchPosts();
    return await result.fold(
      (failure) async {
        final cachedPosts = await localRepository.getPosts();
        return HomeState(posts: cachedPosts, fromCache: true);
      },
      (remotePosts) async {
        final localPosts = await localRepository.getPosts();

        // keep locally created posts also inside the list
        final merged = {
          for (var p in localPosts) p.id: p,
          for (var p in remotePosts) p.id: p,
        }.values.toList();
        await localRepository.savePosts(merged);
        return HomeState(posts: merged, fromCache: false);
      },
    );
  }

  Future<void> refreshPosts() async {
    state = const AsyncLoading();
    final result = await _repository.fetchPosts();
    state = result.fold(
      (failure) => AsyncError(failure.message, StackTrace.current),
      (posts) => AsyncData(HomeState(posts: posts)),
    );
  }

  Future<void> syncPendingPosts() async {
    final localRepository = ref.read(homeLocalRepositoryProvider);
    final pendingPosts = await localRepository.getPendingPosts();
    for (final post in pendingPosts) {
      final result = await _repository.createPost(
        title: post['title'],
        body: post['body'],
        userId: post['userId'],
      );
      await result.fold((_) async {}, (_) async {
        await localRepository.deletePendingPost(post['id']);
      });
    }
  }
}

@riverpod
class CreatePostViewModel extends _$CreatePostViewModel {
  late HomeRemoteRepository _repository;
  late HomeLocalRepository _localRepository;

  @override
  AsyncValue<PostModel?> build() {
    _repository = ref.watch(homeRemoteRepositoryProvider);
    _localRepository = ref.watch(homeLocalRepositoryProvider);
    return const AsyncData(null);
  }

  Future<void> createPost({
    required String title,
    required String body,
    required int userId,
  }) async {
    state = const AsyncLoading();

    final isOnline = await ref.read(isOnlineProvider.future);

    if (!isOnline) {
      await _localRepository.savePendingPost(
        title: title,
        body: body,
        userId: userId,
      );

      state = const AsyncData(null);
      return;
    }

    final result = await _repository.createPost(
      title: title,
      body: body,
      userId: userId,
    );
    state = await result.fold(
      (failure) async => AsyncError(failure.message, StackTrace.current),
      (post) async {
        await _localRepository.insertPost(post);
        // Refresh Home list
        ref.invalidate(homeViewModelProvider);
        return AsyncData(post);
      },
    );
  }
}

@Riverpod(keepAlive: true)
class FavoritesViewModel extends _$FavoritesViewModel {
  late HomeLocalRepository _localRepository;

  @override
  Future<List<PostModel>> build() async {
    _localRepository = ref.watch(homeLocalRepositoryProvider);
    return _localRepository.getFavorites();
  }

  Future<void> addFavorite(PostModel post) async {
    await _localRepository.addFavorite(post);
    if (!ref.mounted) return;
    ref.invalidateSelf();
  }

  Future<void> removeFavorite(int id) async {
    await _localRepository.removeFavorite(id);
    if (!ref.mounted) return;
    ref.invalidateSelf();
  }
}
