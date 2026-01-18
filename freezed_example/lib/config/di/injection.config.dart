// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/imports/app_imports.dart' as _i826;
import '../../core/network/api_provider.dart' as _i612;
import '../../core/utils/auth_notifier.dart' as _i762;
import '../../core/utils/service/connectivity_service.dart' as _i880;
import '../../core/utils/service/dio_module.dart' as _i751;
import '../../core/utils/service/environment_service.dart' as _i1063;
import '../../core/utils/service/storage_service.dart' as _i509;
import '../../features/authentication/data/datasources/auth_remote_datasource.dart'
    as _i14;
import '../../features/authentication/data/repositories/user_repository_impl.dart'
    as _i629;
import '../../features/authentication/domain/use_cases/get_single_user_use_case.dart'
    as _i824;
import '../../features/authentication/domain/use_cases/get_user_use_case.dart'
    as _i813;
import '../../features/authentication/domain/use_cases/login_use_case.dart'
    as _i146;
import '../../features/authentication/domain/use_cases/signup_use_case.dart'
    as _i754;
import '../../features/authentication/presentation/login/bloc/login_bloc.dart'
    as _i982;
import '../../features/authentication/presentation/users_list/bloc/users_list_bloc.dart'
    as _i715;
import '../../features/cart/data/repository/cart_repository_impl.dart'
    as _i1063;
import '../../features/cart/domain/use_case/add_cart_use_case.dart' as _i25;
import '../../features/cart/domain/use_case/get_cart_use_case.dart' as _i38;
import '../../features/cart/presentation/cart/bloc/carts_bloc.dart' as _i248;
import '../../features/product/data/repositories/product_repository_impl.dart'
    as _i1040;
import '../../features/product/domain/use_cases/add_product_use_case.dart'
    as _i614;
import '../../features/product/domain/use_cases/delete_product_use_case.dart'
    as _i715;
import '../../features/product/domain/use_cases/get_products_use_case.dart'
    as _i166;
import '../../features/product/domain/use_cases/get_single_product_use_case.dart'
    as _i608;
import '../../features/product/presentation/product/bloc/product_bloc.dart'
    as _i316;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i762.AuthNotifier>(() => _i762.AuthNotifier());
    gh.lazySingleton<_i880.ConnectivityService>(
      () => _i880.ConnectivityService(),
    );
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i1063.EnvironmentService>(
      () => _i1063.EnvironmentService(),
    );
    gh.lazySingleton<_i509.StorageService>(() => _i509.StorageService());
    gh.lazySingleton<_i612.ApiProvider>(
      () => _i612.ApiProvider(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i14.AuthRemoteDataSource>(
      () => _i14.AuthRemoteDataSourceImpl(gh<_i826.ApiProvider>()),
    );
    gh.lazySingleton<_i826.CartRepository>(
      () => _i1063.CartRepositoryImpl(gh<_i826.ApiProvider>()),
    );
    gh.lazySingleton<_i826.ProductRepository>(
      () => _i1040.ProductRepositoryImpl(gh<_i826.ApiProvider>()),
    );
    gh.lazySingleton<_i826.UserRepository>(
      () => _i629.UserRepositoryImpl(gh<_i14.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i614.AddProductUseCase>(
      () => _i614.AddProductUseCase(gh<_i826.ProductRepository>()),
    );
    gh.lazySingleton<_i715.DeleteProductUseCase>(
      () => _i715.DeleteProductUseCase(gh<_i826.ProductRepository>()),
    );
    gh.lazySingleton<_i166.GetProductsUseCase>(
      () => _i166.GetProductsUseCase(gh<_i826.ProductRepository>()),
    );
    gh.lazySingleton<_i608.GetSingleProductUseCase>(
      () => _i608.GetSingleProductUseCase(gh<_i826.ProductRepository>()),
    );
    gh.lazySingleton<_i25.AddCartUseCase>(
      () => _i25.AddCartUseCase(gh<_i826.CartRepository>()),
    );
    gh.lazySingleton<_i38.GetCartUseCase>(
      () => _i38.GetCartUseCase(gh<_i826.CartRepository>()),
    );
    gh.lazySingleton<_i824.GetSingleUserUseCase>(
      () => _i824.GetSingleUserUseCase(gh<_i826.UserRepository>()),
    );
    gh.lazySingleton<_i813.GetUserUseCase>(
      () => _i813.GetUserUseCase(gh<_i826.UserRepository>()),
    );
    gh.lazySingleton<_i146.LoginUseCase>(
      () => _i146.LoginUseCase(gh<_i826.UserRepository>()),
    );
    gh.factory<_i316.ProductBloc>(
      () => _i316.ProductBloc(
        getProductsUseCase: gh<_i826.GetProductsUseCase>(),
        getSingleProductUseCase: gh<_i826.GetSingleProductUseCase>(),
      ),
    );
    gh.factory<_i715.UsersListBloc>(
      () => _i715.UsersListBloc(getUserUseCase: gh<_i826.GetUserUseCase>()),
    );
    gh.lazySingleton<_i754.SignupUseCase>(
      () => _i754.SignupUseCase(userRepository: gh<_i826.UserRepository>()),
    );
    gh.factory<_i248.CartsBloc>(
      () => _i248.CartsBloc(
        addCartUseCase: gh<_i826.AddCartUseCase>(),
        getCartUseCase: gh<_i826.GetCartUseCase>(),
      ),
    );
    gh.lazySingleton<_i982.LoginBloc>(
      () => _i982.LoginBloc(
        loginUseCase: gh<_i826.LoginUseCase>(),
        storageService: gh<_i826.StorageService>(),
        signUpUseCase: gh<_i826.SignupUseCase>(),
      ),
    );
    return this;
  }
}

class _$DioModule extends _i751.DioModule {}
