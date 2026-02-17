import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifiers/image_notifier.dart';
import '../state/image_state.dart';

class FetchButton extends ConsumerWidget {
  final ImageState state;

  const FetchButton({super.key, required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = state.maybeMap(loading: (_) => true, orElse: () => false);
    final hasError = state.maybeMap(error: (_) => true, orElse: () => false);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final buttonLabel = isLoading
        ? 'Loading'
        : hasError
        ? 'Try again'
        : 'Fetch another image';

    final textStyle = Theme.of(
      context,
    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    final textPainter = TextPainter(
      text: TextSpan(text: 'Try Again', style: textStyle),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();

    final minWidth = textPainter.width + 96;
    final minHeight = textPainter.height + 32;

    return Semantics(
      button: true,
      enabled: !isLoading,
      label: buttonLabel,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: minWidth, minHeight: minHeight),
        child: ElevatedButton(
          onPressed: isLoading
              ? null
              : () => ref.read(imageProvider.notifier).fetchRandomImage(),
          style: ElevatedButton.styleFrom(
            overlayColor: isLight ? Colors.white : Colors.grey[800],
            backgroundColor: isLight ? Colors.white : Colors.grey[800],
            disabledBackgroundColor: isLight ? Colors.white : Colors.grey[800],
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 8,
          ),
          child: ExcludeSemantics(
            child: isLoading
                ? SizedBox(
                    width: minHeight * 0.5,
                    height: minHeight * 0.5,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        !isLight ? Colors.white : Colors.grey[800]!,
                      ),
                    ),
                  )
                : Text(hasError ? 'Try Again' : 'Another', style: textStyle),
          ),
        ),
      ),
    );
  }
}
