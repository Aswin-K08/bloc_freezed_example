import 'package:freezed_example/core/utils/auth_notifier.dart';

import 'package:injectable/injectable.dart';

import '/core/imports/app_imports.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

@lazySingleton
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final StorageService storageService;
  final SignupUseCase signUpUseCase;

  LoginBloc({
    required this.loginUseCase,
    required this.storageService,
    required this.signUpUseCase,
  }) : super(const LoginState.initial()) {
    on<LoginEvent>((event, emit) async {
      await event.map(
        loginUser: (event) => _onLoginUser(event, emit),
        logout: (event) => _onLogout(event, emit),
        statusChecked: (event) => _onStatusChecked(event, emit),
        signUp: (event) => _onSignUp(event, emit),
      );
    });
  }

  Future<void> _onLoginUser(_LoginUser event, Emitter<LoginState> emit) async {
    emit(const LoginState.loading());

    final result = await loginUseCase.execute(event.username, event.password);
    result.when(
      failure: (failure) => emit(LoginState.error(message: failure.message)),

      success: (user) async {
        emit(LoginState.success(user: user));
        await storageService.setToken(user.token ?? '');
        await storageService.setLoggedIn(true);
        getIt<AuthNotifier>().setAuthenticated(true);
      },
    );
  }

  Future<void> _onLogout(_Logout event, Emitter<LoginState> emit) async {
    await storageService.setLoggedIn(false);
    emit(const LoginState.initial());
    getIt<AuthNotifier>().setAuthenticated(false);
  }

  Future<void> _onStatusChecked(
    _StatusChecked event,
    Emitter<LoginState> emit,
  ) async {
    final isLoggedIn = await storageService.isLoggedIn();
    if (isLoggedIn) {
      emit(
        LoginState.success(
          user: UserEntity(
            username: '',
            password: '',
            id: 0,
            token: await storageService.getToken(),
          ),
        ),
      );
    } else {
      emit(const LoginState.initial());
    }
  }

  Future<void> _onSignUp(_SignUp event, Emitter<LoginState> emit) async {
    emit(const LoginState.loading());
    final result = await signUpUseCase.execute(event.username, event.password);
    result.when(
      failure: (failure) => emit(LoginState.error(message: failure.message)),
      success: (user) async {
        emit(LoginState.success(user: user));
        await storageService.setToken(user.token ?? '');
        await storageService.setLoggedIn(true);
        getIt<AuthNotifier>().setAuthenticated(true);
      },
    );
  }
}
