import '../models/local_image.dart';

/// Service for managing local image assets
class LocalImagesService {
  /// List of all available local images
  static const List<LocalImage> allImages = [
    LocalImage(assetPath: 'images/build.jpg', name: 'Build'),
    LocalImage(assetPath: 'images/grass.jpg', name: 'Grass'),
    LocalImage(assetPath: 'images/green.jpg', name: 'Green'),
    LocalImage(assetPath: 'images/neo.jpg', name: 'Neo'),
    LocalImage(assetPath: 'images/sea.jpg', name: 'Sea'),
    LocalImage(assetPath: 'images/shot.jpg', name: 'Shot'),
    LocalImage(assetPath: 'images/sky.jpg', name: 'Sky'),
    LocalImage(assetPath: 'images/space.jpg', name: 'Space'),
    LocalImage(assetPath: 'images/sunset.jpg', name: 'Sunset'),
    LocalImage(assetPath: 'images/tree.jpg', name: 'Tree'),
    LocalImage(assetPath: 'images/trees.jpg', name: 'Trees'),
  ];

  /// Get all images for home page
  List<LocalImage> getHomeImages() {
    return List.from(allImages);
  }

  /// Get image for a specific category
  LocalImage? getCategoryImage(String category) {
    // Map categories to specific images
    final categoryMap = {
      'Nature': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('tree') ||
                 img.name.toLowerCase().contains('grass') ||
                 img.name.toLowerCase().contains('green'),
        orElse: () => allImages[0],
      ),
      'Animals': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('grass'),
        orElse: () => allImages[1],
      ),
      'Architecture': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('build'),
        orElse: () => allImages[0],
      ),
      'Abstract': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('neo'),
        orElse: () => allImages[3],
      ),
      'Technology': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('neo') ||
                 img.name.toLowerCase().contains('build'),
        orElse: () => allImages[0],
      ),
      'Space': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('space'),
        orElse: () => allImages[7],
      ),
      'Ocean': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('sea'),
        orElse: () => allImages[4],
      ),
      'Mountains': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('tree') ||
                 img.name.toLowerCase().contains('sky'),
        orElse: () => allImages[6],
      ),
      'City': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('build'),
        orElse: () => allImages[0],
      ),
      'Flowers': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('grass') ||
                 img.name.toLowerCase().contains('green'),
        orElse: () => allImages[1],
      ),
      'Sunset': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('sunset'),
        orElse: () => allImages[8],
      ),
      'Forest': allImages.firstWhere(
        (img) => img.name.toLowerCase().contains('tree'),
        orElse: () => allImages[9],
      ),
    };

    return categoryMap[category];
  }

  /// Get random images for the circle
  List<LocalImage> getRandomImages(int count) {
    final shuffled = List<LocalImage>.from(allImages)..shuffle();
    return shuffled.take(count).toList();
  }

  /// Get all images for a category (returns all images for now, can be filtered)
  List<LocalImage> getCategoryImages(String category) {
    // For now, return all images. You can filter by category logic here
    // For example, filter images that match the category theme
    switch (category.toLowerCase()) {
      case 'nature':
      case 'forest':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('tree') ||
          img.name.toLowerCase().contains('grass') ||
          img.name.toLowerCase().contains('green')
        ).toList();
      case 'space':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('space') ||
          img.name.toLowerCase().contains('sky')
        ).toList();
      case 'ocean':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('sea')
        ).toList();
      case 'sunset':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('sunset')
        ).toList();
      case 'architecture':
      case 'city':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('build')
        ).toList();
      case 'abstract':
      case 'technology':
        return allImages.where((img) => 
          img.name.toLowerCase().contains('neo')
        ).toList();
      default:
        return List.from(allImages);
    }
  }
}


