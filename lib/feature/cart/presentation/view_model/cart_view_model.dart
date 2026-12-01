import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/cart/data/entity/cart_item.dart';
import 'package:restaurant_app_fe/share/shared_pref/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final cartViewModelProvider = NotifierProvider<CartViewModel, List<CartItem>>(
  CartViewModel.new,
);

class CartViewModel extends Notifier<List<CartItem>> {
  String? _userId;
  String? get _key => _userId == null ? null : 'cart_v1_$_userId';
  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  List<CartItem> build() {
    _userId = ref.watch(
      authViewModelProvider.select((s) => s.userInfo?.id.toString()),
    );

    final key = _key;
    if (key == null) {
      return [];
    }
    final raw = _prefs.getString(key);
    if (raw == null) return [];

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;

      // Defense in depth: payload must belong to this user
      if (data['userId'] != _userId) {
        _prefs.remove(key);
        return [];
      }

      return (data['items'] as List)
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      _prefs.remove(key); // corrupted or old format
      return [];
    }
  }

  Future<void> _save() async {
    final key = _key;
    if (key == null) return; // never write a cart without an owner

    await _prefs.setString(
      key,
      jsonEncode({
        'userId': _userId,
        'items': state.map((e) => e.toJson()).toList(),
      }),
    );
  }

  bool add(CartItem item) {
    if (_userId == null) return false;

    final i = state.indexWhere((e) => e.lineKey == item.lineKey);

    if (i == -1) {
      state = [...state, item];
    } else {
      final existing = state[i];
      state = [
        for (var j = 0; j < state.length; j++)
          if (j == i)
            existing.copyWith(quantity: existing.quantity + item.quantity)
          else
            state[j],
      ];
    }
    _save();
    return true;
  }

  void setQuantity(int index, int quantity) {
    if (_userId == null) return;
    if (quantity <= 0) return remove(index);

    state = [
      for (var j = 0; j < state.length; j++)
        if (j == index) state[j].copyWith(quantity: quantity) else state[j],
    ];
    _save();
  }

  void remove(int index) {
    if (_userId == null) return;
    state = [...state]..removeAt(index);
    _save();
  }

  void clear() {
    if (_userId == null) return;
    state = [];
    _save();
  }

  void updateNote(int index, String? note) {
    if (_userId == null) return;

    final updated = state[index].copyWith(note: note);

    var dupIndex = -1;
    for (var j = 0; j < state.length; j++) {
      if (j != index && state[j].lineKey == updated.lineKey) {
        dupIndex = j;
        break;
      }
    }

    if (dupIndex == -1) {
      state = [
        for (var j = 0; j < state.length; j++)
          if (j == index) updated else state[j],
      ];
    } else {
      // Merge into the existing identical line
      state = [
        for (var j = 0; j < state.length; j++)
          if (j == dupIndex)
            state[j].copyWith(quantity: state[j].quantity + updated.quantity)
          else if (j != index)
            state[j],
      ];
    }
    _save();
  }
}
