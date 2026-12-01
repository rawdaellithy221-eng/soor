import 'package:flutter/material.dart';

import '../../../../core/theme/colors/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hint;

  const CustomTextField({super.key, required this.hint});

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: Color(0xFF2E2E2E), width: 1),
    );

    return Directionality(
      textDirection: Directionality.of(context),

      child: TextFormField(
        style: const TextStyle(
          height: 0.5,
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: AppColors.inputText,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          filled: true,
          fillColor: AppColors.inputBackground,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          enabledBorder: border,
          focusedBorder: border,
        ),
      ),
    );
  }
}
