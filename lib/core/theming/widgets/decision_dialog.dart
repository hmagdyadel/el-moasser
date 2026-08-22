
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class DecisionDialog extends StatelessWidget {
  const DecisionDialog({required this.title, required this.message, required this.positiveButtonTitle, required this.positiveFun, required this.negativeButtonTitle, required this.negativeFun, required this.isLoading, super.key});
  final String title;

  final String message;

  final String positiveButtonTitle;
  final Function positiveFun;

  final String negativeButtonTitle;
  final Function negativeFun;

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Padding(
        padding: EdgeInsets.all(edge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PressScale(
                onTap: () {
                  context.pop();
                },
                child: SvgPicture.asset(Assets.svgsCloseIcon)),
            SizedBox(
              height: edge,
            ),
            TitleText(
              text: title,
              color: mainBlueColor,
            ),
            SizedBox(
              height: edge * 0.8,
            ),
            SubTitleText(
              text: message,
              align: TextAlign.start,
            ),
            SizedBox(
              height: edge * 1.2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(

                    child: GoButton(
                      fun: () => positiveFun(),
                      titleKey: positiveButtonTitle,
                      btColor: mainBlueColor,
                      loading: isLoading,
                    )),
                SizedBox(
                  width: edge / 2,
                ),
                Expanded(

                  child: GoButton(
                    fun: () => negativeFun(),
                    titleKey: negativeButtonTitle,
                    btColor: secBlueColor,
                    textColor: mainBlueColor,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
