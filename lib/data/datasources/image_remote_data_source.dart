import 'package:dio/dio.dart';
import '../models/random_image_model.dart';

abstract class ImageRemoteDataSource {
  Future<RandomImageModel> getRandomImage();
}

class ImageRemoteDataSourceImpl implements ImageRemoteDataSource {
  final Dio dio;
  static const String baseUrl =
      'https://november7-730026606190.europe-west1.run.app';

  ImageRemoteDataSourceImpl({required this.dio});

  @override
  Future<RandomImageModel> getRandomImage() async {
    try {
      final url = '$baseUrl/image/';
      final response = await dio.get(
        url,
        options: Options(
          headers: {'accept': 'application/json'},
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.statusCode == 200) {
        return RandomImageModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load random image: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
