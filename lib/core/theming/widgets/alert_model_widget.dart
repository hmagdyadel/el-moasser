import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../helpers/extensions.dart';
import 'go_button.dart';
import 'title_text.dart';
import 'subtitle_text.dart';
import 'x_button.dart';
import '../managers/color_manager.dart';
import '../../constants/dimensions_constants.dart';

class AlertModelWidget extends StatelessWidget {
  const AlertModelWidget({
    super.key,
    required this.modalTitleKey,
    required this.modalSubtitleKey,
    required this.modalWarningKey,
    required this.firstButtonTextKey,
    required this.firstButtonFunction,
     this.backBtn=true,
  });

  final String modalTitleKey;       // e.g. "exit_evaluation_title"
  final String modalSubtitleKey;    // e.g. "exit_evaluation_confirm"
  final String modalWarningKey;     // e.g. "exit_evaluation_warning"
  final String firstButtonTextKey;   // e.g. "exit"
  final VoidCallback firstButtonFunction;
  final bool backBtn;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: context.pop),
          SizedBox(height: edge / 2),
          TitleText(
            text: modalTitleKey.tr(),
            color: mainBlueColor,
            fontSize: 20,
            align: TextAlign.start,
          ),
          SizedBox(height: edge / 2),
          SubTitleText(
            text: modalSubtitleKey.tr(),
            fontSize: 15,
            align: TextAlign.start,
          ),
          SizedBox(height: edge ),
          if (modalWarningKey.isNotEmpty) ...[
            SubTitleText(
              text: modalWarningKey.tr(),
              color: mainRedColor,
              fontSize: 15,
              align: TextAlign.start,
            ),
            SizedBox(height: edge),
          ],
          Row(
            children: [
              Expanded(
                child: GoButton(
                  fun: firstButtonFunction,
                  titleKey: firstButtonTextKey.tr(),
                ),
              ),
              if(backBtn)
                ...[
                  SizedBox(width: edge / 2),
                  Expanded(
                    child: GoButton(
                      fun: context.pop,
                      titleKey: "back".tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                    ),
                  ),
                ]

            ],
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }
}