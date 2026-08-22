import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:in_app_review/in_app_review.dart';

void showRatingDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const _RatingBottomSheet(),
  );
}

class _RatingBottomSheet extends StatefulWidget {
  const _RatingBottomSheet();

  @override
  State<_RatingBottomSheet> createState() => _RatingBottomSheetState();
}

class _RatingBottomSheetState extends State<_RatingBottomSheet> {
  final int _selectedStars = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.4.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              XButton(onTap: () => context.pop()),
              SizedBox(height: edge * 0.4),
              TitleText(
                text: "rating_app".tr(),
                color: mainBlueColor,
                fontSize: 16,
              ),
              SizedBox(height: edge * 0.4),
              SubTitleText(
                text: "rating_app_description".tr(),
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 0.8),


              SizedBox(height: edge * 1.4),
              GoButton(
                fun: _selectedStars == 0
                    ? () {}
                    : () async {
                        context.pop();
                        final inAppReview = InAppReview.instance;
                        if (await inAppReview.isAvailable()) {
                          await inAppReview
                              .requestReview(); // native popup for all ratings
                        }
                      },
                titleKey: "rating_on_store".tr(),
              ),
              SizedBox(height: edge),
            ],
          ),
        ),
      ),
    );
  }
}
