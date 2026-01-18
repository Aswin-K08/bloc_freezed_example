import 'package:freezed_example/core/imports/app_imports.dart';
import 'package:injectable/injectable.dart';
part 'users_list_state.dart';
part 'users_list_event.dart';
part 'users_list_bloc.freezed.dart';

@injectable
class UsersListBloc extends Bloc<UsersListEvent, UserListState> { 
  final GetUserUseCase getUserUseCase;
  UsersListBloc({required this.getUserUseCase})
    : super(const UserListState.initial()) {
    on<UsersListEvent>((event, emit) async {
      await event.map(getUsers: (event) => _getUsers(event, emit));
    });
  }

  Future<void> _getUsers(
    _UsersListEvent event,
    Emitter<UserListState> emit,
  ) async {
    emit(const UserListState.loading());
    final result = await getUserUseCase.execute();
    result.when(
      failure: (failure) => emit(UserListState.error(failure.message)),
      success: (users) => emit(UserListState.success(users)),
    );
  }
}
