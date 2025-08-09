import 'package:blog_app/core/theme/app_palette.dart'; // <<< AppPallete'i import et!
import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        // Yükleme göstergesinin rengini burada ayarlıyoruz
        color: AppPallete.gradient3, // <<< BU SATIRI EKLEDİK/GÜNCELLEDİK
      ),
    );
  }
}
