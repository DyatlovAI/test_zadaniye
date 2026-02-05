import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/input_masks.dart';

class RegistrationFormField extends StatelessWidget {
  const RegistrationFormField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.required,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final bool required;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: required ? '$label *' : label,
        hintText: hint,
      ),
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      enabled: enabled,
    );
  }
}

class RegistrationDateField extends StatelessWidget {
  const RegistrationDateField({
    super.key,
    required this.controller,
    required this.onPickDate,
    required this.validator,
    this.enabled = true,
  });

  final TextEditingController controller;
  final VoidCallback onPickDate;
  final String? Function(String?)? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'Дата рождения *',
        hintText: 'ДД.ММ.ГГГГ',
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_today_rounded),
          onPressed: enabled ? onPickDate : null,
        ),
      ),
      inputFormatters: [InputMasks.date],
      validator: validator,
      enabled: enabled,
    );
  }
}
