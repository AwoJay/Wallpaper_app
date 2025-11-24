import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../providers/pexels_provider.dart';
import '../widgets/local_wallpaper_image.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentSlideIndex = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final images = ref.watch(homeImagesProvider);

    if (images.isEmpty) {
      return const Scaffold(
        body: SafeArea(child: Center(child: Text('No images available'))),
      );
    }

    // Get images for slideshow (first 5 or available)
    final slideshowImages = images.take(5).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top section with avatar and AWO JAY text
            SizedBox(
              height: 120,
              child: Stack(
                children: [
                  // Avatar image at top left
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey[300]!, width: 2),
                      ),
                      child: ClipOval(
                        child: images.isNotEmpty
                            ? LocalWallpaperImage(
                                assetPath: images.first.assetPath,
                                fit: BoxFit.cover,
                              )
                            : Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.person,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                  ),
                  // AWO JAY text moved upward and smaller
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        'AWO JAY',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Slideshow section - increased size
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: CarouselSlider.builder(
                      carouselController: _carouselController,
                      itemCount: slideshowImages.length,
                      itemBuilder: (context, index, realIndex) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          child: LocalWallpaperImage(
                            assetPath: slideshowImages[index].assetPath,
                            fit: BoxFit.cover,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        );
                      },
                      options: CarouselOptions(
                        height: double.infinity,
                        viewportFraction: 0.9,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 3),
                        autoPlayAnimationDuration: const Duration(
                          milliseconds: 800,
                        ),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        onPageChanged: (index, reason) {
                          setState(() {
                            _currentSlideIndex = index;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Three dots indicator - clickable
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      slideshowImages.length,
                      (index) => GestureDetector(
                        onTap: () {
                          _carouselController.animateToPage(index);
                          setState(() {
                            _currentSlideIndex = index;
                          });
                        },
                        child: Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentSlideIndex == index
                                ? Colors.black87
                                : Colors.grey[300],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
