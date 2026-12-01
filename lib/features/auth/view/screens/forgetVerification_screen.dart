import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/button_custom.dart';

import '../../../../core/cubit/auth_cubit/otp_verification/otp_verification_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../widgets/pinField_custom.dart';

class forgotVerificationScreen extends StatelessWidget {
  const forgotVerificationScreen({
    super.key,
    this.phoneNumber = '+966 000 000 00',
  });

  final String phoneNumber;

  String _formattedTime(int remainingSeconds) {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OtpVerificationCubit(),
      child: Builder(
        builder: (context) =>
            BlocListener<OtpVerificationCubit, OtpVerificationState>(
              listener: (context, state) {
                if (state is OtpVerificationSuccess) {
                  context.push(AppRouter.resetPassword);
                } else if (state is OtpVerificationFailure) {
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
                  child:
                      BlocBuilder<OtpVerificationCubit, OtpVerificationState>(
                        builder: (context, state) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                mainAxisAlignment: .start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsetsDirectional.all(
                                      12,
                                    ),
                                    child: DecoratedBox(
                                      decoration: const BoxDecoration(
                                        color: AppColors.inputBackground,
                                        shape: BoxShape.circle,
                                      ),
                                      child: IconButton(
                                        onPressed: () =>
                                            Navigator.maybePop(context),
                                        icon: const Icon(
                                          Icons.arrow_back,
                                          color: AppColors.text,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(color: AppColors.border, height: 1),
                              const SizedBox(height: 15),
                              Text(
                                context.l10n.verify,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.displayBold.copyWith(
                                  color: AppColors.text,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Text(
                                  context.l10n.otpPrompt(phoneNumber),
                                  textAlign: TextAlign.center,
                                  textDirection: Directionality.of(context),
                                  style: AppTextStyles.textRegular.copyWith(
                                    color: AppColors.textLight,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                ),
                                child: Directionality(
                                  textDirection: Directionality.of(context),
                                  child: CustomPinField(
                                    onChanged: (String value) {
                                      context
                                          .read<OtpVerificationCubit>()
                                          .setOtp(value);
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 44),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _formattedTime(state.remainingSeconds),
                                    style: AppTextStyles.textMedium.copyWith(
                                      color: AppColors.text,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: AppColors.textLight,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Row(
                                textDirection: Directionality.of(context),
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    context.l10n.didNotReceiveCode,
                                    style: AppTextStyles.textMedium.copyWith(
                                      color: AppColors.inputText,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: state.remainingSeconds == 0
                                        ? () => context
                                              .read<OtpVerificationCubit>()
                                              .resend()
                                        : null,
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.secondaryGold,
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      context.l10n.resend,
                                      style: AppTextStyles.textMedium.copyWith(
                                        color: state.remainingSeconds == 0
                                            ? AppColors.secondaryGold
                                            : AppColors.inputText,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: ButtonCustom(
                                  title: context.l10n.verifyAction,
                                  onPressed: () {
                                    context
                                        .read<OtpVerificationCubit>()
                                        .verify();
                                  },
                                ),
                              ),
                              SizedBox(height: 50),
                            ],
                          );
                        },
                      ),
                ),
              ),
            ),
      ),
    );
  }
}
