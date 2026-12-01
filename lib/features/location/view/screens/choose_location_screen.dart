import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:soor/core/cubit/location/location_cubit.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/button_custom.dart';
import '../widgets/location_map_widget.dart';
import '../widgets/location_search_bar.dart';

class locationScreen extends StatelessWidget {
  const locationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocationCubit(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const .only(right: 20, left: 10, top: 10),
                child: LocationSearchBar(
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go(AppRouter.services);
                    }
                  },
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: Builder(
                  builder: (context) {
                    return LocationMapWidget(
                      onLocationChanged: (location) {
                        context.read<LocationCubit>().selectLocation(location);
                      },
                      isExist: true,
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsetsGeometry.only(
                  top: 9,
                  right: 7,
                  left: 7,
                  bottom: 10,
                ),
                width: .infinity,
                decoration: BoxDecoration(color: AppColors.inputBackground),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: .start,
                  children: [
                    BlocBuilder<LocationCubit, LocationState>(
                      builder: (context, state) {
                        String text = context.l10n.selectLocation;
                        if (state is LocationLoading) {
                          text = context.l10n.loading;
                        } else if (state is LocationLoaded) {
                          text = state.address;
                        } else if (state is LocationError) {
                          text = state.message;
                        } else if (state is LocationInitial &&
                            context.read<LocationCubit>().selectedLocation !=
                                null) {
                          final loc = context
                              .read<LocationCubit>()
                              .selectedLocation!;
                          text = '${loc.latitude}, ${loc.longitude}';
                        }
                        return Text(
                          text,
                          style: AppTextStyles.textMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                    Text(
                      context.l10n.locationCoordinates,
                      style: AppTextStyles.textRegular.copyWith(
                        color: AppColors.inputText,
                      ),
                    ),
                    ButtonCustom(
                      title: context.l10n.save,
                      onPressed: () {
                        context.push(AppRouter.confirmLocation);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
