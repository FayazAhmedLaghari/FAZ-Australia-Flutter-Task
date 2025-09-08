import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:flutter_tasks/constants/utils/extensions.dart';
import 'package:flutter_tasks/features/posts/viewmodel/posts_view_model.dart';
import 'package:flutter_tasks/features/widgets/empty_posts.dart';
import 'package:flutter_tasks/features/widgets/error_retry_widget.dart';
import 'package:flutter_tasks/features/widgets/post_card.dart';
import 'package:flutter_tasks/features/widgets/post_shimmer.dart';

class PostsListScreen extends ConsumerStatefulWidget {
  const PostsListScreen({super.key});
  @override
  ConsumerState<PostsListScreen> createState() => _PostsListScreenState();
}

class _PostsListScreenState extends ConsumerState<PostsListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    // Load initial posts
    Future.delayed(Duration.zero, () {
      ref.read(postsViewModelProvider.notifier).loadPosts();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMorePosts();
    }
  }

  void _loadMorePosts() {
    if (!_isLoadingMore) {
      _isLoadingMore = true;
      ref
          .read(postsViewModelProvider.notifier)
          .loadPosts(loadMore: true)
          .then((_) {
        _isLoadingMore = false;
      });
    }
  }

  void _retry() {
    ref.read(postsViewModelProvider.notifier).retry();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(postsViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.postsTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _retry,
            tooltip: 'Refresh posts',
          ),
        ],
      ),
      body: _buildBody(state),
    );
  }

  Widget _buildBody(PostsState state) {
    // Loading state (initial load)
    if (state.isLoading && state.posts.isEmpty) {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3,
        itemBuilder: (context, index) => const PostShimmer(),
      );
    }

    // Error state (initial load)
    if (state.error != null && state.posts.isEmpty) {
      return ErrorRetryWidget(
        error: state.error!,
        onRetry: _retry,
      );
    }

    // Empty state
    if (state.posts.isEmpty) {
      return EmptyPosts(onRetry: _retry);
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(postsViewModelProvider.notifier).loadPosts();
      },
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(12),
        itemCount: state.posts.length + 1,
        itemBuilder: (context, index) {
          // Show posts
          if (index < state.posts.length) {
            return PostCard(post: state.posts[index]);
          }

          // Show loading more indicator or end of list
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: state.isLoadingMore
                  ? const CircularProgressIndicator()
                  : state.hasReachedMax
                      ? Text(
                          AppConstants.noMorePosts,
                          style: TextStyle(
                            color: context.colorScheme.outline,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                      : TextButton(
                          onPressed: _loadMorePosts,
                          child: const Text(AppConstants.loadMore),
                        ),
            ),
          );
        },
      ),
    );
  }
}
