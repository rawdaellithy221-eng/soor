import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/material.dart';
import 'package:soor/features/location/view/screens/choose_location_screen.dart';

import 'location_map_widget.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/styles/app_text_style.dart';
import '../../../../core/localization/localization_context.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsetsGeometry.all(5),
    height: 200,
    decoration: BoxDecoration(
      color: AppColors.inputBackground,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: .end,
      children: [
        Expanded(child: LocationMapWidget(isExist: false)),
        Row(
          mainAxisAlignment: .start,
          children: [
            Text(
              context.l10n.riyadh,
              style: AppTextStyles.textRegular.copyWith(color: AppColors.text),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {},
              child: Row(
                mainAxisAlignment: .start,
                children: [
                  Icon(Icons.edit),
                  SizedBox(width: 5),
                  Text(
                    context.l10n.locationEdit,
                    style: AppTextStyles.textRegular.copyWith(
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
