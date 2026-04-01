# Crayon World 🎨

A fun and interactive coloring game for kids built with Flutter. Tap to fill regions of SVG images with vibrant colors!

## Key Features

- **Tap-to-Fill**: Interactive coloring using custom SVG path parsing.
- **Vibrant Palette**: Easy-to-use color selection for children.
- **Gallery**: Browse through multiple coloring pages.
- **AdMob Integration**: Support for banner and interstitial ads for monetization.
- **Animations**: Smooth transitions and UI feedback using `flutter_animate`.

## Tech Stack

- **Flutter**: UI Framework.
- **Provider**: State Management.
- **Path Parsing & XML**: Custom engine for interactive coloring based on SVG data.
- **Google Mobile Ads**: Monetization.
- **Google Fonts**: Modern typography (Outfit).

## Project Structure

```text
lib/
├── engine/         # SVG Parsing & Interactive Canvas logic
├── models/         # State Management (ColoringState)
├── screens/        # UI Screens (Gallery, Game)
├── widgets/        # Reusable UI components
```

## Getting Started

1.  Clone the repository.
2.  Install dependencies: `flutter pub get`.
3.  Run the app: `flutter run`.

## Documentation

For more detailed information, please check:
- [Architecture Overview](docs/ARCHITECTURE.md)
- [Development Guide](docs/DEVELOPMENT.md)

---

Developed with ❤️ for the Play Store.
