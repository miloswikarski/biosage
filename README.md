# BioSage - AI-Powered Health Optimization App

BioSage is a privacy-first, AI-powered health optimization app built with Flutter. It combines comprehensive health data tracking with AI-powered insights and document analysis using RAG (Retrieval-Augmented Generation).

## Quick Setup - OpenAI API Key

**Option A: Set Default Key (Recommended for Development)**

1. Open `lib/config/app_config.dart`
2. Replace `'sk-proj-your-openai-api-key-here'` with your actual OpenAI API key:
   ```dart
   static const String defaultOpenAIApiKey = 'sk-proj-your-actual-api-key-here';
   ```
3. The app will use this key automatically for testing and development

**Option B: Set Key in App Settings**

1. Launch the app
2. Go to Settings → OpenAI Configuration
3. Enter your OpenAI API key
4. Select your preferred model (default: gpt-4o-mini)

## Features

### 🏥 Comprehensive Health Data Integration

- **50+ Health Metrics**: Steps, heart rate, sleep, body composition, blood pressure, VO2 max, nutrition, workouts, and more
- **Apple HealthKit & Google Health Connect**: Native integration with platform health APIs
- **Local Data Storage**: All health data stored locally with SQLCipher encryption

### 🤖 AI Assistant with RAG

- **OpenAI gpt-4o-mini**: Powered by state-of-the-art language model
- **Document Upload & Analysis**: Upload research papers, PDFs, and get AI insights
- **Vector Search**: On-device vector database for document retrieval
- **Personalized Recommendations**: AI combines your health data with research documents

### 🧪 Health Experiments & Tracking

- **Intervention Tracking**: Track supplements, medications, lifestyle changes
- **Correlation Analysis**: See how interventions affect your health metrics
- **Compliance Monitoring**: Track adherence and effectiveness

### 🔒 Privacy-First Design

- **Local Storage**: All data stored on-device
- **No Cloud Sync**: Your health data never leaves your device
- **Encrypted Database**: SQLCipher encryption for sensitive data

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
