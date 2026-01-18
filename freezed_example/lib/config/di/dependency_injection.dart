import 'package:freezed_example/core/utils/auth_notifier.dart';
import 'package:freezed_example/core/imports/app_imports.dart';

void initializeApp() async {
  final isLoggedIn = await getIt<StorageService>().isLoggedIn();
  getIt<AuthNotifier>().setAuthenticated(isLoggedIn);

  if (isLoggedIn) {
    getIt<LoginBloc>().add(const LoginEvent.statusChecked());
  }
}
