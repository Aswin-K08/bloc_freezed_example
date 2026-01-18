import 'package:freezed_example/config/routing/app_routes.dart';
import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:freezed_example/core/widgets/connectivity_banner.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();

  initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
      builder: (context, child) => ConnectivityBanner(child: child ?? const SizedBox()),
    );
  }
}
