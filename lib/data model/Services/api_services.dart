import 'dart:convert';
import 'package:flutter_tasks/constants/app_constants.dart';
import 'package:http/http.dart' as http;
import '../post_model.dart';

class ApiService {
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<List<Post>> fetchPosts({int start = 0, int limit = 10}) async {
    try {
      final response = await client.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.postsEndpoint}'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'NotesApp/1.0.0',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        // Implement manual pagination
        final paginatedData = data.skip(start).take(limit).toList();

        return paginatedData.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts: HTTP ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on FormatException catch (e) {
      throw Exception('Data format error: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load posts: ${e.toString()}');
    }
  }

  // Generate mock posts for fallback
  List<Post> getMockPosts({int start = 0, int limit = 10}) {
    final List<Post> mockPosts = [];

    for (int i = start + 1; i <= start + limit; i++) {
      mockPosts.add(Post(
        id: i,
        userId: i % 10 + 1,
        title: 'Interesting Post Title $i About Technology',
        body: 'This is a comprehensive article about modern technology trends. '
            'We explore various aspects of digital transformation and how it '
            'affects our daily lives. The content includes insights from industry '
            'experts and practical advice for technology enthusiasts.',
      ));
    }

    return mockPosts;
  }

  void dispose() {
    client.close();
  }
}
