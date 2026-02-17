import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:image/image.dart' as img;
import '../../domain/entities/random_image.dart';
import '../providers/image_providers.dart';
import '../state/image_state.dart';

part 'image_notifier.g.dart';

// top-level so compute() can find it
Future<Color> _extractColorInIsolate(Uint8List imageBytes) async {
  try {
    final image = img.decodeImage(imageBytes);
    if (image == null) return const Color(0xFF9E9E9E);

    final colorCounts = <int, int>{};
    const step = 4;

    // skip edges — they're usually not the interesting part
    final startX = (image.width * 0.2).toInt();
    final endX = (image.width * 0.8).toInt();
    final startY = (image.height * 0.2).toInt();
    final endY = (image.height * 0.8).toInt();

    for (var y = startY; y < endY; y += step) {
      for (var x = startX; x < endX; x += step) {
        final pixel = image.getPixel(x, y);
        final r = pixel.r.toInt();
        final g = pixel.g.toInt();
        final b = pixel.b.toInt();

        // throw away shadows and blown-out highlights
        final brightness = (r + g + b) / 3;
        if (brightness < 25 || brightness > 230) continue;

        // pack into 5 bits per channel so nearby shades land in the same bucket
        final quantized = ((r ~/ 8) << 16) | ((g ~/ 8) << 8) | (b ~/ 8);
        colorCounts[quantized] = (colorCounts[quantized] ?? 0) + 1;
      }
    }

    if (colorCounts.isEmpty) return const Color(0xFF9E9E9E);

    final totalPixels = colorCounts.values.reduce((a, b) => a + b);

    // group colorful pixels by hue (12 sectors of 30°)
    // this stops similar greens from fragmenting across tons of fine buckets
    final hueTotalFreq = List<int>.filled(12, 0);
    final hueTotalSat = List<double>.filled(12, 0);
    final hueBestColor = List<Color?>.filled(12, null);
    final hueBestSat = List<double>.filled(12, 0);
    int colorfulPixels = 0;

    for (final entry in colorCounts.entries) {
      final quantized = entry.key;
      final frequency = entry.value;

      // unpack — +4 to land in the middle of each bucket
      final r = ((quantized >> 16) & 0x1F) * 8 + 4;
      final g = ((quantized >> 8) & 0x1F) * 8 + 4;
      final b = (quantized & 0x1F) * 8 + 4;

      final color = Color.fromARGB(255, r, g, b);
      final hsl = HSLColor.fromColor(color);

      // skip greys and near-black/white
      if (hsl.saturation < 0.15) continue;
      if (hsl.lightness < 0.15 || hsl.lightness > 0.85) continue;

      colorfulPixels += frequency;

      final sector = (hsl.hue / 30).floor() % 12;
      hueTotalFreq[sector] += frequency;
      hueTotalSat[sector] += hsl.saturation * frequency;

      // keep the most saturated color from each sector as the representative
      if (hsl.saturation > hueBestSat[sector]) {
        hueBestSat[sector] = hsl.saturation;
        hueBestColor[sector] = color;
      }
    }

    // mostly-neutral image (e.g. product on white bg) — just use whatever's most common
    if (colorfulPixels < totalPixels * 0.05) {
      final mostCommon = colorCounts.entries.reduce(
        (a, b) => a.value > b.value ? a : b,
      );
      final q = mostCommon.key;
      final r = ((q >> 16) & 0x1F) * 8 + 4;
      final g = ((q >> 8) & 0x1F) * 8 + 4;
      final b = (q & 0x1F) * 8 + 4;
      return Color.fromARGB(255, r, g, b);
    }

    // pick the hue sector with the best combo of saturation and coverage
    int winningSector = 0;
    double bestScore = 0;
    for (var i = 0; i < 12; i++) {
      if (hueTotalFreq[i] == 0) continue;
      final avgSat = hueTotalSat[i] / hueTotalFreq[i];
      final coverage = hueTotalFreq[i] / colorfulPixels;
      final score = avgSat * coverage;
      if (score > bestScore) {
        bestScore = score;
        winningSector = i;
      }
    }

    final bestColor = hueBestColor[winningSector];
    if (bestColor == null) return const Color(0xFF9E9E9E);

    // push it a bit so it reads better as a background
    final hsl = HSLColor.fromColor(bestColor);
    final enhanced = hsl
        .withSaturation((hsl.saturation * 1.3).clamp(0.0, 1.0))
        .withLightness(hsl.lightness.clamp(0.3, 0.6));

    return enhanced.toColor();
  } catch (e) {
    return const Color(0xFF9E9E9E);
  }
}

@riverpod
class ImageNotifier extends _$ImageNotifier {
  @override
  ImageState build() => const ImageState.initial();

  Future<void> fetchRandomImage() async {
    final previousImage = state.maybeMap(
      loaded: (s) => s.image,
      loading: (s) => s.previousImage,
      error: (s) => s.previousImage,
      orElse: () => null,
    );

    final previousColor = state.maybeMap(
      loaded: (s) => s.dominantColor,
      loading: (s) => s.previousColor,
      error: (s) => s.previousColor,
      orElse: () => null,
    );

    state = ImageState.loading(
      previousImage: previousImage,
      previousColor: previousColor,
    );

    try {
      final repository = ref.read(imageRepositoryProvider);
      final image = await repository.getRandomImage();
      final color = await _extractDominantColor(image);

      state = ImageState.loaded(image: image, dominantColor: color);
    } catch (e, stackTrace) {
      debugPrint('Error fetching image: $e\n$stackTrace');
      state = ImageState.error(
        message: e.toString(),
        previousImage: previousImage,
        previousColor: previousColor,
      );
    }
  }

  Future<Color> _extractDominantColor(RandomImage image) async {
    try {
      final dio = ref.read(dioClientProvider);
      final response = await dio.get<List<int>>(
        image.url,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.data == null) return Colors.grey;

      final imageBytes = Uint8List.fromList(response.data!);
      return await compute(_extractColorInIsolate, imageBytes);
    } catch (e) {
      debugPrint('Color extraction failed: $e');
      return Colors.grey;
    }
  }
}
