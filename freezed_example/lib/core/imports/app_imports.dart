export 'package:flutter/material.dart';
export 'dart:async';
export 'package:flutter/foundation.dart';
export 'dart:convert';
export 'dart:io';

//! bloc
export 'package:freezed_example/features/product/presentation/product/bloc/product_bloc.dart';
export 'package:freezed_example/features/authentication/presentation/users_list/bloc/users_list_bloc.dart';
export 'package:freezed_example/features/cart/presentation/cart/bloc/carts_bloc.dart';
export 'package:freezed_example/features/authentication/presentation/login/bloc/login_bloc.dart';

//!dependencies
export 'package:freezed_annotation/freezed_annotation.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:shared_preferences/shared_preferences.dart';
export 'package:get_it/get_it.dart';
//! config
export 'package:go_router/go_router.dart';
export 'package:freezed_example/config/di/dependency_injection.dart';
//!pages
export 'package:freezed_example/features/product/presentation/view/product_page.dart';
export 'package:freezed_example/features/authentication/presentation/view/users_list.dart';
export 'package:freezed_example/features/authentication/presentation/view/login_page.dart';
export 'package:freezed_example/features/cart/presentation/carts.dart';
//!core
export 'package:freezed_example/core/constants/app_enums.dart';
export 'package:freezed_example/core/utils/common_utils.dart';
export 'package:freezed_example/core/utils/either.dart';
export 'package:freezed_example/core/constants/api_constants.dart';
export 'package:freezed_example/core/network/api_provider.dart';
export 'package:freezed_example/core/utils/service/storage_service.dart';
export 'package:freezed_example/core/utils/error/app_failure.dart';
export 'package:freezed_example/core/constants/type_definitions.dart';
export 'package:freezed_example/core/utils/error/exception_handler.dart';
export 'package:freezed_example/config/di/injection.dart';
export 'package:freezed_example/core/utils/handler/result.dart';

//!entity
export 'package:freezed_example/features/cart/domain/entities/cart_entity.dart';
export 'package:freezed_example/features/product/domain/entities/product_entity.dart';
export 'package:freezed_example/features/authentication/domain/entities/user_entity.dart';

//!repositories
export 'package:freezed_example/features/authentication/domain/repositories/user_repository.dart';
export 'package:freezed_example/features/cart/data/repository/cart_repository_impl.dart';
export 'package:freezed_example/features/product/data/repositories/product_repository_impl.dart';
export 'package:freezed_example/features/authentication/data/repositories/user_repository_impl.dart';
export 'package:freezed_example/features/cart/domain/repositories/cart_repository.dart';
export 'package:freezed_example/features/product/domain/repositories/product_repository.dart';
//! use case
export 'package:freezed_example/features/authentication/domain/use_cases/signup_use_case.dart';
export 'package:freezed_example/features/cart/domain/use_case/add_cart_use_case.dart';
export 'package:freezed_example/features/cart/domain/use_case/get_cart_use_case.dart';
export 'package:freezed_example/features/product/domain/use_cases/get_products_use_case.dart';
export 'package:freezed_example/features/product/domain/use_cases/get_single_product_use_case.dart';
export 'package:freezed_example/features/authentication/domain/use_cases/get_single_user_use_case.dart';
export 'package:freezed_example/features/authentication/domain/use_cases/get_user_use_case.dart';
export 'package:freezed_example/features/authentication/domain/use_cases/login_use_case.dart';
