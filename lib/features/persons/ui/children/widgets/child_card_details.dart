import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helpers/time_helper.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/constants/app_enums.dart';
import '../../../../persons/logic/persons_cubit.dart';
import 'activate_child_account_bottom_sheet.dart';

class ChildCardDetails extends StatelessWidget {
  const ChildCardDetails({
    super.key,
    required this.child,
    this.startStudying = false,
    this.innerWidget = true,
  });

  final UserDataModel child;
  final bool startStudying;
  final bool innerWidget;

  int _getRemainingDeletionDays(String? deletionGracePeriodEndDate) {
    if (deletionGracePeriodEndDate == null) return 0;
    final endDate = DateTime.tryParse(deletionGracePeriodEndDate);
    if (endDate == null) return 0;
    final remaining = endDate.difference(DateTime.now()).inDays;
    return remaining < 0 ? 0 : remaining;
  }

  @override
  Widget build(BuildContext context) {
    //child.lastActiveTime="2026-05-19T10:30:00";
    final lastSeen = TimeHelper.getTimeAgoParts(TimeHelper.stringToDateTime(child.lastActiveTime));
    final lastSeenPrefix = lastSeen.value == null ? "never_studied".tr() : lastSeen.prefix;
    return InkWell(
      onTap: () async {
        final isDeleted = child.isPendingDeletion ?? false;
        final isDependent = child.isDependent ?? true;

        if (!innerWidget && (!isDeleted || !isDependent)) {
          await context.pushNamed(Routes.childDetails, arguments: child);
          if (context.mounted) {
            if (UserUtilities().loginData?.actAsChild != true) {
              UserUtilities().activeChildForParent = null;
            }
            context.read<PersonsCubit>().getLinkedUsers();
          }
        } else if (!innerWidget && isDeleted && isDependent) {
          showActivateChildAccountBottomSheet(context, child);
        }
      },
      child: Container(
        padding: .all(edge / 1.5),
        //margin: .only(bottom: edge),
        decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
        child: Column(
          children: [
            Row(
              children: [
                Material(
                  shape: const CircleBorder(),
                  color: mainBlueColor, // BORDER COLOR
                  child: Padding(
                    padding: const EdgeInsets.all(2), // BORDER WIDTH
                    child: ClipOval(
                      child: SizedBox(
                        width: 50,
                        height: 50,
                        child: profileImageWidget(
                          child.profileImage ?? "",
                          isMale: child.gender == GenderTypeEnum.male.name,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: edge / 2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Expanded(
                            child: TitleText(
                              text: UserUtilities.formatName(
                                child.firstName,
                                child.lastName,
                                fullName: child.fullName,
                              ),
                              fontSize: 16,
                              color: mainBlueColor,
                              overflow: TextOverflow.ellipsis,
                              align: TextAlign.start
                              ,
                            ),
                          ),
                          SizedBox(width: edge * 0.4),
                          if (!innerWidget && (child.isPendingDeletion ?? false))
                            Container(
                              padding: .symmetric(horizontal: edge * 0.5, vertical: edge * 0.2),
                              decoration: BoxDecoration(
                                color: blue100,
                                borderRadius: .circular(radiusInput * 2.2),
                              ),
                              child: SubTitleText(
                                text: "inactive".tr(args: [_getRemainingDeletionDays(child.deletionGracePeriodEndDate).toString()]),
                                fontSize: 12,
                                color: blue400,
                              ),
                            ),

                        ],
                      ),
                      SizedBox(height: 4),
                      SubTitleText(
                        text: child.grade?.descriptions?.getNameByContext(context) ?? "",
                        fontSize: 14,
                        color: blue800,
                      ),
                    ],
                  ),
                ),
                if (startStudying)
                  InkWell(
                    onTap: () async {
                      await UserUtilities().setActAsChild(true);
                      debugPrint(UserUtilities().activeChildForParent?.toJson().toString());
                      if (!context.mounted) return;
                      context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
                    },
                    child: Container(
                      alignment: .center,
                      padding: .symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(color: mainBlueColor, borderRadius: .circular(10)),
                      child: Row(
                        children: [
                          SubTitleText(
                            text: "start_studying".tr(),
                            color: Colors.white,
                            fontSize: 14,
                            align: .start,
                            fontWeight: .w700,
                          ),
                          SizedBox(width: 8),
                          Transform.rotate(
                            angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                            child: SvgPicture.asset(
                              Assets.svgsBigArrowLeft,
                              colorFilter: .mode(whiteColor, .srcIn),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (!innerWidget && !(child.isPendingDeletion ?? false))
                  Transform.rotate(
                    angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                    child: SvgPicture.asset(Assets.svgsBigArrowLeft),
                  ),
              ],
            ),
            SizedBox(height: 8),
            Divider(color: blue100),
            SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: IntrinsicWidth(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: .all(8),
                        decoration: BoxDecoration(color: secBlueColor, borderRadius: .circular(10)),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            SubTitleText(text: "study_minutes".tr(), color: blue600, fontSize: 14),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                TitleText(
                                  text: TimeHelper.getDurationParts(
                                    child.totalInteractionDuration ?? 0,
                                  ).value.toString(),
                                  color: mainBlueColor,
                                  fontSize: 24,
                                ),
                                SizedBox(width: 8),
                                SubTitleText(
                                  text: TimeHelper.getDurationParts(
                                    child.totalInteractionDuration ?? 0,
                                  ).unit.toString(),
                                  color: mainBlueColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: .all(8),
                        decoration: BoxDecoration(color: secOrangeColor, borderRadius: .circular(10)),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            SubTitleText(text: "last_seen".tr(), color: blue600, fontSize: 14),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                if (lastSeen.value != null) ...[
                                  SubTitleText(text: lastSeenPrefix, color: mainOrangeColor),
                                  const SizedBox(width: 4),
                                  TitleText(text: lastSeen.value.toString(), color: mainOrangeColor, fontSize: 24),
                                  const SizedBox(width: 4),
                                  SubTitleText(text: lastSeen.unit, color: mainOrangeColor),
                                ] else
                                  SubTitleText(text: lastSeenPrefix, color: mainOrangeColor),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
