# Fix for image_gallery_saver Namespace Issue

The `image_gallery_saver` package has a namespace issue. Here's how to fix it:

## Manual Fix (Required)

After running `flutter pub get`, you need to manually add the namespace to the package's build.gradle file.

### Steps:

1. **Locate the package file:**
   - Windows: `C:\Users\USERR\AppData\Local\Pub\Cache\hosted\pub.dev\image_gallery_saver-2.0.3\android\build.gradle`
   - Mac/Linux: `~/.pub-cache/hosted/pub.dev/image_gallery_saver-2.0.3/android/build.gradle`

2. **Open the file** `android/build.gradle` in the package directory

3. **Add namespace** at the top of the `android` block:
   ```gradle
   android {
       namespace = "vn.cungphuot.gallery"
       // ... rest of the file
   }
   ```

4. **Save the file**

5. **Clean and rebuild:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

## Alternative: Use Dependency Override

If you prefer not to modify the package directly, you can use a dependency override in `pubspec.yaml`:

```yaml
dependency_overrides:
  image_gallery_saver: ^2.0.3
```

Then create a local fork or patch of the package.

## Quick Fix Script (Windows)

Create a file `fix_package.bat` in the project root:

```batch
@echo off
set PACKAGE_PATH=%LOCALAPPDATA%\Pub\Cache\hosted\pub.dev\image_gallery_saver-2.0.3\android\build.gradle
echo Adding namespace to image_gallery_saver...
powershell -Command "(Get-Content '%PACKAGE_PATH%') -replace 'android \{', 'android {`n    namespace = \"vn.cungphuot.gallery\"' | Set-Content '%PACKAGE_PATH%'"
echo Done! Now run: flutter clean && flutter pub get
```

Run it after `flutter pub get`.

