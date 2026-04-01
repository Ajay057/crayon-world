# Development Guide - Crayon World

This guide is intended for developers who wish to add new coloring pages or update the app's configuration.

## Adding New Coloring Pages (SVGs)

1.  **Prepare the SVG**:
    - Ensure each path you want the user to color has a unique `id` attribute. (e.g., `<path id="leaf" d="..." />`).
    - Keep the SVG viewbox consistent for better rendering (e.g., `0 0 100 100`).

2.  **Add to Assets**:
    - Place the SVG file in `assets/images/`.

3.  **Update `pubspec.yaml`**:
    - Register the new asset in the `flutter: assets` section. (Already includes `assets/images/` directory).

4.  **Update Gallery Screen**:
    - Add the new asset path to the `gallery_screen.dart` list of paths.

```dart
// Example in gallery_screen.dart
final List<String> availablePages = [
  'assets/images/butterfly.svg',
  'assets/images/dinosaur.svg',
  // Add your new page here
];
```

## Changing the Color Palette

To update the colors available to the user, modify `lib/widgets/color_palette.dart`.

```dart
// Example of adding a new color
final List<Color> colors = [
  Colors.red,
  Colors.blue,
  Colors.green,
  // Add more colors here
];
```

## Configuring AdMob

The app currently uses **test ad IDs** from the `google_mobile_ads` documentation.

1.  **Update Android Manifest**: Replace the test Application ID (`ca-app-pub-3940256099942544~3347511713`) in `android/app/src/main/AndroidManifest.xml` with your production Application ID.
2.  **Update Unit IDs**: Swap out test banner/interstitial IDs for your production ones in the global constants and AdMob initialization logic.

## Verification

Before submitting to the Play Store, ensure:
- [ ] No linting errors: `flutter analyze`.
- [ ] Correct package name: `com.example.crayon_world` (or your custom domain).
- [ ] Updated version number in `pubspec.yaml`.
- [ ] Built the APK/AppBundle: `flutter build appbundle`.

---

Happy Coding! 🚀
