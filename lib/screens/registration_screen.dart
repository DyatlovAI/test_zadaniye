import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import '../widgets/accordion_block.dart';
import 'widgets/personal_data_section.dart';
import 'widgets/driver_section.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  bool _personalExpanded = true;
  bool _driverExpanded = true;
  bool _isSubmitting = false;

  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _middleNameController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _licenseController = TextEditingController();
  final _stsController = TextEditingController();
  final _carModelController = TextEditingController();
  final _plateController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _middleNameController.dispose();
    _birthDateController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _licenseController.dispose();
    _stsController.dispose();
    _carModelController.dispose();
    _plateController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final initial = parseDate(_birthDateController.text) ?? DateTime(2000);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('ru'),
    );
    if (picked != null && mounted) {
      _birthDateController.text = formatDate(picked);
    }
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;
    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Данные успешно сохранены'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width > 600 ? 24.0 : 16.0;

    return Scaffold(
      backgroundColor: AppColors.surfaceVariant,
      appBar: AppBar(
        title: const Text('Регистрация'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: ListView(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(
                horizontalPadding + padding.left,
                padding.top + 16,
                horizontalPadding + padding.right,
                padding.bottom + 16,
              ),
              children: [
                AccordionBlock(
                  title: 'Личные данные',
                  expanded: _personalExpanded,
                  onTap: () =>
                      setState(() => _personalExpanded = !_personalExpanded),
                  child: PersonalDataSection(
                    nameController: _nameController,
                    surnameController: _surnameController,
                    middleNameController: _middleNameController,
                    birthDateController: _birthDateController,
                    phoneController: _phoneController,
                    emailController: _emailController,
                    onPickDate: _pickDate,
                    enabled: !_isSubmitting,
                  ),
                ),
                const SizedBox(height: 16),
                AccordionBlock(
                  title: 'Водитель',
                  expanded: _driverExpanded,
                  onTap: () =>
                      setState(() => _driverExpanded = !_driverExpanded),
                  child: DriverSection(
                    licenseController: _licenseController,
                    stsController: _stsController,
                    carModelController: _carModelController,
                    plateController: _plateController,
                    enabled: !_isSubmitting,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Отправить'),
                  ),
                ),
                SizedBox(height: padding.bottom),
              ],
            ),
          ),
          if (_isSubmitting)
            Container(
              color: Colors.black26,
              child: Center(
                child: Card(
                  margin: const EdgeInsets.all(32),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          'Отправка...',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
