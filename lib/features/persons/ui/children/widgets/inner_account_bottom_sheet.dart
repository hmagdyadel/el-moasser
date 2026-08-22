import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../generated/assets.dart';
import '../../../../login/data/models/login_response.dart';
import 'delete_account_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showInnerAccountBottomSheet(BuildContext context, UserDataModel childDetails) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _InnerAccountBottomSheet(childDetails: childDetails),
  );
}

class _InnerAccountBottomSheet extends StatefulWidget {
  const _InnerAccountBottomSheet({required this.childDetails});

  final UserDataModel childDetails;

  @override
  State<_InnerAccountBottomSheet> createState() => _InnerAccountBottomSheetState();
}

class _InnerAccountBottomSheetState extends State<_InnerAccountBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DragHandle(),
              SizedBox(height: edge * 0.4),

              PressScale(
                onTap: () {
                  context.pop();
                  context.pushNamed(Routes.editChildInfoScreen);
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    children: [
                      SvgPicture.asset(Assets.svgsPen, colorFilter: .mode(blue600, .srcIn)),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(text: "edit_child_data".tr(), align: TextAlign.start),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 0.4),
              PressScale(
                onTap: () {
                  context.pop();
                  context.pushNamed(Routes.separateChildAccountScreen,arguments: widget.childDetails);
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsInnerAccountSeparation),
                          SizedBox(width: edge * 0.5),
                          SubTitleText(text: "unlink_child_account".tr(), align: TextAlign.start),
                        ],
                      ),
                      SubTitleText(
                        text: "child_must_have_phone".tr(),
                        align: TextAlign.start,
                        fontSize: 13,
                        color: mainBlueColor,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 0.4),
              PressScale(
                onTap: () {
                  context.pop();
                  showDeleteAccountBottomSheet(context, widget.childDetails);
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    children: [
                      SvgPicture.asset(Assets.svgsDeleteIcon),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(
                        text: "delete_child_account".tr(),
                        align: TextAlign.start,
                        color: mainRedColor,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 1.2),
            ],
          ),
        ),
      ),
    );
  }
}
