import 'package:flutter/material.dart';
import '../state/image_state.dart';
import 'error_card.dart';
import 'image_card.dart';
import 'image_placeholder.dart';

class ImageDisplay extends StatelessWidget {
  final ImageState state;

  const ImageDisplay({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(
      state.maybeMap(loaded: (s) => s.image.url, orElse: () => 'placeholder'),
    );

    final semanticLabel = state.when(
      initial: () => 'Loading image',
      loading: (prev, _) =>
          prev != null ? 'Loading new image' : 'Loading image',
      loaded: (_, _) => 'Random image',
      error: (msg, prev, _) =>
          prev != null ? 'Image load failed' : 'Error: $msg',
    );

    return Semantics(
      image: true,
      label: semanticLabel,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: key,
          child: state.when(
            initial: () => const ImagePlaceholder(),
            loading: (previousImage, _) => previousImage != null
                ? ImageCard(url: previousImage.url)
                : const ImagePlaceholder(),
            loaded: (image, _) => ImageCard(url: image.url),
            error: (message, previousImage, _) => previousImage != null
                ? ImageCard(url: previousImage.url)
                : ErrorCard(message: message),
          ),
        ),
      ),
    );
  }
}
