import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../general_analytics/ui/widgets/usage_action_row.dart';
import '../../../login/data/models/login_response.dart';
import '../../../profile/ui/widgets/verify_account_container.dart';
import 'widgets/child_card_details.dart';
import 'widgets/courses_list.dart';
import 'widgets/inner_account_bottom_sheet.dart';
import 'widgets/request_separate_account_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChildDetails extends StatefulWidget {
  const ChildDetails({super.key, required this.childDetails});

  final UserDataModel childDetails;

  @override
  State<ChildDetails> createState() => _ChildDetailsState();
}

class _ChildDetailsState extends State<ChildDetails> {
  @override
  void initState() {
    super.initState();
    UserUtilities().activeChildForParent = widget.childDetails;
  }

  @override
  void dispose() {
    if (UserUtilities().loginData?.actAsChild != true) {
      UserUtilities().activeChildForParent = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserDataModel?>(
      valueListenable: UserUtilities().activeChildNotifier,
      builder: (context, currentChild, _) {
        final displayChild = currentChild ?? widget.childDetails;

        return Scaffold(
          appBar: InnerAppBar(
            title: 'child_details'.tr(),
            backGroundColor: whiteColor,
            backBt: true,
            titleColor: mode800,
            actions: [
              PressScale(
                onTap: () {
                  if (displayChild.isDependent!) {
                    showInnerAccountBottomSheet(context, displayChild);
                  } else {
                    showRequestSeparateAccountBottomSheet(context, displayChild);
                    debugPrint('is not dependent');
                  }
                },
                child: Padding(
                  padding: .all(4),
                  child: SvgPicture.asset(Assets.svgsDottedMenu, colorFilter: .mode(mode800, .srcIn)),
                ),
              ),
              SizedBox(width: 12),
            ],
          ),
          body: SingleChildScrollView(
            padding: .all(edge),
            child: Column(
              children: [
                ChildCardDetails(child: displayChild, startStudying: displayChild.isDependent!),
                UsageActionsRow(),

                 if (displayChild.isDependent == true && (displayChild.govId == null || displayChild.dirId == null || displayChild.schoolId == null))
                  Column(
                    children: [
                      SizedBox(height: edge * 0.4),
                      VerifyAccountContainer(isChild: true, userData: displayChild),
                      SizedBox(height: edge * 0.4),
                    ],
                  ),
                CoursesList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
