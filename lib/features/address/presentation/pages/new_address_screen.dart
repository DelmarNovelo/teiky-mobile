import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:teiky/app/app_routes.dart';
import 'package:teiky/core/utils/address_utils.dart';
import 'package:teiky/core/utils/text_styles.dart';
import 'package:teiky/core/widgets/custom_primary_button.dart';
import 'package:teiky/core/widgets/custom_textfield.dart';
import 'package:teiky/core/widgets/section_title.dart';
import 'package:teiky/features/address/data/models/address_placemark.dart';
import 'package:teiky/features/address/data/models/address_tag.dart';
import 'package:teiky/features/address/presentation/widgets/map_position_preview.dart';

class NewAddressScreen extends StatefulWidget {
  const NewAddressScreen({super.key});

  @override
  State<NewAddressScreen> createState() => _NewAddressScreenState();
}

class _NewAddressScreenState extends State<NewAddressScreen> {
  FormGroup formGroup = FormGroup({
    'address': FormControl<String>(validators: [Validators.required]),
    'tag': FormControl<String>(validators: [Validators.required]),
  });

  int selectedIndex = 0;
  AddressTagValue selectedTag = AddressTagValue.home;
  AddressPlacemark? _addressPlacemark;

  @override
  void initState() {
    super.initState();
    _loadAddress();
  }

  Future<void> _loadAddress() async {
    try {
      final result = await AddressUtils.getAddressFromCoordinates(
        16.919966,
        -89.914451,
      );

      setState(() => _addressPlacemark = result);
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: true,
      child: Scaffold(
        appBar: AppBar(title: const Text('Nueva dirección')),
        body: Container(
          // padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MapPositionPreview(),
                      const SizedBox(height: 24),
                      SectionTitle(title: 'Detalles de la dirección'),
                      const SizedBox(height: 8),
                      _addressPlacemark == null
                          ? Container()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  contentPadding: const EdgeInsets.all(0),
                                  leading: Icon(Icons.location_on_outlined),
                                  title: Text(
                                    _addressPlacemark!.getTitle,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: Theme.of(
                                        context,
                                      ).textTheme.bodyLarge!.fontSize,
                                    ),
                                  ),
                                  subtitle: Text(
                                    _addressPlacemark!.getSubtitle,
                                    style: TextStyle(
                                      fontSize: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium!.fontSize,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                      const SizedBox(height: 16),
                      ReactiveForm(
                        formGroup: formGroup,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextfield(
                              label: 'Referencia de la dirección',
                              formControlName: 'address',
                              helperText: 'Ej: Av. de la República, 123',
                            ),
                            const SizedBox(height: 32),
                            SectionTitle(
                              title: 'Nombra tu dirección',
                              subtitle:
                                  'Identifica esta dirección con facilidad la próxima vez',
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: List.generate(addressTags.length, (
                                int index,
                              ) {
                                AddressTag tag = addressTags.toList()[index];

                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: ChoiceChip(
                                    label: Text(tag.label),
                                    selected: selectedTag == tag.value,
                                    onSelected: (bool selected) {
                                      setState(() {
                                        selectedTag = tag.value;
                                      });
                                    },
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            _buildAddressTagForm(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(
                  top: 24,
                  bottom: 16,
                  left: 16,
                  right: 16,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      spreadRadius: 1,
                      blurRadius: 8,
                      offset: const Offset(0, -2), // sombra hacia arriba
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomPrimaryButton(
                        label: 'Guardar dirección',
                        onPressed: () => Get.toNamed(AppRoutes.mainLayout),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddressTagForm() {
    final AbstractControl tagControl = formGroup.control('tag');

    if (selectedTag == AddressTagValue.other) {
      tagControl.setValidators([Validators.required]);
    } else {
      tagControl.clearValidators();
    }

    tagControl.updateValueAndValidity();

    return selectedTag == AddressTagValue.other
        ? Column(
            children: [
              const SizedBox(height: 16),
              CustomTextfield(
                label: 'Nombre de la dirección',
                formControlName: 'tag',
              ),
            ],
          )
        : const SizedBox();
  }
}
