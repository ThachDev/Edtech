import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';

import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/course_remote_datasource.dart';
import 'data/repositories_impl/auth_repository_impl.dart';
import 'data/repositories_impl/course_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/course_repository.dart';
import 'domain/usecases/auth/getCurrent_usecase.dart';
import 'domain/usecases/auth/login_usecase.dart';
import 'domain/usecases/auth/logout_case.dart';
import 'domain/usecases/auth/register_usecase.dart';
import 'domain/usecases/course/getCourseDetail_usecase.dart';
import 'domain/usecases/course/getCourse_usecase.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/course/course_bloc.dart';

// Service Locator - Quản lý dependency injection
final sl = GetIt.instance;

Future<void> init() async {
  // ============ BLoCs ============
  sl.registerFactory(() => AuthBloc(
    loginUseCase: sl(),
    registerUseCase: sl(),
    logoutUseCase: sl(),
    getCurrentUserUseCase: sl(),
  ));

  sl.registerFactory(() => CourseBloc(
    getCoursesUseCase: sl(),
    getCourseDetailUseCase: sl(),
  ));

  // ============ Use Cases - Auth ============
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));

  // ============ Use Cases - Course ============
  sl.registerLazySingleton(() => GetCoursesUseCase(sl()));
  sl.registerLazySingleton(() => GetCourseDetailUseCase(sl()));

  // ============ Repositories ============
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<CourseRepository>(
        () => CourseRepositoryImpl(remoteDataSource: sl()),
  );

  // ============ Data Sources ============
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firestore: sl(),
    ),
  );

  sl.registerLazySingleton<CourseRemoteDataSource>(
        () => CourseRemoteDataSourceImpl(
      firestore: sl(),
      storage: sl(),
    ),
  );

  // ============ External Dependencies ============
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseStorage.instance);
}