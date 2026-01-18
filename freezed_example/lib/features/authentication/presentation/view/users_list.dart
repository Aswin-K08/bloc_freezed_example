import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:freezed_example/config/di/injection.dart';
import 'package:freezed_example/features/authentication/presentation/users_list/bloc/users_list_bloc.dart';
import 'package:freezed_example/features/authentication/presentation/login/bloc/login_bloc.dart';
import 'package:go_router/go_router.dart';

class UsersList extends StatelessWidget {
  const UsersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Users List'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_bag_rounded),
            onPressed: () => context.go('/products'),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              getIt<LoginBloc>().add(const LoginEvent.logout());
              context.go('/login');
            },
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) =>
            getIt<UsersListBloc>()..add(UsersListEvent.getUsers(2)),
        child: BlocConsumer<UsersListBloc, UserListState>(
          listener: (context, state) {
            state.when(
              initial: () {},
              loading: () {},
              success: (users) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Users loaded successfully')),
                );
              },
              error: (message) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('$message ')));
              },
            );
          },
          builder: (context, state) {
            return Container(
              child: state.when(
                initial: () {
                  return ElevatedButton(
                    onPressed: () {
                      context.read<UsersListBloc>().add(
                        UsersListEvent.getUsers(2),
                      );
                    },
                    child: Text('Get Users'),
                  );
                },
                loading: () {
                  return CircularProgressIndicator();
                },
                success: (users) {
                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(users[index].username),
                        subtitle: Text(users[index].password),
                        trailing: IconButton(
                          icon: const Icon(Icons.shopping_cart),
                          onPressed: () {
                            context.go('/carts');
                          },
                        ),
                      );
                    },
                  );
                },
                error: (message) {
                  return ElevatedButton(
                    onPressed: () {
                      context.read<UsersListBloc>().add(
                        UsersListEvent.getUsers(2),
                      );
                    },
                    child: Text('Get Users'),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
