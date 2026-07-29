# Widget Marketplace - Ataların Sözü

A Flutter-based widget marketplace platform featuring Turkish proverbs and sayings with beautiful aesthetic themes.

## 📋 Project Overview

**Widget Marketplace** is a mobile application that allows users to personalize their phone home screens with Turkish cultural content. The first module, "Ataların Sözü" (Ancestors' Words), features 400 TDK-approved proverbs and idioms with modern aesthetic designs.

### 🎯 Key Features

- **400 Turkish Proverbs & Idioms**: TDK-approved content with meanings and examples
- **5 Aesthetic Themes**: Minimalist, Neon Cyberpunk, Retro Vintage, Handwritten, Y2K
- **Daily Proverb Widget**: Automatically updates every day at 09:00
- **Multiple Widget Sizes**: Small (2x2), Medium (4x2), Large (4x4)
- **Search & Filter**: Find proverbs by type, theme, or keyword
- **Favorites System**: Save your favorite proverbs
- **Freemium Model**: 2 free themes, 3 premium themes
- **Cross-Platform**: iOS and Android support

## 🚀 Tech Stack

### Frontend
- **Flutter 3.x**: Cross-platform development
- **Provider**: State management
- **WidgetKit**: iOS widgets
- **App Widgets**: Android widgets

### Backend
- **Firebase Firestore**: NoSQL database
- **Firebase Authentication**: User authentication (Google, Apple, Email)
- **Firebase Remote Config**: Dynamic content updates
- **Firebase Analytics**: User behavior tracking
- **Firebase Cloud Functions**: Daily proverb selection

### Development Tools
- **GitHub**: Version control
- **Figma**: UI/UX design
- **TestFlight**: iOS beta testing
- **Firebase App Distribution**: Android beta testing

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── proverb.dart         # Proverb model
│   ├── theme.dart           # Theme model
│   └── user.dart            # User model
├── services/                 # Business logic
│   ├── auth_service.dart    # Authentication
│   ├── proverb_service.dart # Proverb management
│   └── theme_service.dart   # Theme management
├── screens/                  # UI screens
│   ├── home_screen.dart     # Main navigation
│   ├── proverb_detail_screen.dart
│   ├── themes_screen.dart
│   └── favorites_screen.dart
├── widgets/                  # Reusable widgets
└── utils/                    # Utilities
    └── constants.dart        # App constants
```

## 🔧 Setup Instructions

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Android Studio / Xcode
- Firebase account
- Google Play Developer account (for Android)
- Apple Developer account (for iOS)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/widget-marketplace.git
   cd widget-marketplace
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project at https://console.firebase.google.com
   - Add Android and iOS apps to your Firebase project
   - Download `google-services.json` for Android and `GoogleService-Info.plist` for iOS
   - Place them in the respective folders:
     - Android: `android/app/google-services.json`
     - iOS: `ios/Runner/GoogleService-Info.plist`

4. **Enable Firebase Services**
   - Authentication: Enable Google Sign-in and Apple Sign-in
   - Firestore Database: Create database with indexes
   - Remote Config: Enable for dynamic updates
   - Analytics: Enable for tracking
   - Cloud Functions: Deploy daily proverb function

5. **Import Proverbs Data**
   - Use the provided CSV file to import 400 proverbs to Firestore
   - Collection: `proverbs`
   - Fields: id, type, title, meaning, example_sentence, theme_tags, created_at

6. **Run the app**
   ```bash
   flutter run
   ```

## 📊 Data Schema

### Proverbs Collection
```json
{
  "id": 1,
  "type": "Atasözü",
  "title": "Ağaç yaşken eğilir.",
  "meaning": "İnsanlar küçük yaşta kolayca eğitilirler.",
  "example_sentence": "Çocuğuna yabancı dili şimdi öğretmelisin, sonuçta ağaç yaşken eğilir.",
  "theme_tags": ["eğitim", "aile", "gençlik"],
  "created_at": "2026-07-28T10:00:00Z"
}
```

### Themes Collection
```json
{
  "id": "minimalist_white",
  "name": "Minimalist Beyaz",
  "preview_image_url": "https://...",
  "is_premium": false,
  "colors": {
    "background": "#FFFFFF",
    "text": "#000000",
    "accent": "#3B82F6"
  },
  "font_family": "SF Pro Display",
  "layout_style": "centered"
}
```

### Users Collection
```json
{
  "uid": "firebase_auth_uid",
  "email": "user@example.com",
  "favorites": [1, 5, 12],
  "purchased_themes": ["neon_cyberpunk"],
  "is_premium": false,
  "created_at": "2026-07-28T10:00:00Z"
}
```

## 🎨 Theme Design

The app includes 5 aesthetic themes:

1. **Minimalist White** (Free): Clean, simple design
2. **Neon Cyberpunk** (Premium): Futuristic neon colors
3. **Retro Vintage** (Premium): Warm, nostalgic feel
4. **Handwritten Elegant** (Premium): Personal, artistic style
5. **Y2K Aesthetic** (Premium): Trendy 2000s vibe

## 💰 Revenue Model

- **Freemium**: 2 free themes, 3 premium themes
- **One-time Purchase**: "Unlock All Themes" for 49.99 TL
- **Ad Removal**: Optional for 29.99 TL

## 📱 Widget Integration

### iOS (WidgetKit)
- Timeline Provider for daily updates
- Intent Configuration for theme selection
- Supports Small, Medium, Large sizes
- Memory limit: 30MB per widget

### Android (App Widgets)
- AppWidgetProvider for updates
- WorkManager for scheduling
- Configuration Activity for theme selection
- Supports 2x2, 4x2, 4x4 sizes

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run integration tests
flutter drive --target=test_driver/app.dart
```

## 📈 Success Metrics

### 30-Day Goals
- 10,000 downloads
- 2,000 active widget users
- 500 premium subscriptions
- 4.5+ App Store rating

### 6-Month Goals
- 100,000 downloads
- 30,000 monthly active users
- 150,000 TL MRR
- 100+ designers on platform

## 👥 Team

- **Semra**: Project Manager & Backend
- **Joaquin**: Frontend Developer
- **Erden**: UI/UX Designer

## 📄 License

This project is proprietary software. All rights reserved.

## 🤝 Contributing

This is a commercial project. For collaboration inquiries, please contact the team.

## 📞 Support

For support, email support@atalarinsozu.com or visit https://atalarinsozu.com

---

**Version**: 1.0.0 (MVP)  
**Last Updated**: July 28, 2026