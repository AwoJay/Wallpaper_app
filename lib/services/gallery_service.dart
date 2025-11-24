import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Service for saving images to gallery using platform channels
class GalleryService {
  static const MethodChannel _channel = MethodChannel('gallery_saver');

  /// Save image bytes to gallery
  static Future<bool> saveImageToGallery(
    List<int> imageBytes,
    String fileName,
  ) async {
    try {
      // Save to temporary file first
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(imageBytes);

      // Try to save using platform channel
      final result = await _channel.invokeMethod<bool>(
        'saveImage',
        {
          'path': file.path,
          'name': fileName,
        },
      );

      // Clean up temp file
      try {
        if (await file.exists()) {
          await file.delete();
        }
      } catch (e) {
        // Ignore cleanup errors
      }

      return result ?? false;
    } catch (e) {
      // If platform channel fails, try alternative method
      return await _saveToPublicDirectory(imageBytes, fileName);
    }
  }

  /// Alternative: Save to public Pictures directory
  static Future<bool> _saveToPublicDirectory(
    List<int> imageBytes,
    String fileName,
  ) async {
    try {
      // Get external storage directory (Pictures folder)
      final directory = await getExternalStorageDirectory();
      if (directory == null) return false;

      // Navigate to Pictures directory
      final picturesDir = Directory('${directory.path}/../Pictures/AWO_JAY_Wallpapers');
      if (!await picturesDir.exists()) {
        await picturesDir.create(recursive: true);
      }

      final file = File('${picturesDir.path}/$fileName');
      await file.writeAsBytes(imageBytes);

      // Notify media scanner (Android will scan and add to gallery)
      if (Platform.isAndroid) {
        // Use platform channel to notify media scanner
        try {
          await _channel.invokeMethod('scanFile', {'path': file.path});
        } catch (e) {
          // Media scanner notification failed, but file is saved
        }
      }

      return true;
    } catch (e) {
      return false;
    }
  }
}



