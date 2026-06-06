import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../viewmodel/home_viewmodel.dart';
import 'widgets/post_card_widget.dart';

class PostsList extends ConsumerWidget {
  const PostsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final postsState = ref.watch(homeViewModelProvider);

    return postsState.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
      data: (state) {
        return RefreshIndicator(
          onRefresh: () async {
            await ref.read(homeViewModelProvider.notifier).refreshPosts();
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.posts.length,
            itemBuilder: (context, index) {
              final post = state.posts[index];
              return PostCard(post: post);
            },
          ),
        );
      },
    );
  }
}
