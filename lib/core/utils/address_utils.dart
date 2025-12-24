import 'package:geocoding/geocoding.dart';
import 'package:teiky/features/address/data/models/address_placemark.dart';

class AddressUtils {
  static Future<AddressPlacemark> getAddressFromCoordinates(
    double lat,
    double lon,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);
      AddressPlacemark addressPlacemark = AddressPlacemark(
        title: '',
        subtitle: '',
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks.first;
        print('NAME: ${placemark.name}');
        print('THOROUGHFARE: ${placemark.thoroughfare}');
        print('STREET: ${placemark.street}');
        print('SUBLOCALITY: ${placemark.subLocality}');
        print('LOCALITY: ${placemark.locality}');
        print('SUBADMINAREA: ${placemark.subAdministrativeArea}');
        print('ADMINAREA: ${placemark.administrativeArea}');
        print('COUNTRY: ${placemark.country}');
        print('POSTALCODE: ${placemark.postalCode}');
        print('SUBTHROUGHFARE: ${placemark.subThoroughfare}');

        final String title = '${placemark.street}, ${placemark.subLocality}';
        final String subtitle =
            '${placemark.subAdministrativeArea}, ${placemark.administrativeArea}';

        addressPlacemark.setTitle = title;
        addressPlacemark.setSubtitle = subtitle;
      }

      return addressPlacemark;
    } catch (e) {
      rethrow;
    }
  }
}
