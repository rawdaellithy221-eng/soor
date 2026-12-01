import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/cubit/language/language_cubit.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/button_custom.dart';
import 'package:soor/features/auth/utils/auth_validators.dart';
import 'package:soor/features/auth/view/widgets/password_textField_custom.dart';

import '../../../../core/cubit/auth_cubit/signIn/sign_in_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/logo_custom.dart';
import '../widgets/textField_custom.dart';

class SignInScreen extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();
  final PasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignInCubit(),
      child: Builder(
        builder: (context) => BlocListener<SignInCubit, SignInState>(
          listener: (context, state) {
            if (state is SignInSuccess) {
              context.go(AppRouter.home);
            } else if (state is SignInFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.localizedError(state.message))),
              );
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: AppColors.headerBackground,
              title: _customAppBar(
                context,
                onPressed: () {
                  context.go(AppRouter.home);
                },
              ),
            ),
            body: SafeArea(
              child: Directionality(
                textDirection: Directionality.of(context),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                            right: 12,
                            left: 12,
                            bottom: 6,
                          ),
                          child: Form(
                            key: formKey,
                            child: Column(
                              children: [
                                logoCustom(),
                                const SizedBox(height: 24),
                                welcomeMsgCustom(context),
                                const SizedBox(height: 24),
                                InputTextField(
                                  title: context.l10n.phoneNumber,
                                  hintText: '+966 000 000 00',
                                  inputType: TextInputType.phone,
                                  validator: (value) =>
                                      AuthValidators.phone(value, context.l10n),
                                  controller: phoneController,
                                ),
                                const SizedBox(height: 16),
                                PasswordTextField(
                                  title: context.l10n.password,
                                  hintText: '**********',
                                  validator: (value) => AuthValidators.password(
                                    value,
                                    context.l10n,
                                  ),
                                  controller: PasswordController,
                                ),
                                const SizedBox(height: 24),
                                GestureDetector(
                                  onTap: () {
                                    context.push(AppRouter.forgotPassword);
                                  },
                                  child: Text(
                                    context.l10n.forgotPasswordQuestion,
                                    style: AppTextStyles.textMedium.copyWith(
                                      color: AppColors.secondaryGold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ButtonCustom(
                                  onPressed: () {
                                    if (formKey.currentState!.validate()) {
                                      context.read<SignInCubit>().signIn(
                                        phone: phoneController.text,
                                        password: PasswordController.text,
                                      );
                                    }
                                  },
                                  title: context.l10n.signIn,
                                  iconData: Icons.chevron_right,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        textDirection: Directionality.of(context),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            context.l10n.dontHaveAccount,
                            style: AppTextStyles.textMedium.copyWith(
                              color: AppColors.inputText,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => context.push(AppRouter.register),
                            child: Text(
                              context.l10n.newAccount,
                              style: AppTextStyles.textMedium.copyWith(
                                color: AppColors.primaryGold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _customAppBar(BuildContext context, {void Function()? onPressed}) {
  return Container(
    height: 64,
    color: AppColors.headerBackground,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AppColors.inputBackground,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: onPressed,
            icon: const Icon(Icons.close, color: AppColors.text),
          ),
        ),
        InkWell(
          onTap: () => context.read<LanguageCubit>().toggleLanguage(),
          child: Row(
            children: [
              const Icon(
                Icons.language,
                color: AppColors.secondaryGold,
                size: 18.33,
              ),
              const SizedBox(width: 8),
              Text(
                context.read<LanguageCubit>().state.locale.languageCode == 'ar'
                    ? context.l10n.english
                    : context.l10n.arabic,
                style: AppTextStyles.textRegular.copyWith(
                  color: AppColors.secondaryGold,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget welcomeMsgCustom(BuildContext context) {
  return Column(
    children: [
      Text(
        context.l10n.welcomeBack,
        style: AppTextStyles.displayBold.copyWith(color: AppColors.text),
      ),
      const SizedBox(height: 8),
      Text(
        context.l10n.signInSubtitle,
        style: AppTextStyles.textMedium.copyWith(color: AppColors.textLight),
        textAlign: TextAlign.center,
      ),
    ],
  );
}
