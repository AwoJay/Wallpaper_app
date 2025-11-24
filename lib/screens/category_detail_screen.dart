import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import '../providers/pexels_provider.dart';
import '../models/local_image.dart';
import '../widgets/local_wallpaper_image.dart';
import '../services/gallery_service.dart';

class CategoryDetailScreen extends ConsumerStatefulWidget {
  final String categoryName;

  const CategoryDetailScreen({super.key, required this.categoryName});

  @override
  ConsumerState<CategoryDetailScreen> createState() =>
      _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends ConsumerState<CategoryDetailScreen> {
  bool _isSettingWallpaper = false;

  void _showWallpaperDialog(LocalImage image) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Preview image from asset
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image.assetPath,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.image,
                      size: 64,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Title
              const Text(
                'Set as Wallpaper?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                image.name,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Set as Wallpaper button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _setAsWallpaper(image);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Set as Wallpaper'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _setAsWallpaper(LocalImage image) async {
    setState(() {
      _isSettingWallpaper = true;
    });

    try {
      // Request storage permission
      // permission_handler automatically handles Android version differences
      PermissionStatus? status;

      try {
        status = await Permission.storage.request();
      } catch (e) {
        // If permission_handler fails, try to save anyway
        // Some Android versions don't require explicit permission
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Attempting to save wallpaper...'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }

      // Only check permission if we got a status
      if (status != null && !status.isGranted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text(
                'Storage permission is required to save wallpaper. Please grant permission in settings.',
              ),
              action: SnackBarAction(
                label: 'Open Settings',
                onPressed: () async {
                  try {
                    await openAppSettings();
                  } catch (e) {
                    // Ignore if openAppSettings fails
                  }
                },
              ),
            ),
          );
        }
        // Continue anyway - some devices allow saving without explicit permission
      }

      // Load image from assets
      final byteData = await rootBundle.load(image.assetPath);
      final bytes = byteData.buffer.asUint8List();

      // Generate unique filename
      final fileName =
          '${widget.categoryName}_${image.name}_${DateTime.now().millisecondsSinceEpoch}.jpg';

      // Try to save directly to gallery first
      bool saved = false;
      try {
        saved = await GalleryService.saveImageToGallery(bytes, fileName);
      } catch (e) {
        // Gallery service failed, try share method as fallback
      }

      if (saved) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Wallpaper saved to gallery successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        // Fallback: Use share method to let user save manually
        try {
          final directory = await getApplicationDocumentsDirectory();
          final file = File('${directory.path}/$fileName');
          await file.writeAsBytes(bytes);

          final xFile = XFile(file.path);
          await Share.shareXFiles(
            [xFile],
            text: 'Wallpaper: ${widget.categoryName} - ${image.name}',
            subject: 'Wallpaper Image',
          );

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Use the share menu to save to gallery or set as wallpaper.',
                ),
                backgroundColor: Colors.blue,
                duration: Duration(seconds: 3),
              ),
            );
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error saving image: $e'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSettingWallpaper = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localImagesService = ref.watch(localImagesServiceProvider);
    final categoryImages = localImagesService.getCategoryImages(
      widget.categoryName,
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName), elevation: 0),
      body: categoryImages.isEmpty
          ? const Center(child: Text('No images available for this category'))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemCount: categoryImages.length,
              itemBuilder: (context, index) {
                final image = categoryImages[index];
                return GestureDetector(
                  onTap: () => _showWallpaperDialog(image),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      LocalWallpaperImage(
                        assetPath: image.assetPath,
                        fit: BoxFit.cover,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      // Overlay with set wallpaper button
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.6),
                            ],
                          ),
                        ),
                        child: Center(
                          child: _isSettingWallpaper
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.wallpaper,
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Set as Wallpaper',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
