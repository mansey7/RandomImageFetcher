import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/datasources/image_remote_data_source.dart';
import '../../data/repositories/image_repository_impl.dart';
import '../../domain/repositories/image_repository.dart';

part 'image_providers.g.dart';

@riverpod
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (status) => status! < 500,
    ),
  );
  return dio;
}

@riverpod
ImageRemoteDataSource imageRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ImageRemoteDataSourceImpl(dio: dio);
}

@riverpod
ImageRepository imageRepository(Ref ref) {
  final remoteDataSource = ref.watch(imageRemoteDataSourceProvider);
  return ImageRepositoryImpl(remoteDataSource: remoteDataSource);
}
