// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Notifier for managing random image state

@ProviderFor(ImageNotifier)
final imageProvider = ImageNotifierProvider._();

/// Notifier for managing random image state
final class ImageNotifierProvider
    extends $NotifierProvider<ImageNotifier, ImageState> {
  /// Notifier for managing random image state
  ImageNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'imageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$imageNotifierHash();

  @$internal
  @override
  ImageNotifier create() => ImageNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImageState>(value),
    );
  }
}

String _$imageNotifierHash() => r'3b13cae54e69831d67cafbfd88d0f05db79886ae';

/// Notifier for managing random image state

abstract class _$ImageNotifier extends $Notifier<ImageState> {
  ImageState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ImageState, ImageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImageState, ImageState>,
              ImageState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
