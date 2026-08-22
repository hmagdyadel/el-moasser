import 'package:el_moasser_app/core/theming/widgets/html_latex_view.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/title_text.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../generated/assets.dart';

class SolutionHintWidget extends StatelessWidget {
  const SolutionHintWidget({super.key,required this.htmlText});
  final String htmlText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DragHandle(),
          SizedBox(height: edge / 2),
          Row(
            children: [
              SvgPicture.asset(Assets.svgsIdea),
              SizedBox(width: 8),
              TitleText(text: "solution_idea".tr(),color: mainBlueColor,fontSize: 18)
            ],
          ),
          SizedBox(height: edge ),
          HtmlLatexView(htmlText: htmlText),
          SizedBox(height: edge ),
          GoButton(fun: ()=>context.pop(), titleKey: "understood".tr()),
          SizedBox(height: edge ),
        ],
      ),
    );
  }
}