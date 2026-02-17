# Random Image Fetcher

Single-screen Flutter app that fetches random images from an API and tints the background to match.

## Setup

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## How it works

The app fetches a random image URL from the API, then downloads the full image bytes in a separate request. Color extraction runs in an isolate via compute() — it quantizes pixels into 32K buckets, groups them by hue sector, and picks the most prominent colorful region. The background animates toward that color using Color.lerp blended over the scaffold. Previous images and colors are preserved during loading and error states so the screen never goes blank.



