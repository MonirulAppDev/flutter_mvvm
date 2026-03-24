import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../data/repositories/user_repository.dart';
import '../viewmodels/user_viewmodel.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton(() => http.Client());
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(client: getIt<http.Client>()),
  );
  getIt.registerFactory(() => UserViewModel(userRepository: getIt<UserRepository>()));
}
