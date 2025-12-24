import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPositionPreview extends StatefulWidget {
  const MapPositionPreview({super.key});

  @override
  State<MapPositionPreview> createState() => _MapPositionPreviewState();
}

class _MapPositionPreviewState extends State<MapPositionPreview> {
  GoogleMapController? _controller;

  void _onMapCreated(GoogleMapController controller) {
    _controller = controller;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: GoogleMap(
        mapType: MapType.normal,
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: LatLng(16.787065, -90.112815),
          zoom: 17,
        ),
        myLocationButtonEnabled: false,
        myLocationEnabled: false,
        mapToolbarEnabled: false,
        zoomControlsEnabled: false,
        zoomGesturesEnabled: false,
        scrollGesturesEnabled: false,
        markers: {
          Marker(
            markerId: MarkerId('1'),
            position: LatLng(16.787065, -90.112815),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
          ),
        },
      ),
    );
  }
}
