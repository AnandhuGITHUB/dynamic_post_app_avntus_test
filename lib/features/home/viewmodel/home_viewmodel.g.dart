// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeViewModel)
final homeViewModelProvider = HomeViewModelProvider._();

final class HomeViewModelProvider
    extends $AsyncNotifierProvider<HomeViewModel, HomeState> {
  HomeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeViewModelHash();

  @$internal
  @override
  HomeViewModel create() => HomeViewModel();
}

String _$homeViewModelHash() => r'2eadd5a7aab5ae10ad7d776d79a05fcec86faad6';

abstract class _$HomeViewModel extends $AsyncNotifier<HomeState> {
  FutureOr<HomeState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<HomeState>, HomeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<HomeState>, HomeState>,
              AsyncValue<HomeState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CreatePostViewModel)
final createPostViewModelProvider = CreatePostViewModelProvider._();

final class CreatePostViewModelProvider
    extends $NotifierProvider<CreatePostViewModel, AsyncValue<PostModel?>> {
  CreatePostViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createPostViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createPostViewModelHash();

  @$internal
  @override
  CreatePostViewModel create() => CreatePostViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<PostModel?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<PostModel?>>(value),
    );
  }
}

String _$createPostViewModelHash() =>
    r'7d1d21e8099574551bfaba186375ce57be7f788f';

abstract class _$CreatePostViewModel extends $Notifier<AsyncValue<PostModel?>> {
  AsyncValue<PostModel?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PostModel?>, AsyncValue<PostModel?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PostModel?>, AsyncValue<PostModel?>>,
              AsyncValue<PostModel?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(FavoritesViewModel)
final favoritesViewModelProvider = FavoritesViewModelProvider._();

final class FavoritesViewModelProvider
    extends $AsyncNotifierProvider<FavoritesViewModel, List<PostModel>> {
  FavoritesViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesViewModelHash();

  @$internal
  @override
  FavoritesViewModel create() => FavoritesViewModel();
}

String _$favoritesViewModelHash() =>
    r'470ee8c1e74a0a8747ee709200d8a00bf56f94c7';

abstract class _$FavoritesViewModel extends $AsyncNotifier<List<PostModel>> {
  FutureOr<List<PostModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<PostModel>>, List<PostModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<PostModel>>, List<PostModel>>,
              AsyncValue<List<PostModel>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
