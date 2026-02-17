import 'package:flutter/material.dart';

import '../../domain/entities/random_image.dart';
import '../../domain/repositories/image_repository.dart';
import '../datasources/image_remote_data_source.dart';

class ImageRepositoryImpl implements ImageRepository {
  final ImageRemoteDataSource remoteDataSource;

  ImageRepositoryImpl({required this.remoteDataSource});

  @override
  Future<RandomImage> getRandomImage() async {
    try {
      final model = await remoteDataSource.getRandomImage();
      return model.toEntity();
    } catch (e) {
      debugPrint(e.toString());

      throw Exception('Failed to fetch random image: $e');
    }
  }
}
