import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class InputMasks {
  InputMasks._();

  static final phone = MaskTextInputFormatter(
    mask: '+7 (###) ###-##-##',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static final date = MaskTextInputFormatter(
    mask: '##.##.####',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static final license = MaskTextInputFormatter(
    mask: '#### ######',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static final sts = MaskTextInputFormatter(
    mask: '#### ######',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static final plate = MaskTextInputFormatter(
    mask: 'L###LL ###',
    filter: {
      'L': RegExp(r'[A-Za-zА-Яа-яёЁ]'),
      '#': RegExp(r'[0-9]'),
    },
    type: MaskAutoCompletionType.lazy,
  );

  static final lettersOnly = FilteringTextInputFormatter.allow(
    RegExp(r'[a-zA-Zа-яА-ЯёЁ\s]'),
  );
}
