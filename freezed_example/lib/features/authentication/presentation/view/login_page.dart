import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:freezed_example/config/di/injection.dart';
import 'package:freezed_example/core/utils/validator/app_validator.dart';
import 'package:freezed_example/features/authentication/presentation/login/bloc/login_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends HookWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final usernameController = useTextEditingController(text: 'mor_2314');
    final passwordController = useTextEditingController(text: '83r5^_');

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: BlocProvider.value(
        value: getIt<LoginBloc>(),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              success: (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Login successful')),
                );
                context.go('/users');
              },
              error: (message) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(message)));
              },
            );
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      validator: ValidationType.username.call,
                      controller: usernameController,
                      decoration: const InputDecoration(labelText: 'Username'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      validator: ValidationType.password.call,
                      controller: passwordController,
                      decoration: const InputDecoration(labelText: 'Password'),
                      obscureText: true,
                    ),
                    const SizedBox(height: 24),
                    state.maybeWhen(
                      loading: () => const CircularProgressIndicator(),
                      orElse: () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () => context.go('/signup'),
                            child: const Text('Sign Up'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<LoginBloc>().add(
                                  LoginEvent.loginUser(
                                    username: usernameController.text,
                                    password: passwordController.text,
                                  ),
                                );
                              }
                            },
                            child: const Text('Login'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
