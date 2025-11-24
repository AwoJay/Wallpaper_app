import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pexels_image.dart';
import '../models/local_image.dart';
import '../services/pexels_service.dart';
import '../services/local_images_service.dart';

/// Provider for PexelsService
final pexelsServiceProvider = Provider<PexelsService>((ref) {
  return PexelsService();
});

/// Provider for LocalImagesService
final localImagesServiceProvider = Provider<LocalImagesService>((ref) {
  return LocalImagesService();
});

/// Provider for local images (used in home page)
final homeImagesProvider = Provider<List<LocalImage>>((ref) {
  final service = ref.watch(localImagesServiceProvider);
  return service.getHomeImages();
});

/// Provider for search results
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Provider for search results
final searchResultsProvider = FutureProvider.autoDispose<List<PexelsImage>>((
  ref,
) async {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    return [];
  }

  final service = ref.watch(pexelsServiceProvider);
  final response = await service.searchImages(query: query, perPage: 30);
  return response.photos;
});

/// Provider for category images (local images)
final categoryImageProvider = Provider.family<LocalImage?, String>((
  ref,
  category,
) {
  final service = ref.watch(localImagesServiceProvider);
  return service.getCategoryImage(category);
});
