import 'package:flutter/material.dart';

/// Dialog widget for confirming wallpaper action
class WallpaperDialog extends StatelessWidget {
  final String imageUrl;
  final String? imageName;
  final VoidCallback onSetWallpaper;
  final VoidCallback onCancel;

  const WallpaperDialog({
    super.key,
    required this.imageUrl,
    this.imageName,
    required this.onSetWallpaper,
    required this.onCancel,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String imageUrl,
    String? imageName,
    required VoidCallback onSetWallpaper,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => WallpaperDialog(
        imageUrl: imageUrl,
        imageName: imageName,
        onSetWallpaper: onSetWallpaper,
        onCancel: () => Navigator.of(context).pop(false),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Preview image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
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
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (imageName != null) ...[
              const SizedBox(height: 8),
              Text(
                imageName!,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Cancel button
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      onCancel();
                      Navigator.of(context).pop(false);
                    },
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
                      onSetWallpaper();
                      Navigator.of(context).pop(true);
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
    );
  }
}


