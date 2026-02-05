import 'package:flutter/material.dart';
import '../../utils/validators.dart';
import '../../utils/input_masks.dart';
import '../../widgets/registration_form_field.dart';

class DriverSection extends StatelessWidget {
  const DriverSection({
    super.key,
    required this.licenseController,
    required this.stsController,
    required this.carModelController,
    required this.plateController,
    required this.enabled,
  });

  final TextEditingController licenseController;
  final TextEditingController stsController;
  final TextEditingController carModelController;
  final TextEditingController plateController;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RegistrationFormField(
          controller: licenseController,
          label: 'Водительское удостоверение',
          hint: '9999 999999',
          required: true,
          keyboardType: TextInputType.number,
          validator: validateLicense,
          inputFormatters: [InputMasks.license],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: stsController,
          label: 'СТС',
          hint: '9999 999999',
          required: true,
          keyboardType: TextInputType.number,
          validator: validateSts,
          inputFormatters: [InputMasks.sts],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: carModelController,
          label: 'Марка и модель автомобиля',
          hint: 'Свободный ввод',
          required: true,
          validator: validateRequired,
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: plateController,
          label: 'Госномер',
          hint: 'А123БВ 123',
          required: true,
          validator: validatePlate,
          inputFormatters: [InputMasks.plate],
          enabled: enabled,
        ),
      ],
    );
  }
}
