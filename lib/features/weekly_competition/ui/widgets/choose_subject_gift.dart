import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/gift_subject_response.dart';
import '../../logic/competition_cubit.dart';
import '../../logic/competition_status.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChooseSubjectGift extends StatefulWidget {
  const ChooseSubjectGift({required this.subjects, super.key});
  final GiftSubjectResponse subjects;
  @override
  State<ChooseSubjectGift> createState() => _ChooseSubjectGiftState();
}

class _ChooseSubjectGiftState extends State<ChooseSubjectGift> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CompetitionCubit, CompetitionStatus>(
      listener: (context, state) {
        state.whenOrNull(
          redeemSuccess: () {
            Navigator.pop(context);
            context.showSuccessToast("success".tr());
          },
          redeemError: (message) {
            context.showErrorToast(message);
          },
        );
      },
      builder: (context, state) {
        bool isLoading = state is RedeemLoading;
        return SizedBox(
      height: 0.7.sh,
      child: SingleChildScrollView(
        child: ClipRRect(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(radius * 1.5), topRight: Radius.circular(radius * 1.5)),
          child: Container(
            color: whiteColor,
            padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DragHandle(),
                SizedBox(height: edge * 0.8),
                Container(
                  decoration: BoxDecoration(color: secBlueColor, borderRadius: BorderRadius.circular(radiusInput)),
                  padding: EdgeInsets.symmetric(horizontal: edge * 0.8, vertical: edge * 0.7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 65,
                        height: 60,
                        child: Stack(
                          children: [
                            Align(alignment: .topCenter, child: SvgPicture.asset(Assets.svgsSubjectPrize, width: 55)),
                            Align(
                              alignment: .bottomCenter,
                              child: Container(
                                width: 50,
                                height: 22,
                                decoration: BoxDecoration(color: mainGreenColor, borderRadius: BorderRadius.circular(40)),
                                alignment: Alignment.center,
                                child: Row(
                                  crossAxisAlignment: .center,
                                  mainAxisAlignment: .center,
                                  children: [
                                    //todo : fix hours
                                    TitleText(
                                      text: "day_".tr(args: [widget.subjects.numberOfHours.toString()]),
                                      color: whiteColor,
                                      fontSize: 10,
                                    ),
                                    SizedBox(width: 2),
                                    SvgPicture.asset(Assets.svgsSubjectClock),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TitleText(text: "congratulation".tr(), color: mainBlueColor, fontSize: 16),
                          SizedBox(height: edge * 0.2),
                          SubTitleText(text: "got_course".tr(), color: mainBlueColor, fontSize: 16, align: TextAlign.start),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: edge * 0.9),
                TitleText(text: "choose_course".tr(), fontSize: 18, color: blue800),
                SizedBox(height: edge),
                ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: .zero,
                  itemCount: widget.subjects.subjects?.length ?? 0,
                  itemBuilder: (context, index) {
                    var subject = widget.subjects.subjects![index];
                    return PressScale(
                      onTap: isLoading ? null : () {
                        context.read<CompetitionCubit>().redeemGift(
                          choice: "subject",
                          subjectId: subject.id,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                      padding: EdgeInsets.symmetric(horizontal: edge * 0.8, vertical: edge * 0.6),
                      child: Row(
                        children: [
                          SvgPicture.network(subject.iconPath ?? "", width: 60, height: 60),
                          SizedBox(width: edge * 0.4),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleText(text: subject.name ?? "", color: subject.colorCode?.hexToColor(), fontSize: 16),
                              //todo: here need fix
                              SubTitleText(
                                text: "free_days_count".tr(args: [widget.subjects.numberOfHours.toString()]),
                                color: blue800,
                                fontSize: 16,
                              ),
                            ],
                          ),
                          Spacer(),
                          Transform.rotate(angle: !(context.locale.languageCode == "ar") ? 3.14 : 0, child: SvgPicture.asset(Assets.svgsBigArrowLeft)),
                        ],
                      ),
                    ));
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: edge / 2);
                  },
                ),
                SizedBox(height: edge * 0.5),
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 1, color: blue300)),
                    SizedBox(width: edge / 5),
                    SubTitleText(text: "or".tr(), color: blue300),
                    SizedBox(width: edge / 5),
                    Expanded(child: Divider(thickness: 1, color: blue300)),
                  ],
                ),
                SizedBox(height: edge * 0.5),
                PressScale(
                  onTap: isLoading ? null : () {
                    context.read<CompetitionCubit>().redeemGift(
                      choice: "points",
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                  padding: EdgeInsets.symmetric(horizontal: edge * 0.8, vertical: edge * 0.6),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(
                            text: "points".tr(args: [widget.subjects.points.toString()]),
                            color: mainBlueColor,
                            fontSize: 16,
                          ),
                          SizedBox(height: edge * 0.2),
                          SubTitleText(text: "get_points_instead_of_free_course".tr(), color: blue800, fontSize: 14),
                        ],
                      ),
                      Spacer(),
                      Transform.rotate(angle: !(context.locale.languageCode == "ar") ? 3.14 : 0, child: SvgPicture.asset(Assets.svgsBigArrowLeft)),
                    ],
                  ),
                )),
                SizedBox(height: edge * 2),
              ],
            ),
          ),
        ),
      ),
    );
      },
    );
  }
}

Color hexToColor(String hexColor) {
  hexColor = hexColor.replaceAll('#', '');
  if (hexColor.length == 6) {
    hexColor = 'FF$hexColor'; // Add alpha if not present
  }
  return Color(int.parse(hexColor, radix: 16));
}
