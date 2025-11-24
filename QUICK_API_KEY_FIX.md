# Quick Fix: API Key Not Configured Error

## The Problem
You're seeing: **"API key not configured"** when searching.

## The Solution (3 Simple Steps)

### Step 1: Open the File
Open this file in your editor:
```
images_app/lib/services/pexels_service.dart
```

### Step 2: Find Line 9
Look for this line:
```dart
static const String _apiKey = 'YOUR_PEXELS_API_KEY';
```

### Step 3: Replace It
Replace `'YOUR_PEXELS_API_KEY'` with your actual Pexels API key.

**Example:**
```dart
// BEFORE (what you have now):
static const String _apiKey = 'YOUR_PEXELS_API_KEY';

// AFTER (what it should be):
static const String _apiKey = 'your-actual-pexels-api-key-here';
```

## How to Get Your API Key

1. Go to: https://www.pexels.com/api/
2. Click "Get Started" or "Sign Up"
3. Create a free account
4. After logging in, find your API key in the dashboard
5. Copy the entire key (it's a long string, usually 50+ characters)

## Important Checklist

- [ ] You've opened `lib/services/pexels_service.dart`
- [ ] You've found line 9 with `'YOUR_PEXELS_API_KEY'`
- [ ] You've replaced it with your actual API key
- [ ] The key is inside single quotes: `'your-key'`
- [ ] You've saved the file
- [ ] You've restarted the app (not just hot reload)

## Still Not Working?

1. **Check the file was saved** - Look at line 9, does it still say `'YOUR_PEXELS_API_KEY'`?
2. **Check for typos** - Make sure you copied the entire API key
3. **Restart the app** - Stop it completely and run `flutter run` again
4. **Check the key length** - It should be 50+ characters long

## Visual Guide

```
File: lib/services/pexels_service.dart
Line: 9

CHANGE THIS:
┌─────────────────────────────────────────┐
│ static const String _apiKey =          │
│     'YOUR_PEXELS_API_KEY';             │ ← Replace this
└─────────────────────────────────────────┘

TO THIS:
┌─────────────────────────────────────────┐
│ static const String _apiKey =          │
│     'abc123def456...your-real-key...'; │ ← Your actual key
└─────────────────────────────────────────┘
```


