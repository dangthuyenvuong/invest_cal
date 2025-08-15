
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

final NumberFormat _formatter = NumberFormat("#,##0.00", "vi_VN");

// final formatter = NumberFormat('#,##0.00', 'en_US');
TextEditingValue formatMoney(double value) {
  // String text = value.replaceAll(RegExp(r'[^0-9]'), '');
  // if (text.isEmpty) {
  //   return TextEditingValue(text: '');
  // }

  String formatted = _formatter.format(value);

  // Giữ nguyên vị trí con trỏ khi gõ
  return TextEditingValue(
    text: formatted,
    selection: TextSelection.collapsed(offset: formatted.length),
  );
}

