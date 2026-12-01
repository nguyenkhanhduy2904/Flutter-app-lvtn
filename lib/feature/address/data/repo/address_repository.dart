import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/core/config/track_asia_config.dart';
import 'package:restaurant_app_fe/core/network/track_asia_dio_provider.dart';
import 'package:restaurant_app_fe/feature/address/data/api/track_asia_api.dart';
import 'package:restaurant_app_fe/feature/address/data/mapper/track_asia_mapper.dart';
import 'package:restaurant_app_fe/share/model/address.dart';

final addressRepositoryProvider = Provider<AddressRepository>((ref) {
  return AddressRepository(TrackAsiaApi(ref.watch(trackAsiaDioProvider)));
});

class AddressRepository {
  AddressRepository(this._trackAsiaApi);

  final TrackAsiaApi _trackAsiaApi;

  Future<List<Address>> searchAddresses(String query) async {
    final response = await _trackAsiaApi.autocomplete(
      query,
      TrackAsiaConfig.apiKey,
      TrackAsiaConfig.language,
      TrackAsiaConfig.suggestionLimit,
      true,
    );

    if (response is! Map) {
      throw const FormatException('Invalid TrackAsia response');
    }
    return TrackAsiaMapper.toAddresses(Map<String, dynamic>.from(response));
  }
}
