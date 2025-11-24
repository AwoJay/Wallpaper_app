# How to Fix the 401 Error - API Key Setup

## The Problem
If you're seeing a **401 Unauthorized** error, it means your Pexels API key is not configured or is invalid.

## Quick Fix Steps

### 1. Get Your Free Pexels API Key

1. Visit [https://www.pexels.com/api/](https://www.pexels.com/api/)
2. Click "Get Started" or "Sign Up"
3. Create a free account (no credit card required)
4. Once logged in, go to your dashboard
5. Copy your API key (it will look something like: `abc123def456ghi789jkl012mno345pqr678stu901vwx234yz`)

### 2. Add Your API Key to the App

1. Open the file: `lib/services/pexels_service.dart`
2. Find this line (around line 9):
   ```dart
   static const String _apiKey = 'YOUR_PEXELS_API_KEY';
   ```
3. Replace `'YOUR_PEXELS_API_KEY'` with your actual API key:
   ```dart
   static const String _apiKey = 'your-actual-api-key-here';
   ```
4. Save the file
5. Restart your app (hot reload won't work for this change)

### 3. Verify It Works

After setting your API key and restarting:
- The home screen should load curated images
- The categories screen should show category previews
- The search screen should return results when you search

## Example

**Before:**
```dart
static const String _apiKey = 'YOUR_PEXELS_API_KEY';
```

**After:**
```dart
static const String _apiKey = 'abc123def456ghi789jkl012mno345pqr678stu901vwx234yz';
```

## Important Notes

- Keep your API key private - don't commit it to public repositories
- The free tier allows 200 requests per hour
- If you hit the rate limit, wait an hour or upgrade your plan
- The API key should be a long string (usually 50+ characters)

## Still Having Issues?

- Make sure there are no extra spaces or quotes around your API key
- Verify your API key is active in your Pexels dashboard
- Check that you saved the file and restarted the app
- Look at the error message in the app - it will tell you exactly what's wrong


