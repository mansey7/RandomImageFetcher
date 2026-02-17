import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/random_image.dart';

part 'image_state.freezed.dart';

@freezed
class ImageState with _$ImageState {
  const factory ImageState.initial() = _Initial;

  const factory ImageState.loading({
    RandomImage? previousImage,
    Color? previousColor,
  }) = _Loading;

  const factory ImageState.loaded({
    required RandomImage image,
    required Color dominantColor,
  }) = _Loaded;

  const factory ImageState.error({
    required String message,
    RandomImage? previousImage,
    Color? previousColor,
  }) = _Error;
}
