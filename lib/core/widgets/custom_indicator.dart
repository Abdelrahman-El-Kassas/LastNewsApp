// اسم الملف: custom_indicator.dart
import 'package:flutter/material.dart';

class CustomIndicator extends StatelessWidget {
  final Color? color;

  const CustomIndicator({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    // هذا الكود مسؤول فقط عن عرض دائرة التحميل
    return Center(
      child: CircularProgressIndicator(
        color: color ?? Colors.blue, // لون افتراضي أو مخصص
      ),
    );
  }
}