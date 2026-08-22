import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
     this.isPhone,
     this.title2,
    required this.subtitle,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String? title2;
  final String subtitle;
  final bool? isPhone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: edge * 0.5, horizontal: edge),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radiusInput),
          color: blue50,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(edge * 0.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: secBlueColor,
              ),
              child: SvgPicture.asset(icon),
            ),
            SizedBox(width: edge * 0.4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 Row(
                   children: [
                     TitleText(text: title, fontSize: 16, color: blue700),
                     if(title2!=null)
                     ...[
                       SizedBox(width: 4,),

                       SubTitleText(
                         text: title2!,
                         fontSize: 16,
                         color: blue500,
                         align: TextAlign.start,
                       )
                     ],
                   ],
                 ),
                  SizedBox(height: edge * 0.15),
                  if(isPhone??false)
                    TitleText(text: subtitle, fontSize: 36, color: blue700)
                  else
                  SubTitleText(
                    text: subtitle,
                    fontSize: 16,
                    color: blue500,
                    align: TextAlign.start,
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
