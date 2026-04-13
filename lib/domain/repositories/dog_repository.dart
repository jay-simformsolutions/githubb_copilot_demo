import '../../data/models/dog_image_response.dart';

abstract class DogRepository {
  Future<DogImageResponse> getRandomDogImage();
}
