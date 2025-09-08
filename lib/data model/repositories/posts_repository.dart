import 'package:flutter_tasks/constants/app_constants.dart';

import '../Services/api_services.dart';
import '../post_model.dart';

class PostsRepository {
  final ApiService apiService;

  PostsRepository({required this.apiService});

  Future<List<Post>> getPosts(int page, {bool useFallback = false}) async {
    try {
      final start = (page - 1) * AppConstants.postsPerPage;
      final posts = await apiService.fetchPosts(
        start: start,
        limit: AppConstants.postsPerPage,
      );
      return posts;
    } catch (e) {
      if (useFallback) {
        final start = (page - 1) * AppConstants.postsPerPage;
        return apiService.getMockPosts(
            start: start, limit: AppConstants.postsPerPage);
      }
      throw Exception('${AppConstants.loadPostsError}: ${e.toString()}');
    }
  }

  void dispose() {
    apiService.dispose();
  }
}
