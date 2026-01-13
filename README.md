# Romantic Gallery 💕

A beautiful and romantic mobile gallery application built with Flutter 3.29.2, designed to preserve your cherished memories with love and elegance.

## ✨ Features

### Core Features

- **Beautiful Gallery Display** - Masonry grid layout with floating card design
- **Full CRUD Operations** - Create, read, update, and delete memories
- **Rich Metadata Support** - Title, description, date, time, custom labels
- **Background Music** - Add optional audio for each memory with fade effects
- **Location Integration** - GPS tracking and map-based location selection
- **Favorite Moments** - Mark and filter your most cherished memories

### Interactive Features

- **Radial FAB** - Expandable floating action button with multiple options
- **Hero Animations** - Smooth transitions between gallery and detail views
- **Animated Background** - Romantic floating hearts and sparkle effects
- **Audio Playback** - Built-in music player with play/pause controls
- **Multiple Views** - Home gallery, Timeline, Map view, and Favorites

### Additional Menus

- **Drawer Menu** - Quick access to all features
- **Map View** - See all memories on an interactive map
- **Timeline View** - Browse memories chronologically by month
- **Favorites Screen** - Dedicated view for favorite moments
- **Filter Options** - Filter by all, favorites, with music, with location

## 🎨 Design Philosophy

### Color Palette

- **Cream Base** (#FFF8F0) - Warm, inviting background
- **Peach Primary** (#FFD4B8) - Gentle primary accent
- **Blush Pink** (#FFB5C2) - Romantic highlights
- **Soft Coral** (#FF9F9F) - Playful touches
- **Pastel Beige** (#FFF4E8) - Subtle surfaces
- **Deep Rose** (#E8A0A0) - Text and icons

### Typography

- **Expressive Fonts** - Dancing Script and Pacifico for titles
- **Clean Sans-Serif** - Quicksand for body text and descriptions
- Organic spacing and rounded corners throughout

### Animation System

- AnimationController for complex sequences
- Hero transitions for seamless navigation
- ImplicitlyAnimatedWidgets for subtle effects
- Custom painters for unique backgrounds
- Micro-interactions on all interactive elements

## 📋 Requirements

- Flutter SDK: 3.29.2 or later
- Dart SDK: 3.0.0 or later
- JDK: 17
- Android SDK: API 21+ (Android 5.0 Lollipop)
- Google Maps API Key (for map features)

## 🚀 Installation

### 1. Clone or Download

```bash
# Create a new Flutter project
flutter create romantic_gallery
cd romantic_gallery
```

### 2. Replace Configuration Files

Replace the following files with the provided code:

- `pubspec.yaml`
- `lib/main.dart`
- `android/app/src/main/AndroidManifest.xml`

### 3. Create Directory Structure

```bash
mkdir -p lib/models
mkdir -p lib/providers
mkdir -p lib/screens
mkdir -p lib/services
mkdir -p lib/theme
mkdir -p lib/widgets
mkdir -p assets/images
mkdir -p assets/audio
```

### 4. Add Source Files

Create all the provided Dart files in their respective directories:

**Models:**

- `lib/models/gallery_item.dart`

**Providers:**

- `lib/providers/gallery_provider.dart`

**Services:**

- `lib/services/database_service.dart`

**Theme:**

- `lib/theme/app_theme.dart`

**Screens:**

- `lib/screens/home_screen.dart`
- `lib/screens/detail_screen.dart`
- `lib/screens/add_edit_screen.dart`
- `lib/screens/map_view_screen.dart`
- `lib/screens/timeline_screen.dart`
- `lib/screens/favorites_screen.dart`

**Widgets:**

- `lib/widgets/animated_background.dart`
- `lib/widgets/gallery_card.dart`
- `lib/widgets/radial_fab.dart`
- `lib/widgets/app_drawer.dart`

### 5. Google Maps Setup

#### Get API Key

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing
3. Enable "Maps SDK for Android"
4. Create API credentials (API Key)
5. Copy your API key

#### Add API Key

Edit `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ACTUAL_API_KEY_HERE"/>
```

### 6. Install Dependencies

```bash
flutter pub get
```

### 7. Build Configuration

#### Update build.gradle

Edit `android/app/build.gradle`:

```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_17
        targetCompatibility JavaVersion.VERSION_17
    }
}
```

### 8. Run the App

```bash
# Check connected devices
flutter devices

# Run on connected device
flutter run

# Or build APK
flutter build apk --release
```

## 📱 Usage Guide

### Adding a Memory

1. Tap the floating action button (+)
2. Select "Add Photo" or "Add from Map"
3. Choose an image from your gallery
4. Fill in title and description
5. Optionally add:
   - Custom label
   - Background music
   - Location (current or from map)
6. Tap the checkmark to save

### Viewing Memories

- **Gallery View**: Browse all memories in masonry grid
- **Detail View**: Tap any card for full details
- **Timeline View**: See memories organized by month
- **Map View**: View memories on interactive map
- **Favorites**: Access only favorite moments

### Managing Memories

- **Edit**: Tap edit icon in detail view
- **Delete**: Tap delete icon and confirm
- **Favorite**: Tap heart icon to toggle favorite status
- **Play Music**: Tap play button in detail view if audio exists

### Filtering

Use filter chips at top of home screen:

- All: Show all memories
- Favorites: Show only favorites
- With Music: Show memories with audio
- With Location: Show memories with location data

## 🎯 Key Features Explained

### Radial FAB

The floating action button expands into multiple contextual actions:

- Add Photo: Pick from gallery
- Add From Map: Select location first, then add photo

### Location Features

Two ways to add location:

1. **Get Current Location**: Uses device GPS
2. **Add From Map**: Tap anywhere on the map to select

### Audio Integration

- Supports all common audio formats
- Automatic fade in/out effects
- Visual music player in detail view
- Continues playing during detail view navigation

### Data Persistence

- All data stored locally using SQLite
- Images stored as file paths
- Audio files stored as file paths
- Location data saved as coordinates + name
- No internet required (except map tiles)

## 🔧 Troubleshooting

### Permission Issues

If location or storage permissions fail:

1. Open device Settings
2. Go to Apps → Romantic Gallery
3. Enable Location and Storage permissions

### Google Maps Not Loading

1. Verify API key is correct in AndroidManifest.xml
2. Ensure "Maps SDK for Android" is enabled
3. Check API key restrictions in Google Cloud Console

### Audio Not Playing

1. Ensure file format is supported (mp3, wav, m4a)
2. Check device volume settings
3. Verify storage permissions are granted

### Build Errors

```bash
# Clean build
flutter clean
flutter pub get

# Rebuild
flutter build apk
```

## 📦 Dependencies

- **flutter_staggered_grid_view**: Masonry grid layout
- **sqflite**: Local database storage
- **path_provider**: File system access
- **image_picker**: Image selection
- **file_picker**: Audio file selection
- **audioplayers**: Audio playback
- **geolocator**: GPS location
- **geocoding**: Address lookup
- **google_maps_flutter**: Map integration
- **permission_handler**: Runtime permissions
- **provider**: State management
- **google_fonts**: Custom fonts
- **intl**: Date formatting
- **uuid**: Unique ID generation

## 🎨 Customization

### Change Colors

Edit `lib/theme/app_theme.dart`:

```dart
static const Color creamBase = Color(0xFFFFF8F0);
static const Color peachPrimary = Color(0xFFFFD4B8);
// Modify these values
```

### Change Fonts

Edit `lib/theme/app_theme.dart`:

```dart
displayLarge: GoogleFonts.dancingScript(
  // Change to your preferred font
),
```

### Modify Animations

Adjust duration and curves in respective widget files:

```dart
duration: const Duration(milliseconds: 800),
curve: Curves.easeOutCubic,
```

## 📄 License

This project is provided as-is for educational and personal use.

## 💝 Credits

Created with love to help preserve your most cherished memories.

---

**Made with ♥ using Flutter 3.29.2 and JDK 17**
