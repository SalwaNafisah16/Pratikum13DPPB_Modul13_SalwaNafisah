import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_router.dart';
import 'core/dio_client.dart';

import 'mvc/auth/bloc/auth_bloc.dart';
import 'mvc/auth/bloc/auth_event.dart';
import 'mvc/auth/data/auth_repository.dart';
import 'mvc/auth/data/auth_storage.dart';

import 'mvc/posts/bloc/post_bloc.dart';
import 'mvc/posts/data/post_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// GANTI sesuai IP backend kamu
    const String baseUrl = 'http://10.0.2.2:8000/api';

    final dioClient = DioClient(baseUrl: baseUrl);
    final authStorage = AuthStorage();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (_) => AuthRepository(dioClient),
        ),
        RepositoryProvider<PostRepository>(
          create: (_) => PostRepository(dioClient),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              authRepository:
                  RepositoryProvider.of<AuthRepository>(context),
              authStorage: authStorage,
            )..add(const AuthCheckRequested()),
          ),
          BlocProvider<PostBloc>(
            create: (context) => PostBloc(
              RepositoryProvider.of<PostRepository>(context),
            ),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRouter.login,
          onGenerateRoute: AppRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
