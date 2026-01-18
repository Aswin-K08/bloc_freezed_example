import 'package:freezed_example/core/imports/app_imports.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignupPageState();
}

final TextEditingController username = TextEditingController();
final TextEditingController password = TextEditingController();

class _SignupPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
      body: BlocProvider.value(
        value: getIt<LoginBloc>(),
        child: Center(
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                success: (data) {
                  context.go('/users');
                },
              );
            },
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    controller: username,
                    decoration: InputDecoration(labelText: 'Username'),
                  ),
                  TextField(
                    onChanged: (value) => password.text,
                    controller: password,
                    decoration: InputDecoration(labelText: 'Password'),
                    obscureText: true,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<LoginBloc>().add(
                        LoginEvent.signUp(
                          password: password.text,
                          username: username.text,
                        ),
                      );
                    },
                    child: Text('Sign Up'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
