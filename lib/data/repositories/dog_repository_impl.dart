import '../../domain/repositories/dog_repository.dart';
import '../models/dog_image_response.dart';
import '../remote/dog_api_service.dart';

class DogRepositoryImpl implements DogRepository {
  final DogApiService _apiService;

  const DogRepositoryImpl(this._apiService);

  @override
  Future<DogImageResponse> getRandomDogImage() =>
      _apiService.getRandomDogImage();
}
