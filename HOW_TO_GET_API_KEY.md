# How to Get and Set Your Pexels API Key

## Step-by-Step Guide

### Step 1: Get Your Free Pexels API Key

1. **Visit the Pexels API page:**
   - Go to: [https://www.pexels.com/api/](https://www.pexels.com/api/)
   - Click the **"Get Started"** or **"Sign Up"** button

2. **Create an account:**
   - Sign up with your email address (it's free, no credit card required)
   - Verify your email if needed

3. **Get your API key:**
   - Once logged in, go to your **Dashboard** or **API** section
   - You'll see your API key displayed (it looks like a long string of letters and numbers)
   - **Copy the entire API key** - it's usually 50+ characters long

### Step 2: Add Your API Key to the App

1. **Open the service file:**
   - Navigate to: `images_app/lib/services/pexels_service.dart`
   - Open it in your code editor

2. **Find the API key line:**
   - Look for line 9 which says:
     ```dart
     static const String _apiKey = 'YOUR_PEXELS_API_KEY';
     ```

3. **Replace the placeholder:**
   - Replace `'YOUR_PEXELS_API_KEY'` with your actual API key
   - Make sure to keep the quotes around it
   - Example:
     ```dart
     static const String _apiKey = 'abc123def456ghi789jkl012mno345pqr678stu901vwx234yz567';
     ```

4. **Save the file**

### Step 3: Restart the App

- **Important:** You must **restart the app** (not just hot reload)
- Stop the app completely and run it again:
  ```bash
  flutter run
  ```

## Example

**Before:**
```dart
static const String _apiKey = 'YOUR_PEXELS_API_KEY';
```

**After (with your actual key):**
```dart
static const String _apiKey = 'your-actual-pexels-api-key-here';
```

## Important Notes

- ✅ **Keep your API key private** - don't share it publicly
- ✅ **Free tier allows 200 requests per hour** - plenty for testing
- ✅ **The API key is a long string** (usually 50+ characters)
- ✅ **Make sure there are no extra spaces** around the key
- ✅ **The key should be inside single quotes** like: `'your-key-here'`

## Troubleshooting

### "API key not configured" error still showing?
1. Make sure you saved the file after editing
2. Restart the app completely (stop and run again)
3. Check that your API key is inside quotes
4. Verify the key is long enough (should be 50+ characters)

### "Unauthorized" or "401" error?
1. Double-check that you copied the entire API key
2. Make sure there are no extra spaces
3. Verify the key is active in your Pexels dashboard
4. Try generating a new API key if the current one doesn't work

### Can't find the API key in Pexels dashboard?
1. Look for "API" or "Developer" section in your account
2. Check the "Dashboard" or "Settings" page
3. You might need to create a new application/project first

## What Happens After Setup?

Once you've added your API key and restarted the app:
- ✅ **Search page** will work and show results from Pexels
- ✅ You can search for any wallpaper you want
- ✅ Images will load from the Pexels API

The **Home** and **Categories** pages use local images, so they work without an API key!


