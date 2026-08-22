import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/profile_cubit.dart';
import '../../logic/profile_state.dart';
import '../../../login/data/models/login_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class VerifyAccountContainer extends StatelessWidget {
  const VerifyAccountContainer({super.key, this.isChild = false, this.userData});

  final bool isChild;
  final UserDataModel? userData;

  @override
  Widget build(BuildContext context) {

    if (userData != null) {
      return _buildCompletionWidget(context, _buildCompletion(userData));
    }
    // Use BlocSelector to only rebuild when profile completion data changes
    return BlocSelector<ProfileCubit, ProfileState, _ProfileCompletion>(
      selector: (state) => state.maybeWhen(
        idle: (userData, _) => _buildCompletion(userData),
        orElse: () => _buildCompletion(UserUtilities().userDataForActiveAccount),
      ),
      builder: (context, completion) {
        return _buildCompletionWidget(context, completion);
      },
    );
  }

  Widget _buildCompletionWidget(BuildContext context, _ProfileCompletion completion) {
    final total = completion.completed + completion.remaining;
    final progress = total > 0 ? completion.completed / total : 0.0;

    return PressScale(
      onTap: () async {
        await context.pushNamed(
          Routes.completeAccountSettingsScreen,
          arguments: isChild,
        );

        // Refresh all data when returning
        if (context.mounted) {
          context.read<ProfileCubit>().refreshAll(callProfile: true);
        }
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: secBlueColor,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(
                    text: "complete_your_information_now".tr(),
                    color: mainBlueColor,
                    fontSize: 16,
                  ),
                  SizedBox(height: edge * 0.25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Flexible(
                        child: SubTitleText(
                          text: "complete_your_data".tr(),
                          color: mainBlueColor,
                          align: TextAlign.start,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: edge * 0.15),
                      SvgPicture.asset(Assets.svgsVerified),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 45.w,
              height: 45.w,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 50.w,
                    height: 50.w,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 4,
                      backgroundColor: blue200,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        mainBlueColor,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(
                        text: "${completion.completed}",
                        color: blue900,
                        fontSize: 20,
                      ),
                      TitleText(
                        text: "/$total",
                        color: blue900,
                        fontSize: 14,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  _ProfileCompletion _buildCompletion(UserDataModel? userData) {
    int completedFields = 0;
    if (userData?.govId != null) completedFields++;
    if (userData?.dirId != null) completedFields++;
    if (userData?.schoolId != null) completedFields++;
    if (!isChild && userData?.isPhoneVerified == true) completedFields++;

    final totalFields = isChild ? 3 : 4;
    return _ProfileCompletion(
      completed: completedFields * 5,
      remaining: (totalFields - completedFields) * 5,
    );
  }
}

// Helper class to hold profile completion data
class _ProfileCompletion {
  final int completed;
  final int remaining;

  _ProfileCompletion({required this.completed, required this.remaining});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _ProfileCompletion &&
          runtimeType == other.runtimeType &&
          completed == other.completed &&
          remaining == other.remaining;

  @override
  int get hashCode => completed.hashCode ^ remaining.hashCode;
}
