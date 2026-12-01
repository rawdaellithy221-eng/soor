import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/routes/app_routes.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/widgets/button_custom.dart';
import 'package:soor/features/auth/utils/auth_validators.dart';
import 'package:soor/features/auth/view/widgets/password_textField_custom.dart';

import '../../../../core/cubit/auth_cubit/register/register_cubit.dart';
import '../../../../core/widgets/logo_custom.dart';
import '../widgets/textField_custom.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RegisterState();
}

class _RegisterState extends State<RegisterScreen> {
  bool _termsAccepted = false;
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: Builder(
        builder: (context) => BlocListener<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is RegisterSuccess) {
              context.push(AppRouter.verification);
            } else if (state is RegisterFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.localizedError(state.message))),
              );
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: 24,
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
                              Text(
                                context.l10n.createAccount,
                                style: AppTextStyles.displayBold.copyWith(
                                  color: AppColors.text,
                                  fontSize: 24,
                                ),
                              ),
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
                              InputTextField(
                                title: context.l10n.emailAddress,
                                hintText: context.l10n.enterEmail,
                                inputType: TextInputType.emailAddress,
                                validator: (value) =>
                                    AuthValidators.email(value, context.l10n),
                                controller: emailController,
                              ),
                              const SizedBox(height: 16),
                              InputTextField(
                                title: context.l10n.fullName,
                                hintText: context.l10n.enterFullName,
                                inputType: TextInputType.name,
                                controller: nameController,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return context.l10n.pleaseEnterFullName;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              PasswordTextField(
                                title: context.l10n.password,
                                hintText: '**********',
                                validator: (value) => AuthValidators.password(
                                  value,
                                  context.l10n,
                                ),
                                controller: passwordController,
                              ),
                              const SizedBox(height: 16),
                              PasswordTextField(
                                controller: confirmPasswordController,
                                title: context.l10n.confirmPassword,
                                hintText: '**********',
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return context.l10n.pleaseConfirmPassword;
                                  }
                                  if (value != passwordController.text) {
                                    return context
                                        .l10n
                                        .passwordsDoNotMatchPlural;
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              Row(
                                textDirection: Directionality.of(context),
                                children: [
                                  Checkbox(
                                    value: _termsAccepted,
                                    activeColor: AppColors.primaryGold,
                                    onChanged: (value) {
                                      setState(() {
                                        _termsAccepted = value ?? false;
                                      });
                                    },
                                  ),
                                  Expanded(
                                    child: Wrap(
                                      textDirection: Directionality.of(context),
                                      children: [
                                        Text(
                                          context.l10n.agreeTermsPrefix,
                                          style: AppTextStyles.textRegular
                                              .copyWith(
                                                color: AppColors.inputText,
                                                fontSize: 13,
                                              ),
                                        ),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Text(
                                            context.l10n.privacyPolicy,
                                            style: AppTextStyles.textRegular
                                                .copyWith(
                                                  color:
                                                      AppColors.secondaryGold,
                                                  decoration:
                                                      TextDecoration.underline,
                                                  decorationColor:
                                                      AppColors.secondaryGold,
                                                  fontSize: 13,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),

                              ButtonCustom(
                                onPressed: () {
                                  if (!formKey.currentState!.validate()) {
                                    return;
                                  }
                                  if (!_termsAccepted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          context.l10n.pleaseAcceptTerms,
                                        ),
                                      ),
                                    );
                                    return;
                                  }
                                  context.read<RegisterCubit>().register(
                                    phone: phoneController.text,
                                    email: emailController.text,
                                    name: nameController.text,
                                    password: passwordController.text,
                                  );
                                },
                                title: context.l10n.registerAccount,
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
                          context.l10n.alreadyHaveAccount,
                          style: AppTextStyles.textMedium.copyWith(
                            color: AppColors.inputText,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.pop();
                          },
                          child: Text(
                            context.l10n.login,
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
    );
  }
}
