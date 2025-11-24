# Permissions Setup Guide

This guide explains how permissions are configured for the wallpaper app.

## Android Permissions

### Permissions Added to AndroidManifest.xml

The following permissions have been added to `android/app/src/main/AndroidManifest.xml`:

1. **WRITE_EXTERNAL_STORAGE** (Android 12 and below)
   - Allows saving images to the device storage
   - Only needed for Android versions 12 and below

2. **READ_EXTERNAL_STORAGE** (Android 12 and below)
   - Allows reading images from device storage
   - Only needed for Android versions 12 and below

3. **READ_MEDIA_IMAGES** (Android 13 and above)
   - Required for Android 13+ to access images
   - Replaces the older storage permissions

4. **INTERNET**
   - Required for making API calls to Pexels

### How Permissions Work

1. **Automatic Request**: When you tap an image to set it as wallpaper, the app automatically requests the necessary permission.

2. **Permission Handler**: The app uses the `permission_handler` package which:
   - Automatically detects your Android version
   - Requests the appropriate permission (photos for Android 13+, storage for older versions)
   - Shows a system dialog asking for permission

3. **User Action**: The user needs to:
   - Tap "Allow" when the permission dialog appears
   - If denied, they can go to Settings and grant permission manually

### Testing Permissions

1. **First Time**: When you first try to save a wallpaper, Android will show a permission dialog.

2. **If Denied**: 
   - The app will show a snackbar with an "Open Settings" button
   - Tap it to go to app settings and grant permission manually

3. **Already Granted**: If permission was previously granted, the save will work immediately.

## iOS Permissions (if needed)

For iOS, the `image_gallery_saver` package handles permissions automatically. iOS will prompt the user when needed.

## Troubleshooting

### Permission Not Working?

1. **Check Android Version**: 
   - Android 13+ uses `READ_MEDIA_IMAGES`
   - Older versions use `WRITE_EXTERNAL_STORAGE`

2. **Manually Grant Permission**:
   - Go to: Settings → Apps → images_app → Permissions
   - Enable "Photos and media" or "Storage" depending on your Android version

3. **Clear App Data** (if needed):
   - Settings → Apps → images_app → Storage → Clear Data
   - This resets permission prompts

### Common Issues

- **"Permission denied"**: User needs to grant permission in system settings
- **"Storage permission required"**: Make sure you tapped "Allow" on the permission dialog
- **Android 13+**: The permission name changed, but the app handles this automatically

## Code Location

- **Manifest**: `android/app/src/main/AndroidManifest.xml`
- **Permission Request**: `lib/screens/category_detail_screen.dart` (line ~33)

## Notes

- Permissions are requested at runtime (not at install time)
- The app only requests permission when you try to save a wallpaper
- You can revoke permissions anytime in Android Settings

