# OpenAI API Key Setup Guide

## Problem
You're seeing this error in the AI Assistant:
```
FormatException: Failed to decode JSON: FormatException: Unexpected character (at character 1)
<html>
^
```

This happens because the app is using an invalid or placeholder OpenAI API key.

## Solution

### Step 1: Get a Valid OpenAI API Key
1. Go to [OpenAI Platform](https://platform.openai.com/api-keys)
2. Sign in to your OpenAI account (create one if needed)
3. Click "Create new secret key"
4. Copy the generated API key (starts with `sk-`)

### Step 2: Set the API Key in the App
You have two options:

#### Option A: Through App Settings (Recommended)
1. Open the BioSage app
2. Go to Settings
3. Find the "OpenAI API Key" field
4. Paste your new API key
5. Save the settings

#### Option B: Update the Config File (For Development)
1. Open `biosage/lib/config/app_config.dart`
2. Replace the `defaultOpenAIApiKey` value with your real API key:
   ```dart
   static const String defaultOpenAIApiKey = 'sk-your-actual-api-key-here';
   ```

### Step 3: Test the Fix
1. Restart the app
2. Go to the AI Assistant
3. Try asking a question
4. You should now get proper AI responses instead of JSON errors

## Important Notes
- Keep your API key secure and never share it publicly
- OpenAI API usage incurs costs based on usage
- The app uses the `gpt-4o-mini` model by default (cost-effective)
- You can change the model in Settings if needed

## Troubleshooting
If you still see errors:
1. Verify your API key is valid and active
2. Check your OpenAI account has sufficient credits
3. Ensure you have access to the GPT models
4. Check the app logs for more specific error messages

## Error Messages Explained
- **"Invalid API key format"**: The key doesn't start with `sk-` or is too short
- **"Please set a valid OpenAI API key"**: You're using the placeholder key
- **"Invalid or expired OpenAI API key"**: The key is invalid or your account has issues
- **"API quota exceeded"**: You've reached your usage limits
- **"Too many requests"**: You're making requests too quickly

The app now provides clear, actionable error messages to help you resolve API issues quickly.
