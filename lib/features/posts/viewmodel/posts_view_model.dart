import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data model/Services/api_services.dart';
import '../../../data model/post_model.dart';
import '../../../data model/repositories/posts_repository.dart';

class PostsViewModel extends StateNotifier<PostsState> {
  final PostsRepository _repository;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  PostsViewModel(this._repository) : super(PostsState.initial());
  Future<void> loadPosts({bool loadMore = false}) async {
    if (state.isLoadingMore || _hasReachedMax) return;

    if (loadMore) {
      state = state.copyWith(isLoadingMore: true, error: null);
    } else {
      state = state.copyWith(isLoading: true, error: null);
      _currentPage = 1;
      _hasReachedMax = false;
    }
    try {
      final newPosts =
          await _repository.getPosts(_currentPage, useFallback: true);
      if (newPosts.isEmpty) {
        _hasReachedMax = true;
        state = state.copyWith(
          isLoading: false,
          isLoadingMore: false,
          hasReachedMax: true,
        );
        return;
      }
      final allPosts = loadMore ? [...state.posts, ...newPosts] : newPosts;
      state = state.copyWith(
        posts: allPosts,
        isLoading: false,
        isLoadingMore: false,
        error: null,
      );
      _currentPage++;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        error: e.toString(),
      );
    }
  }

  Future<void> retry() async {
    await loadPosts(loadMore: false);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  @override
  void dispose() {
    _repository.dispose();
    super.dispose();
  }
}

class PostsState {
  final List<Post> posts;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final String? error;
  PostsState({
    required this.posts,
    required this.isLoading,
    required this.isLoadingMore,
    required this.hasReachedMax,
    this.error,
  });
  PostsState.initial()
      : posts = [],
        isLoading = false,
        isLoadingMore = false,
        hasReachedMax = false,
        error = null;
  PostsState copyWith({
    List<Post>? posts,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasReachedMax,
    String? error,
  }) {
    return PostsState(
      posts: posts ?? this.posts,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      error: error,
    );
  }
}

final postsViewModelProvider =
    StateNotifierProvider<PostsViewModel, PostsState>(
  (ref) {
    final apiService = ApiService();
    final repository = PostsRepository(apiService: apiService);
    return PostsViewModel(repository);
  },
);
