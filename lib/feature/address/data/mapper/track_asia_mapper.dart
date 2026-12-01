import 'package:restaurant_app_fe/share/model/address.dart';

class TrackAsiaMapper {
  TrackAsiaMapper._();

  static List<Address> toAddresses(Map<String, dynamic> json) {
    final features = json['features'] as List? ?? [];

    return features.map((feature) {
      final properties = feature['properties'];
      final geometry = feature['geometry'];
      final coordinates = geometry['coordinates'] as List;

      return Address(
        name: properties['name'] ?? '',
        fullAddress: properties['label'],
        longitude: (coordinates[0] as num).toDouble(),
        latitude: (coordinates[1] as num).toDouble(),
      );
    }).toList();
  }
}
