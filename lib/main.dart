import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/core/utils/app_themes.dart';
import 'package:teiky/features/address/presentation/pages/new_address_screen.dart';
import 'package:teiky/features/auth/presentation/pages/login_screen.dart';
import 'package:teiky/features/address/presentation/pages/pick_address_screen.dart';
import 'package:teiky/features/auth/presentation/pages/register_screen.dart';
import 'package:teiky/features/auth/presentation/pages/validate_email_phone_screen.dart';
import 'package:teiky/features/main_layout/presentation/pages/main_layout_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: MainLayoutScreen(),
      theme: AppThemes.getTheme(context),
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: AppRoutes.login, page: () => LoginScreen()),
        GetPage(
          name: AppRoutes.validateEmailPhone,
          page: () => ValidateEmailPhoneScreen(),
        ),
        GetPage(name: AppRoutes.register, page: () => RegisterScreen()),
        GetPage(name: AppRoutes.pickAddress, page: () => PickAddressScreen()),
        GetPage(name: AppRoutes.newAddress, page: () => NewAddressScreen()),
        GetPage(name: AppRoutes.mainLayout, page: () => MainLayoutScreen()),
      ],
    );
  }
}
