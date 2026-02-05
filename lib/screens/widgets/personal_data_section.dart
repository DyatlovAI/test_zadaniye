import 'package:flutter/material.dart';
import '../../utils/validators.dart';
import '../../utils/input_masks.dart';
import '../../widgets/registration_form_field.dart';

class PersonalDataSection extends StatelessWidget {
  const PersonalDataSection({
    super.key,
    required this.nameController,
    required this.surnameController,
    required this.middleNameController,
    required this.birthDateController,
    required this.phoneController,
    required this.emailController,
    required this.onPickDate,
    required this.enabled,
  });

  final TextEditingController nameController;
  final TextEditingController surnameController;
  final TextEditingController middleNameController;
  final TextEditingController birthDateController;
  final TextEditingController phoneController;
  final TextEditingController emailController;
  final VoidCallback onPickDate;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RegistrationFormField(
          controller: nameController,
          label: 'Имя',
          hint: 'Только буквы',
          required: true,
          validator: (v) => validateLetters(v, required: true),
          inputFormatters: [InputMasks.lettersOnly],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: surnameController,
          label: 'Фамилия',
          hint: 'Только буквы',
          required: true,
          validator: (v) => validateLetters(v, required: true),
          inputFormatters: [InputMasks.lettersOnly],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: middleNameController,
          label: 'Отчество',
          hint: 'Необязательно, только буквы',
          required: false,
          validator: validateMiddleName,
          inputFormatters: [InputMasks.lettersOnly],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationDateField(
          controller: birthDateController,
          onPickDate: onPickDate,
          validator: validateBirthDate,
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: phoneController,
          label: 'Телефон',
          hint: '+7 (999) 999-99-99',
          required: true,
          keyboardType: TextInputType.phone,
          validator: validatePhone,
          inputFormatters: [InputMasks.phone],
          enabled: enabled,
        ),
        const SizedBox(height: 14),
        RegistrationFormField(
          controller: emailController,
          label: 'E-mail',
          hint: 'Необязательно',
          required: false,
          keyboardType: TextInputType.emailAddress,
          validator: validateEmail,
          enabled: enabled,
        ),
      ],
    );
  }
}
