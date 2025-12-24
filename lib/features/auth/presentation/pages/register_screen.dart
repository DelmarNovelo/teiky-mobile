import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/core/widgets/custom_primary_button.dart';
import 'package:teiky/core/widgets/custom_textfield.dart';
import 'package:teiky/core/widgets/snack_bar.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  FormGroup formGroup = FormGroup({
    'firstName': FormControl<String>(validators: [Validators.required]),
    'lastName': FormControl<String>(validators: [Validators.required]),
    'password': FormControl<String>(validators: [Validators.required]),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Text(
              'Completa tu perfil',
              style: TextStyles.h1WithColor(
                isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ya casi estás listo para comenzar a usar Teiky',
              style: TextStyles.bodyLargeWithColor(
                Theme.of(context).textTheme.bodyLarge!.color!,
              ),
            ),
            const SizedBox(height: 80),
            ReactiveForm(
              formGroup: formGroup,
              child: Column(
                children: [
                  CustomTextfield(
                    label: 'Nombre',
                    prefixIcon: Icons.person_outline,
                    formControlName: 'firstName',
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Ingresa tu nombre',
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextfield(
                    label: 'Apellido',
                    prefixIcon: Icons.person_outline,
                    formControlName: 'lastName',
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Ingresa tu apellido',
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextfield(
                    label: 'Contraseña',
                    prefixIcon: Icons.lock_outline,
                    formControlName: 'password',
                    isPassword: true,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Ingresa tu contraseña',
                    },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Al completar el registro, aceptas los términos y condiciones',
                    style: TextStyles.bodyMediumWithColor(
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: CustomPrimaryButton(
                      label: 'Completar registro',
                      onPressed: () => _submitRegistration(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submitRegistration() {
    if (formGroup.invalid) {
      formGroup.markAllAsTouched();
      CustomSnackbar.error('Error', 'Por favor, verifica los datos ingresados');
      return;
    }

    Get.offAllNamed(AppRoutes.pickAddress);
  }
}
