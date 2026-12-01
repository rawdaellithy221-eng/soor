import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/features/auth/utils/auth_validators.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/cubit/auth_cubit/forgot_password/forgot_password_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/widgets/logo_custom.dart';
import '../../../../core/widgets/button_custom.dart';
import '../widgets/textField_custom.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ForgotPasswordCubit(),
      child: Builder(
        builder: (context) =>
            BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
              listener: (context, state) {
                if (state is ForgotPasswordSuccess) {
                  context.push(AppRouter.forgotVerification);
                } else if (state is ForgotPasswordFailure) {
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
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: .start,
                        children: [
                          Directionality(
                            textDirection: Directionality.of(context),
                            child: Padding(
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
                          ),
                        ],
                      ),

                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            14,
                            6,
                            14,
                            24,
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                logoCustom(),
                                const SizedBox(height: 12),
                                Text(
                                  context.l10n.forgotPasswordTitle,
                                  textAlign: TextAlign.center,
                                  textDirection: Directionality.of(context),
                                  style: AppTextStyles.displayBold.copyWith(
                                    color: AppColors.text,
                                    fontSize: 18,
                                  ),
                                ),
                                const SizedBox(height: 36),
                                InputTextField(
                                  title: context.l10n.phoneNumber,
                                  hintText: '000 00',
                                  validator: (value) =>
                                      AuthValidators.phone(value, context.l10n),
                                  inputType: TextInputType.phone,
                                  controller: _phoneController,
                                ),
                                const SizedBox(height: 24),
                                ButtonCustom(
                                  title: context.l10n.send,
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      context
                                          .read<ForgotPasswordCubit>()
                                          .sendCode(
                                            phone: _phoneController.text,
                                          );
                                    }
                                  },
                                ),
                              ],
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
