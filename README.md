# Tazaj Flutter App

A beautiful ecommerce Flutter app with onboarding, product listing, and checkout functionality.

## Features

1. **Onboarding Screen**: Slider with 3 slides (Red, Green, Orange) with a "Get Started" button
2. **Product Listing**: Grid layout with product cards showing images and descriptions
3. **Product Details**: Detailed product view with larger image and checkout options
4. **Checkout Screen**: Cart management with quantity controls and order summary

## Setup Instructions

### 1. Install Flutter Dependencies
```bash
flutter pub get
```

### 2. Generate Launcher Icon
To generate the launcher icon, you need to:

1. Create a PNG icon file at `assets/icon/icon.png` (1024x1024 recommended)
2. Run the following command:
```bash
flutter pub run flutter_launcher_icons:main
```

### 3. Run the App
```bash
flutter run
```

## App Structure

- `lib/main.dart` - App entry point
- `lib/screens/` - All screen widgets
- `lib/models/` - Data models
- `lib/data/` - Sample data
- `assets/` - Images and icons

## Screens

1. **OnboardingScreen** - Welcome slides with navigation
2. **ProductListingScreen** - Product grid with 2 columns
3. **ProductDetailScreen** - Detailed product view
4. **CheckoutScreen** - Cart and checkout functionality

## Dependencies

- `flutter_launcher_icons` - For generating app icons
- `cupertino_icons` - iOS-style icons
- `flutter_lints` - Code linting

## Notes

- The app uses sample product data with images from Unsplash
- All screens have modern Material Design 3 styling
- Responsive design that works on different screen sizes
- Smooth navigation between screens 