# Architecture Overview - Crayon World

This document provides a technical overview of the components and design patterns used in the **Crayon World** Flutter project.

## State Management

The project uses the `Provider` package for handling state:

### ColoringState (models/coloring_state.dart)
This is the central state management class across the app. It holds:
- **`currentPageAsset`**: The path to the SVG image currently being colored.
- **`selectedColor`**: The current color chosen from the palette.
- **`pathColors`**: A map tracking which SVG path ID corresponds to which color.

Example of how a path's color is retrieved:
```dart
Color getPathColor(String pathId, Color defaultColor) {
  return _pathColors[pathId] ?? defaultColor;
}
```

## Coloring Engine

The core logic lies in the `engine/` directory, which turns static SVGs into interactive coloring pages.

### SvgPathParser (engine/svg_parser.dart)
Uses the `xml` and `path_parsing` packages to:
- Parse SVG path strings (e.g., `M 100 100 L 200 200...`).
- Convert these strings into Flutter's `Path` objects.
- Store each path along with its unique ID (important for coloring individual regions).

### ColoringCanvas (engine/coloring_canvas.dart)
- Custom painter that renders these `Path` objects.
- Handles hit testing to detect which path the user tapped on.
- Triggers a color update in the `ColoringState` for the specific path ID.

## UI Flow

1.  **GalleryScreen**: Displays the list of available SVG assets. Users select one to navigate to the coloring screen.
2.  **GameScreen**:
    - **Top Bar**: Navigation and controls (reset, save, etc.).
    - **Coloring Canvas**: The interactive SVG renderer.
    - **ColorPalette**: A selection of colors for the user to pick from.

## External Integrations

- **Google Mobile Ads**:
  - Banner ads integrated at the bottom of the screens.
  - Interstitial ads can be triggered after certain actions (e.g., when a user finishes a coloring page).

---

For more details on adding new content, see [Development Guide](DEVELOPMENT.md).
