import '../../domain/entities/random_image.dart';

class RandomImageModel {
  final String url;

  const RandomImageModel({required this.url});

  factory RandomImageModel.fromJson(Map<String, dynamic> json) {
    return RandomImageModel(url: json['url'] as String);
  }

  RandomImage toEntity() {
    return RandomImage(url: url);
  }
}
