import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/model/address.dart';

part 'address_autocomplete_state.freezed.dart';

enum AddressSearchStatus { initial, loading, success, failure }

@freezed
abstract class AddressAutocompleteState with _$AddressAutocompleteState {
  const factory AddressAutocompleteState({
    @Default(AddressSearchStatus.initial) AddressSearchStatus status,
    @Default('') String query,
    String? errorMessage,
    @Default([]) List<Address> addresses,
  }) = _AddressAutocompleteState;
}
