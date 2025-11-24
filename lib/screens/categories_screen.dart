import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/pexels_provider.dart';
import '../widgets/local_wallpaper_image.dart';
import 'category_detail_screen.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  // Predefined categories for wallpapers
  static const List<Map<String, String>> categories = [
    {'name': 'Nature', 'query': 'nature'},
    {'name': 'Animals', 'query': 'animals'},
    {'name': 'Architecture', 'query': 'architecture'},
    {'name': 'Abstract', 'query': 'abstract'},
    {'name': 'Technology', 'query': 'technology'},
    {'name': 'Space', 'query': 'space'},
    {'name': 'Ocean', 'query': 'ocean'},
    {'name': 'Mountains', 'query': 'mountains'},
    {'name': 'City', 'query': 'city'},
    {'name': 'Flowers', 'query': 'flowers'},
    {'name': 'Sunset', 'query': 'sunset'},
    {'name': 'Forest', 'query': 'forest'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: categories.length,
                 itemBuilder: (context, index) {
                   final category = categories[index];
                   return GestureDetector(
                     onTap: () {
                       Navigator.push(
                         context,
                         MaterialPageRoute(
                           builder: (context) => CategoryDetailScreen(
                             categoryName: category['name']!,
                           ),
                         ),
                       );
                     },
                     child: _CategoryCard(
                       categoryName: category['name']!,
                       categoryQuery: category['query']!,
                     ),
                   );
                 },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends ConsumerWidget {
  final String categoryName;
  final String categoryQuery;

  const _CategoryCard({
    required this.categoryName,
    required this.categoryQuery,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryImage = ref.watch(categoryImageProvider(categoryName));

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (categoryImage != null)
              LocalWallpaperImage(
                assetPath: categoryImage.assetPath,
                fit: BoxFit.cover,
              )
            else
              Container(
                color: Colors.grey[300],
                child: Center(
                  child: Text(
                    categoryName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            // Gradient overlay for better text visibility
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
                ),
              ),
            ),
            // Category name
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Text(
                categoryName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
