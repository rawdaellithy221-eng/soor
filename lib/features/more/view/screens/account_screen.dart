import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:soor/core/cubit/more/more_cubit.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/theme/colors/app_colors.dart';

import '../widgets/account_field.dart';
import '../widgets/more_app_bar.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: BlocBuilder<MoreCubit, MoreState>(
        builder: (context, state) => Directionality(
          textDirection: Directionality.of(context),
          child: Column(
            children: [
              MoreAppBar(title: context.l10n.account, showBack: true),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
                  children: [
                    AccountField(
                      label: context.l10n.phoneNumber,
                      value: state.phone == '+966 000 000 00'
                          ? context.l10n.accountPhone
                          : state.phone,
                      keyboardType: TextInputType.phone,
                      onChanged: (value) => context
                          .read<MoreCubit>()
                          .updateAccountField('phone', value),
                    ),
                    const SizedBox(height: 10),
                    AccountField(
                      label: context.l10n.email,
                      value: state.email == 'info@gmail.com'
                          ? context.l10n.accountEmail
                          : state.email,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (value) => context
                          .read<MoreCubit>()
                          .updateAccountField('email', value),
                    ),
                    const SizedBox(height: 10),
                    AccountField(
                      label: context.l10n.fullName,
                      value: state.name == 'احمد على'
                          ? context.l10n.accountName
                          : state.name,
                      onChanged: (value) => context
                          .read<MoreCubit>()
                          .updateAccountField('name', value),
                    ),
                    const SizedBox(height: 10),
                    AccountField(
                      label: context.l10n.password,
                      value: state.password,
                      obscureText: true,
                      onChanged: (value) => context
                          .read<MoreCubit>()
                          .updateAccountField('password', value),
                    ),
                    const SizedBox(height: 10),
                    AccountField(
                      label: context.l10n.confirmPassword,
                      value: state.confirmPassword,
                      obscureText: true,
                      onChanged: (value) => context
                          .read<MoreCubit>()
                          .updateAccountField('confirmPassword', value),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
