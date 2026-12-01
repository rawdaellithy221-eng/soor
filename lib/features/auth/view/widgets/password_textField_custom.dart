import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/styles/app_text_style.dart';

class PasswordTextField extends StatefulWidget {
  final String title;
  final String hintText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  const PasswordTextField({
    super.key,
    required this.title,
    required this.hintText,
    this.validator,
    this.controller,
  });

  @override
  State<StatefulWidget> createState() => PasswordTextFieldState();
}

class PasswordTextFieldState extends State<PasswordTextField> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: Directionality.of(context),
        child:Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              widget.title,
              style: AppTextStyles.textMedium.copyWith(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              style: AppTextStyles.textMedium.copyWith(color: AppColors.textLight),
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              controller: widget.controller,
              validator: widget.validator,
              obscureText: isObscure,
              keyboardType: TextInputType.visiblePassword,


              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: AppTextStyles.textMedium.copyWith(
                  color: AppColors.inputText,
                ),

                suffixIcon: IconButton(
                  onPressed: () {
                    isObscure = !isObscure;
                    setState(() {});
                  },
                  icon: isObscure
                      ? Icon(CupertinoIcons.eye_slash)
                      : Icon(CupertinoIcons.eye),
                  color: AppColors.text,
                ),
                filled: true,
                fillColor: AppColors.inputBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.primaryGold,
                    width: 1,
                  ),
                ),
              ),
            ),
          ],
        ) )
      ;
  }
}
