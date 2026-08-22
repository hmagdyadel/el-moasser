import 'dart:math';

import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';

import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'empty_complaints.dart';

class ComplaintsList extends StatelessWidget {
  const ComplaintsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(edge),
      child:Random.secure().nextInt(10)%2==0?EmptyComplaints():
      Column(
        children: [
          Expanded(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: 15,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: edge, vertical: 0.5 * edge),
                  decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TitleText(
                            text: "22,سبتمر 2024",
                            fontSize: 16,
                            color: blue800,
                          ),
                          index%2==0?
                          SolvedWidget():
                          WaitingWidget()
                        ],
                      ),
                      SizedBox(
                        height: heightEdge * 0.5,
                      ),
                      SubTitleText(
                        text: "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد ....",
                        maxLines: 3,
                        align: TextAlign.start,
                      )
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: edge * 0.5,
                );
              },
            ),
          ),
          SizedBox(height: heightEdge,),
          GoButton(fun: (){}, titleKey: "upload_complaints".tr(),btColor: secBlueColor,textColor: mainBlueColor,),

        ],
      ),
    );
  }
}
class WaitingWidget extends StatelessWidget {
  const WaitingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: edge * 0.8, vertical: edge * 0.25),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: secOrangeColor, borderRadius: BorderRadius.circular(50)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.access_time_filled,
            color: mainOrangeColor,
          ),
          SizedBox(
            width: 4,
          ),
          SubTitleText(
            text: "قيد الإنتظار",
            color: mainOrangeColor,
            fontSize: 14,
          )
        ],
      ),
    );
  }
}
class SolvedWidget extends StatelessWidget {
  const SolvedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: edge * 0.8, vertical: edge * 0.25),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: secGreenColor, borderRadius: BorderRadius.circular(50)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle,
            color: mainGreenColor,
          ),
          SizedBox(
            width: 4,
          ),
          SubTitleText(
            text: " تم الحل",
            color: mainGreenColor,
            fontSize: 14,
          )
        ],
      ),
    );
  }
}
