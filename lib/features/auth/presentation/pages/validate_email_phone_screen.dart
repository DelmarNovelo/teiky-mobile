import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/core/enums/registration_type.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';
import 'package:teiky/core/widgets/custom_primary_button.dart';
import 'package:teiky/core/widgets/custom_textfield.dart';
import 'package:teiky/features/address/presentation/widgets/pick_position.dart';
import 'package:teiky/core/widgets/snack_bar.dart';

class ValidateEmailPhoneScreen extends StatefulWidget {
  const ValidateEmailPhoneScreen({super.key});

  @override
  State<ValidateEmailPhoneScreen> createState() =>
      _ValidateEmailPhoneScreenState();
}

class _ValidateEmailPhoneScreenState extends State<ValidateEmailPhoneScreen> {
  FormGroup formGroup = FormGroup({
    'email': FormControl<String>(),
    'phone': FormControl<String>(),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);
    final args = Get.arguments as Map<String, RegistrationType>;
    RegistrationType type = args['type'] as RegistrationType;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Text(
              type == RegistrationType.email
                  ? 'Registrarse con email'
                  : 'Registrarse con número de teléfono',
              style: TextStyles.h1WithColor(
                Theme.of(context).textTheme.bodyLarge!.color!,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              type == RegistrationType.email
                  ? 'Verificaremos si tu correo electrónico ya se encuentra registrado'
                  : 'Verificaremos si tu número de teléfono ya se encuentra registrado',
              style: TextStyles.bodyMediumWithColor(
                isDark ? Colors.grey[400]! : Colors.grey[600]!,
              ),
            ),
            const SizedBox(height: 80),
            ReactiveForm(formGroup: formGroup, child: _buildFormGroup(type)),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: CustomPrimaryButton(
                    label: 'Continuar',
                    onPressed: () => _validateRegistration(type),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormGroup(RegistrationType type) {
    _updateValidators(type);

    return type == RegistrationType.email
        ? CustomTextfield(
            label: 'Correo electrónico',
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            formControlName: 'email',
            validationMessages: {
              ValidationMessage.required: (_) =>
                  'Ingresa tu correo electrónico',
              ValidationMessage.email: (_) =>
                  'Ingresa un correo electrónico válido',
            },
          )
        : CustomTextfield(
            label: 'Número de teléfono',
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            formControlName: 'phone',
            validationMessages: {
              ValidationMessage.required: (_) =>
                  'Ingresa tu número de teléfono',
            },
          );
  }

  void _updateValidators(RegistrationType type) {
    AbstractControl emailControl = formGroup.control('email');
    AbstractControl phoneControl = formGroup.control('phone');

    if (type == RegistrationType.email) {
      emailControl.setValidators([Validators.required, Validators.email]);
      phoneControl.clearValidators();
    } else {
      phoneControl.setValidators([Validators.required]);
      emailControl.clearValidators();
    }
    emailControl.updateValueAndValidity();
    phoneControl.updateValueAndValidity();
  }

  void _validateRegistration(RegistrationType type) {
    if (formGroup.invalid) {
      formGroup.markAllAsTouched();
      CustomSnackbar.error('Error', 'Por favor, verifica los datos ingresados');
    } else {
      Get.offAllNamed(AppRoutes.register);
    }
  }
}
