import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/general_analytics_response.dart';
import 'package:flutter/material.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SubjectHeader extends StatelessWidget {
  final AnalyticsSubject item;

  const SubjectHeader({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _SubjectIcon(iconPath: item.iconPath, edge: edge),
        SizedBox(width: edge * 0.6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(text: item.name ?? '', color: blue800, fontSize: 16),
              SizedBox(height: edge * 0.2),
              SubTitleText(
                text: item.gradeName ?? '',
                color: blue500,
                fontSize: 14,
              ),
            ],
          ),
        ),
        PressScale(
          onTap: () => context.pushNamed(
            Routes.subjectStatisticsScreen,
            arguments: item,
          ),
          child: Transform.flip(
            flipX: !(context.locale.languageCode == "ar"),
            child: SvgPicture.asset(Assets.svgsBigArrowLeft),
          ),
        ),
      ],
    );
  }
}

class _SubjectIcon extends StatelessWidget {
  final String? iconPath;
  final double edge;

  const _SubjectIcon({required this.iconPath, required this.edge});

  @override
  Widget build(BuildContext context) {
    const double size = 80;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: size.h),
      child: SizedBox(
        width: size.w,
        height: size.h,
        child: iconPath == null
            ? SvgPicture.asset(
          Assets.svgsDefaultIcon,
          width: size.w,
          height: size.h,
          fit: BoxFit.contain,

        )
            : iconPath!.endsWith('.svg')
            ? SvgPicture.network(
                iconPath!,
                width: size.w,
                height: size.h,
                fit: BoxFit.contain,
                placeholderBuilder: (_) =>
                    SizedBox(width: size.w, height: size.h),
              )
            : Image.network(
                iconPath!,
                width: size.w,
                height: size.h,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) =>
                    SizedBox(width: size.w, height: size.h),
              ),
      ),
    );
  }
}
