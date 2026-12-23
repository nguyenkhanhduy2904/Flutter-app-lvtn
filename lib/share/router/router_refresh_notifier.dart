import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';

class RouterRefreshNotifier extends ChangeNotifier {
  RouterRefreshNotifier(Ref ref) {
    ref.listen(
      // Only what the router's redirect reads.
      authViewModelProvider.select((s) => (s.authStatus, s.userInfo?.role)),
      (_, _) => notifyListeners(),
    );
  }
}