import 'package:get_it/get_it.dart';
import 'package:tentwenty_task/core/services/api.dart';
import 'package:tentwenty_task/features/watch/data/repositories/wath_repositorie_implmentation.dart';
import 'package:tentwenty_task/features/watch/domain/repositories/watch_repositorie.dart';
import 'package:tentwenty_task/features/watch/presentation/bloc/movie/cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<DioApiService>(DioApiService());
  getIt.registerSingleton<MovieRepository>(
    MovieRepositoryImpl(apiService: getIt<DioApiService>()),
  );
  getIt.registerSingleton<MovieCubit>(
    MovieCubit(repository: getIt<MovieRepository>()),
  );
  
}
