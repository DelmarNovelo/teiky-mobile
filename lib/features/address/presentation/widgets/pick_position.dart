import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/widgets/custom_primary_button.dart';

class PickPosition extends StatefulWidget {
  final VoidCallback onConfirm;
  const PickPosition({super.key, required this.onConfirm});

  @override
  State<PickPosition> createState() => _PickPositionState();
}

class _PickPositionState extends State<PickPosition> {
  GoogleMapController? _controller;
  LatLng _position = LatLng(16.7918989, -90.1225097);
  bool _isDragging = false;

  void _onMapCreated(GoogleMapController controller) {
    _controller = controller;
  }

  void _onCameraMove(CameraPosition position) {
    print('MOVIENDO');
    if (!_isDragging) {
      print('SE ESTA MOVIENDO');
      setState(() {
        print('SE ESTA MOVIENDO');
        _isDragging = true; // empieza a mover
      });
    } else {
      // print('YA SE ESTA MOVIENDO');
      // _isDragging = false;
    }
    _position = position.target;
  }

  void _onCameraIdle() {
    print('YA NO SE ESTA MOVIENDO');
    setState(() {
      _isDragging = false;
    }); // dejó de mover
  }

  static const CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(16.7918989, -90.1225097),
    zoom: 14.4746,
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Stack(
              children: [
                GoogleMap(
                  mapType: MapType.hybrid,
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: CameraPosition(
                    target: _position,
                    zoom: 17,
                  ),
                  onCameraMove: _onCameraMove,
                  onCameraIdle: _onCameraIdle,
                  myLocationButtonEnabled: true,
                  myLocationEnabled: true,
                  mapToolbarEnabled: false,
                  zoomControlsEnabled: false,
                  zoomGesturesEnabled: true,
                  rotateGesturesEnabled: false,
                ),
                // Custom pin centrado
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 35,
                    ), // ajustar si hace falta
                    child: Icon(
                      Icons.location_pin,
                      size: 60,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
                // Botón de confirmación
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Confirmar dirección',
                          style: TextStyles.h3WithColor(Colors.black),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: CustomPrimaryButton(
                            onPressed: widget.onConfirm,
                            label: 'Confirmar',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
