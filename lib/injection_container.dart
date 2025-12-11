import 'package:get_it/get_it.dart';

/// Global service locator for dependency injection
final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> init() async {
  // Core
  // sl.registerLazySingleton(() => NetworkInfo());
  
  // Data sources
  // sl.registerLazySingleton<RemoteDataSource>(
  //   () => RemoteDataSourceImpl(client: sl()),
  // );
  
  // Repositories
  // sl.registerLazySingleton<Repository>(
  //   () => RepositoryImpl(remoteDataSource: sl()),
  // );
  
  // Use cases
  // sl.registerLazySingleton(() => UseCase(repository: sl()));
  
  // Providers (Riverpod providers are defined in their respective files)
  
  // External
  // sl.registerLazySingleton(() => Dio());
}
