import 'package:get_it/get_it.dart';

import '../../data/remote/dog_api_service.dart';
import '../../data/repositories/dog_repository_impl.dart';
import '../../domain/repositories/dog_repository.dart';
import '../../presentation/stores/dog_store.dart';
import '../network/dio_client.dart';

final GetIt sl = GetIt.instance;

void setupServiceLocator() {
  // ── Core ───────────────────────────────────────────────────────────────────
  sl.registerLazySingleton<DioClient>(() => DioClient.instance);

  // ── Remote Data Sources ────────────────────────────────────────────────────
  sl.registerLazySingleton<DogApiService>(
    () => DogApiServiceImpl(sl<DioClient>().dio),
  );

  // ── Repositories ──────────────────────────────────────────────────────────
  sl.registerLazySingleton<DogRepository>(
    () => DogRepositoryImpl(sl<DogApiService>()),
  );

  // ── Stores ─────────────────────────────────────────────────────────────────
  sl.registerFactory<DogStore>(
    () => DogStore(sl<DogRepository>()),
  );
}
