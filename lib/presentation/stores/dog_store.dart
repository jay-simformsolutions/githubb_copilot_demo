import 'package:mobx/mobx.dart';

import '../../data/models/dog_image_response.dart';
import '../../domain/repositories/dog_repository.dart';

part 'dog_store.g.dart';

enum FetchState { initial, loading, loaded, error }

// ignore: library_private_types_in_public_api
class DogStore = _DogStore with _$DogStore;

abstract class _DogStore with Store {
  final DogRepository _repository;

  _DogStore(this._repository);

  // ── Observables ────────────────────────────────────────────────────────────

  @observable
  FetchState fetchState = FetchState.initial;

  @observable
  DogImageResponse? dogImage;

  @observable
  String? errorMessage;

  // ── Computed ───────────────────────────────────────────────────────────────

  @computed
  bool get isLoading => fetchState == FetchState.loading;

  @computed
  bool get hasError => fetchState == FetchState.error;

  @computed
  bool get hasData =>
      fetchState == FetchState.loaded && dogImage != null;

  // ── Actions ────────────────────────────────────────────────────────────────

  @action
  Future<void> fetchRandomDog() async {
    fetchState = FetchState.loading;
    errorMessage = null;

    try {
      dogImage = await _repository.getRandomDogImage();
      fetchState = FetchState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      fetchState = FetchState.error;
    }
  }
}
