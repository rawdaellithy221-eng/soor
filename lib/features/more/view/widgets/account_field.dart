import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class AccountField extends StatelessWidget {
  const AccountField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.obscureText = false,
    this.keyboardType,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Row(
        mainAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              label,
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.textLight,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      Container(
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.inputBackground,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          mainAxisAlignment: .start,
          children: [
            Expanded(
              child: TextFormField(
                initialValue: value,
                key: ValueKey(Localizations.localeOf(context).languageCode),
                onChanged: onChanged,
                obscureText: obscureText,
                keyboardType: keyboardType,
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.inputText,
                  fontSize: 11,
                ),
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 9),
                  border: InputBorder.none,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 9),
              child: Icon(Icons.edit, color: AppColors.text, size: 15),
            ),
          ],
        ),
      ),
    ],
  );
}
