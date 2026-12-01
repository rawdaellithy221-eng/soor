import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/button_custom.dart';
import 'package:soor/features/auth/utils/auth_validators.dart';
import 'package:soor/features/auth/view/widgets/password_textField_custom.dart';

import '../../../../core/cubit/auth_cubit/reset_password/reset_password_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/logo_custom.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<StatefulWidget> createState() => ResetPasswordScreenState();
}

class ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final PasswordController = TextEditingController();
  final ConfirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ResetPasswordCubit(),
      child: Builder(
        builder: (context) =>
            BlocListener<ResetPasswordCubit, ResetPasswordState>(
              listener: (context, state) {
                if (state is ResetPasswordSuccess) {
                  context.go(AppRouter.passwordChanged);
                } else if (state is ResetPasswordFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.localizedError(state.message)),
                    ),
                  );
                }
              },
              child: Scaffold(
                backgroundColor: AppColors.background,
                body: SafeArea(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 60,
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                end: 12,
                              ),
                              child: DecoratedBox(
                                decoration: const BoxDecoration(
                                  color: AppColors.inputBackground,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    if (context.canPop()) {
                                      context.pop();
                                    } else {
                                      context.go(AppRouter.signin);
                                    }
                                  },
                                  icon: const Icon(
                                    Icons.arrow_back,
                                    color: AppColors.text,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
                                  PasswordTextField(
                                    title: context.l10n.password,
                                    hintText: '**********',
                                    validator: (value) =>
                                        AuthValidators.password(
                                          value,
                                          context.l10n,
                                        ),
                                    controller: PasswordController,
                                  ),
                                  const SizedBox(height: 16),
                                  PasswordTextField(
                                    controller: ConfirmPasswordController,
                                    title: context.l10n.confirmPassword,
                                    hintText: '**********',
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return context
                                            .l10n
                                            .pleaseConfirmPassword;
                                      }
                                      if (value != PasswordController.text) {
                                        return context
                                            .l10n
                                            .passwordsDoNotMatchPlural;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 24),
                                  ButtonCustom(
                                    onPressed: () {
                                      if (formKey.currentState!.validate()) {
                                        context
                                            .read<ResetPasswordCubit>()
                                            .resetPassword(
                                              password: PasswordController.text,
                                            );
                                      }
                                    },
                                    title: context.l10n.save,

                                  ),
                                ],
                              ),
                            ),
                          ),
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

Widget welcomeMsgCustom(BuildContext context) {
  return Column(
    children: [
      Text(
        context.l10n.resetPasswordTitle,
        style: AppTextStyles.displayBold.copyWith(color: AppColors.text),
      ),
    ],
  );
}
