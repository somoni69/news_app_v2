import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'services/news_service.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<Dio>(() => Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  ));
  getIt.registerLazySingleton<NewsService>(() => NewsService(getIt<Dio>()));
}