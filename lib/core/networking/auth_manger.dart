import 'dart:async';

import 'package:get_it/get_it.dart';

import '../../features/login/logic/login_cubit.dart';

class AuthManager {
  bool _isRefreshing = false;
  Completer<void>? _refreshCompleter;

  Future<void> refreshTokenOnce() async {
    if (_isRefreshing) {
      await _refreshCompleter?.future;
      return;
    }

    _isRefreshing = true;
    _refreshCompleter = Completer();

    try {
      final loginCubit = GetIt.I<LoginCubit>();
      await loginCubit.refreshToken();
      _refreshCompleter?.complete();
    } catch (e) {
      _refreshCompleter?.completeError(e);
      rethrow; // propagate to safeApiCall to trigger logout
    } finally {
      _isRefreshing = false;
      _refreshCompleter = null;
    }
  }

}
