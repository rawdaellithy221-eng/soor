import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/cubit/addDetails/add_details_cubit.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/button_custom.dart';
import '../widgets/add_details_app_bar.dart';
import '../widgets/add_details_components.dart';

class AddDetailsScreen extends StatelessWidget {
  const AddDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddDetailsCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              AddDetailsAppBar(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRouter.confirmLocation);
                  }
                },
                title: context.l10n.addDetails,
              ),
              Expanded(
                child: BlocBuilder<AddDetailsCubit, AddDetailsState>(
                  builder: (context, state) {
                    final cubit = context.read<AddDetailsCubit>();
                    return Column(
                      crossAxisAlignment: .start,
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(10, 9, 10, 8),
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                DetailsPanel(
                                  title: context.l10n.bookingDetails,
                                  children: [
                                    BookingDateField(
                                      value: state.startDateTime,
                                      onSelected: cubit.setStartDateTime,
                                    ),
                                  ],
                                ),
                                DetailsPanel(
                                  title: context.l10n.durationAndQuantity,
                                  children: [
                                    QuantityCounter(
                                      title: context.l10n.requestedWorkers,
                                      value: state.workerCount,
                                      onChanged: cubit.changeWorkerCount,
                                    ),
                                    const SizedBox(height: 7),
                                    QuantityCounter(
                                      title: context.l10n.serviceDurationHours,
                                      subtitle: context.l10n.minimumThreeHours,
                                      value: state.durationHours,
                                      onChanged: cubit.changeDuration,
                                    ),
                                  ],
                                ),
                                DetailsPanel(
                                  title: context.l10n.additionalDetails,
                                  children: [
                                    OptionSelector(
                                      label: context.l10n.serviceType,
                                      options: [
                                        context.l10n.plumber,
                                        context.l10n.fullSet,
                                        context.l10n.alcohol,
                                      ],
                                      selected: _serviceLabel(
                                        context,
                                        state.serviceType,
                                      ),
                                      onSelected: (value) =>
                                          cubit.selectServiceType(
                                            _serviceValue(context, value),
                                          ),
                                    ),
                                    const SizedBox(height: 7),
                                    OptionSelector(
                                      label: context.l10n.requiredLanguage,
                                      options: [
                                        context.l10n.arabicLanguage,
                                        context.l10n.languageEnglishOption,
                                      ],
                                      selected: state.language == 'عربي'
                                          ? context.l10n.arabicLanguage
                                          : context.l10n.languageEnglishOption,
                                      onSelected: (value) =>
                                          cubit.selectLanguage(
                                            value == context.l10n.arabicLanguage
                                                ? 'عربي'
                                                : 'english',
                                          ),
                                    ),
                                    const SizedBox(height: 7),
                                    OptionSelector(
                                      label: context.l10n.coordinatorQuestion,
                                      options: [
                                        context.l10n.yes,
                                        context.l10n.no,
                                      ],
                                      selected: state.hasCoordinator
                                          ? context.l10n.yes
                                          : context.l10n.no,
                                      onSelected: (value) =>
                                          cubit.setCoordinator(
                                            value == context.l10n.yes,
                                          ),
                                    ),
                                  ],
                                ),
                                AdditionalNotesField(
                                  value: state.notes,
                                  onChanged: cubit.setNotes,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(10, 0, 10, 10),
                          child: ButtonCustom(
                            title: context.l10n.bookOrderPrice,
                            onPressed: () {
                              context.push(AppRouter.checkOut);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _serviceLabel(BuildContext context, String value) => switch (value) {
  'سباك' => context.l10n.plumber,
  'فول سوست' => context.l10n.fullSet,
  _ => context.l10n.alcohol,
};

String _serviceValue(BuildContext context, String value) {
  if (value == context.l10n.plumber) return 'سباك';
  if (value == context.l10n.fullSet) return 'فول سوست';
  return 'كحول';
}
