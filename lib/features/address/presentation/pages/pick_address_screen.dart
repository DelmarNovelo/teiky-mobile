import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/features/address/presentation/widgets/pick_position.dart';

class PickAddressScreen extends StatefulWidget {
  const PickAddressScreen({super.key});

  @override
  State<PickAddressScreen> createState() => _PickAddressScreenState();
}

class _PickAddressScreenState extends State<PickAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selecciona una dirección')),
      body: PickPosition(onConfirm: () => Get.toNamed(AppRoutes.newAddress)),
    );
  }
}
