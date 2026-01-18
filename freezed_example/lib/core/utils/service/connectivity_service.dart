import 'dart:async';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ConnectivityService {
  final InternetConnection _internetConnection = InternetConnection();

  Stream<InternetStatus> get onStatusChange =>
      _internetConnection.onStatusChange;

  Future<bool> get hasConnection => _internetConnection.hasInternetAccess;
}
