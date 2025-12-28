import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';
import '../data/auth_repository.dart';
import '../data/auth_storage.dart';
import '../data/user_model.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final AuthStorage authStorage;

  AuthBloc({
    required this.authRepository,
    required this.authStorage,
  }) : super(AuthState.initial()) {
    on<AuthCheckRequested>(_onCheckAuth);
    on<AuthLoginRequested>(_onLogin);
    on<AuthRegisterRequested>(_onRegister);
    on<AuthLogoutRequested>(_onLogout);
  }

  Future<void> _onCheckAuth(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));

    final hasToken = await authStorage.hasToken();

    if (hasToken) {
      emit(state.copyWith(status: AuthStatus.authenticated));
    } else {
      emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> _onLogin(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await authRepository.login(
        email: event.email,
        password: event.password,
      );

      if (result['user'] != null && result['token'] != null) {
        final UserModel user = result['user'];
        final String token = result['token'];

        await authStorage.saveToken(token);
        await authStorage.saveUser(
          id: user.id,
          name: user.name,
          email: user.email,
        );

        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            message: result['message'] ?? 'Login berhasil',
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AuthStatus.unauthenticated,
            message: 'Data login tidak valid',
          ),
        );
      }
    } catch (e) {
      String errorMessage = 'Terjadi kesalahan';
      if (e.toString().contains('DioException')) {
        if (e.toString().contains('401')) {
          errorMessage = 'Email atau password salah';
        } else if (e.toString().contains('Timeout')) {
          errorMessage = 'Koneksi timeout, periksa internet Anda';
        } else if (e.toString().contains('No internet')) {
          errorMessage = 'Tidak ada koneksi internet';
        }
      }
      
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: errorMessage,
        ),
      );
    }
  }

  Future<void> _onRegister(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await authRepository.register(
        name: event.name,
        email: event.email,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      );

      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: result['message'] ?? 'Registrasi berhasil! Silakan login.',
        ),
      );
    } catch (e) {
      String errorMessage = 'Terjadi kesalahan saat registrasi';
      if (e.toString().contains('DioException')) {
        if (e.toString().contains('422')) {
          errorMessage = 'Data yang dimasukkan tidak valid';
        } else if (e.toString().contains('409')) {
          errorMessage = 'Email sudah terdaftar';
        } else if (e.toString().contains('Timeout')) {
          errorMessage = 'Koneksi timeout, periksa internet Anda';
        } else if (e.toString().contains('No internet')) {
          errorMessage = 'Tidak ada koneksi internet';
        }
      }
      
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          message: errorMessage,
        ),
      );
    }
  }

  Future<void> _onLogout(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await authStorage.clearAll();
    emit(state.copyWith(status: AuthStatus.unauthenticated));
  }
}
