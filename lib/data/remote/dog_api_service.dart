import 'package:dio/dio.dart';

import '../models/dog_image_response.dart';

abstract class DogApiService {
  Future<DogImageResponse> getRandomDogImage();
}

class DogApiServiceImpl implements DogApiService {
  final Dio _dio;

  const DogApiServiceImpl(this._dio);

  @override
  Future<DogImageResponse> getRandomDogImage() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/api/breeds/image/random',
    );
    return DogImageResponse.fromJson(response.data!);
  }
}
