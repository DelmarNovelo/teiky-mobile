import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/core/enums/registration_type.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/core/widgets/custom_primary_button.dart';
import 'package:teiky/core/widgets/custom_text_button.dart';
import 'package:teiky/core/widgets/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FormGroup form = FormGroup({
    'email': FormControl<String>(validators: [Validators.required]),
    'password': FormControl<String>(validators: [Validators.required]),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ReactiveForm(
          formGroup: form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Iniciar sesión',
                style: TextStyles.h1WithColor(Colors.black),
              ),
              const SizedBox(height: 8),
              Text(
                'Inicia sesión para continuar',
                style: TextStyles.withColor(TextStyles.bodyLarge, Colors.black),
              ),
              const SizedBox(height: 40),
              CustomTextfield(
                label: 'Usuario',
                prefixIcon: Icons.person_outline,
                formControlName: 'email',
                validationMessages: {
                  ValidationMessage.required: (_) => 'Email requerido',
                },
              ),
              const SizedBox(height: 16),
              CustomTextfield(
                label: 'Contrasena',
                prefixIcon: Icons.password_outlined,
                formControlName: 'password',
                isPassword: true,
                validationMessages: {
                  ValidationMessage.required: (_) => 'Contraseña requerida',
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: CustomPrimaryButton(
                  onPressed: () => _onSubmitted(),
                  label: 'Iniciar sesión',
                ),
              ),
              // const SizedBox(height: 40),
              // SizedBox(
              //   width: double.infinity,
              //   child: Text(
              //     'Ó',
              //     textAlign: TextAlign.center,
              //     style: TextStyles.withColor(
              //       TextStyles.bodySmall,
              //       Colors.black,
              //     ),
              //   ),
              // ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '¿No tienes una cuenta?',
                    style: TextStyles.bodyMediumWithColor(
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _registerOptions(context, isDark),
                    child: Text(
                      'Registrarse',
                      style: TextStyles.buttonMediumWithColor(
                        Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSubmitted() {
    if (form.valid) {
      print(form.value);
    } else {
      print('INVALID');
      form.markAllAsTouched();
      return;
    }
  }

  void _registerOptions(BuildContext context, bool isDark) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        height: 260,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Text(
              'Elije el método de registro',
              style: TextStyles.h3WithColor(
                isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            CustomTextButton(
              onPressed: () => Get.toNamed(
                AppRoutes.validateEmailPhone,
                arguments: {'type': RegistrationType.email},
              ),
              label: 'Registrarse con correo electrónico',
            ),
            const SizedBox(height: 8),
            CustomTextButton(
              onPressed: () => Get.toNamed(
                AppRoutes.validateEmailPhone,
                arguments: {'type': RegistrationType.phone},
              ),
              label: 'Registrarse con número de teléfono',
            ),
          ],
        ),
      ),
    );
  }
}
