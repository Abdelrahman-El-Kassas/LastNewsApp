import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
  // 1. تعريف المتغيرات التي نحتاجها (الرسالة ودالة إعادة المحاولة)
  final String errorMessage;
  final VoidCallback onTryAgain;

  const CustomErrorWidget({
    super.key,
    required this.errorMessage,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    // 2. يجب أن يكون الـ return داخل دالة build
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 60, color: Colors.grey),
          const SizedBox(height: 10), // مسافة جمالية
          Text(
            errorMessage, // استخدام المتغير الممرر
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: onTryAgain, // استدعاء الدالة الممررة
            child: const Text("Try again"),
          ),
        ],
      ),
    );
  }
}