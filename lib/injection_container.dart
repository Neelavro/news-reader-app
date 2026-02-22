import 'package:assessment_task/core/mock_api.dart';
import 'package:assessment_task/provider/news_provider.dart';
import 'package:get_it/get_it.dart';
import '../../data/datasources/auth_datasrouce.dart';
import '../../data/datasources/news_datasource.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/news_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../domain/usecases/auth_usecase.dart';
import '../../domain/usecases/news_usecase.dart';
import 'provider/auth_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(
        () => ApiServiceProvider(),
  );

  sl.registerLazySingleton(
        () => AuthUsecase(sl()),
  );

  sl.registerLazySingleton(
        () => NewsUsecase(sl()),
  );


  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      authDatasource: sl(),
    ),
  );

  sl.registerLazySingleton<NewsRepository>(
        () => NewsRepositoryImpl(
      newsDatasource: sl(),
    ),
  );


  sl.registerLazySingleton(
        () => AuthDatasource(
          apiServiceProvider : sl()
        ),
  );

  sl.registerLazySingleton(
        () => NewsDatasource(
            apiServiceProvider : sl()
        ),
  );

  // in injection.dart
  sl.registerFactory<AuthProvider>(() => AuthProvider());
  sl.registerFactory<NewsProvider>(() => NewsProvider());
}