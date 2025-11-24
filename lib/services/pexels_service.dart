import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pexels_image.dart';

/// Service class for interacting with Pexels API
class PexelsService {
  // Replace with your Pexels API key
  // Get your API key from https://www.pexels.com/api/
  static const String _apiKey = 'YOUR_PEXELS_API_KEY';
  static const String _baseUrl = 'https://api.pexels.com/v1';

  /// Check if API key is configured
  bool get isApiKeyConfigured {
    return _apiKey.isNotEmpty &&
        _apiKey != 'YOUR_PEXELS_API_KEY' &&
        _apiKey.length > 10;
  }

  /// Search for images by query
  Future<PexelsResponse> searchImages({
    required String query,
    int page = 1,
    int perPage = 20,
  }) async {
    if (!isApiKeyConfigured) {
      throw Exception(
        'Pexels API key not configured. Please set your API key in lib/services/pexels_service.dart',
      );
    }

    final uri = Uri.parse('$_baseUrl/search').replace(
      queryParameters: {
        'query': query,
        'page': page.toString(),
        'per_page': perPage.toString(),
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'Authorization':
            _apiKey, // Pexels API uses API key directly (not Bearer token)
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return PexelsResponse.fromJson(jsonData);
    } else if (response.statusCode == 401) {
      throw Exception(
        'Unauthorized: Invalid API key. Please check your Pexels API key in lib/services/pexels_service.dart',
      );
    } else {
      throw Exception(
        'Failed to load images: ${response.statusCode}. ${response.body}',
      );
    }
  }

  /// Get curated/featured images
  Future<PexelsResponse> getCuratedImages({
    int page = 1,
    int perPage = 20,
  }) async {
    if (!isApiKeyConfigured) {
      throw Exception(
        'Pexels API key not configured. Please set your API key in lib/services/pexels_service.dart',
      );
    }

    final uri = Uri.parse('$_baseUrl/curated').replace(
      queryParameters: {
        'page': page.toString(),
        'per_page': perPage.toString(),
      },
    );

    final response = await http.get(
      uri,
      headers: {
        'Authorization':
            _apiKey, // Pexels API uses API key directly (not Bearer token)
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body) as Map<String, dynamic>;
      return PexelsResponse.fromJson(jsonData);
    } else if (response.statusCode == 401) {
      throw Exception(
        'Unauthorized: Invalid API key. Please check your Pexels API key in lib/services/pexels_service.dart',
      );
    } else {
      throw Exception(
        'Failed to load curated images: ${response.statusCode}. ${response.body}',
      );
    }
  }

  /// Get images by category
  Future<PexelsResponse> getImagesByCategory({
    required String category,
    int page = 1,
    int perPage = 20,
  }) async {
    return searchImages(query: category, page: page, perPage: perPage);
  }
}
