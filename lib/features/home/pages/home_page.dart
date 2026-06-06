import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_palette.dart';
import '../../../core/network/connectivity_provider.dart';
import '../viewmodel/home_viewmodel.dart';
import 'post_list_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnlineAsync = ref.watch(isOnlineProvider);
    final homeState = ref.watch(homeViewModelProvider);
    final colorScheme = Theme.of(context).colorScheme;

    ref.listen(isOnlineProvider, (_, next) {
      next.whenData((isOnline) {
        if (isOnline) {
          ref.read(homeViewModelProvider.notifier).syncPendingPosts();
        }
      });
    });

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text(
          homeState.maybeWhen(
            data: (state) => 'Discover (${state.posts.length} Posts)',
            orElse: () => 'Discover',
          ),
        ),
        actions: [
          isOnlineAsync.when(
            data: (isOnline) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 12,
                    color: isOnline ? AppPalette.success : AppPalette.error,
                  ),
                  const SizedBox(width: 6),
                  Text(isOnline ? 'Online' : 'Offline'),
                ],
              ),
            ),
            loading: () => const SizedBox(),
            error: (_, _) => const SizedBox(),
          ),
        ],
      ),
      body: homeState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (state) => Column(
          children: [
            if (state.fromCache)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: colorScheme.primary,
                child: const Text(
                  'Showing cached data (Offline Mode)',
                  textAlign: TextAlign.center,
                ),
              ),
            const Expanded(child: PostsList()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push("create-post");
        },
        child: Icon(Icons.add, color: colorScheme.onSurface),
      ),
    );
  }
}
