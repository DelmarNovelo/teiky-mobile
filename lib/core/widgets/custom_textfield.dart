import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/utils/theme_utils.dart';

class CustomTextfield extends StatefulWidget {
  final String label;
  final IconData? prefixIcon;
  final TextInputType keyboardType;
  final bool isPassword;
  final String formControlName;
  final bool isRequired;
  final String helperText;
  final Map<String, ValidationMessageFunction>? validationMessages;

  const CustomTextfield({
    super.key,
    required this.label,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    required this.formControlName,
    this.isRequired = true,
    this.helperText = '',
    this.validationMessages,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final isDark = isDarkTheme(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row(
        //   children: [
        //     Text(
        //       '${widget.label}:',
        //       style: TextStyles.bodyLargeWithColor(
        //         isDark ? Colors.white : Colors.black,
        //         fontWeight: FontWeight.bold,
        //       ),
        //     ),
        //     Text(
        //       widget.isRequired ? ' *' : '',
        //       style: TextStyle(
        //         color: Colors.redAccent,
        //         fontWeight: FontWeight.bold,
        //       ),
        //     ),
        //   ],
        // ),
        // const SizedBox(height: 4),
        ReactiveTextField(
          formControlName: widget.formControlName,
          validationMessages:
              widget.validationMessages ?? widget.validationMessages,
          obscureText: widget.isPassword && _obscureText,
          keyboardType: widget.keyboardType,
          style: TextStyles.withColor(
            TextStyles.bodyMedium,
            Theme.of(context).textTheme.bodyLarge!.color!,
          ),
          decoration: InputDecoration(
            labelText: '${widget.label}: ${widget.isRequired ? ' *' : ''}',
            labelStyle: TextStyles.bodyMediumWithColor(
              isDark ? Colors.grey[400]! : Colors.grey[600]!,
            ),
            prefixIcon: widget.prefixIcon != null
                ? Icon(
                    widget.prefixIcon,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  )
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                    icon: Icon(
                      _obscureText
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide(color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }
}
