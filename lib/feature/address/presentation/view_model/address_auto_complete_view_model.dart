import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/config/track_asia_config.dart';
import 'package:restaurant_app_fe/feature/address/data/repo/address_repository.dart';
import 'package:restaurant_app_fe/feature/address/presentation/state/address_autocomplete_state.dart';

final addressAutocompleteViewModelProvider =
    NotifierProvider.autoDispose<
      AddressAutoCompleteViewModel,
      AddressAutocompleteState
    >(AddressAutoCompleteViewModel.new);

class AddressAutoCompleteViewModel extends Notifier<AddressAutocompleteState> {
  Timer? _debounceTimer;
  int _requestId = 0;

  @override
  AddressAutocompleteState build() {
    ref.onDispose(() {
      _debounceTimer?.cancel();
    });

    return const AddressAutocompleteState();
  }

  void onQueryChanged(String query) {
    _debounceTimer?.cancel();

    final requestId = ++_requestId;

    final normalizedQuery = query.trim().toLowerCase();

    if (normalizedQuery.length < TrackAsiaConfig.minimumQueryLength) {
      state = AddressAutocompleteState(query: query);
      return;
    }

    state = state.copyWith(
      status: AddressSearchStatus.loading,
      query: query,
      addresses: [],
      errorMessage: null,
    );

    _debounceTimer = Timer(TrackAsiaConfig.debounceDuration, () {
      unawaited(_searchAddresses(normalizedQuery, requestId));
    });
  }

  Future<void> _searchAddresses(String query, int requestId) async {
    try {
      final repo = ref.read(addressRepositoryProvider);
      final response = await repo.searchAddresses(query);

      if (requestId != _requestId) {
        return;
      }

      state = state.copyWith(
        status: AddressSearchStatus.success,
        addresses: response,
        errorMessage: null,
      );
    } catch (error, stackTrace) {
      if (requestId != _requestId) return;

      state = state.copyWith(
        status: AddressSearchStatus.failure,
        addresses: [],
        errorMessage: error.toString(),
      );
      debugPrint('Error type: ${error.runtimeType}');
      debugPrint('Error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    _requestId++;

    state = const AddressAutocompleteState();
  }
}
