import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifiers/image_notifier.dart';
import '../state/image_state.dart';
import '../widgets/fetch_button.dart';
import '../widgets/image_display.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(imageProvider.notifier).fetchRandomImage();
    });
  }

  @override
  Widget build(BuildContext context) {
    final imageState = ref.watch(imageProvider);

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
        color: _backgroundColor(imageState, context),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                ImageDisplay(state: imageState),
                const SizedBox(height: 40),
                FetchButton(state: imageState),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor(ImageState state, BuildContext context) {
    final base = Theme.of(context).scaffoldBackgroundColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tint = isDark ? 0.6 : 0.3;

    Color? dominant = state.maybeMap(
      loaded: (s) => s.dominantColor,
      loading: (s) => s.previousColor,
      error: (s) => s.previousColor,
      orElse: () => null,
    );

    if (dominant == null) return base;

    return Color.lerp(base, dominant, tint)!;
  }
}
