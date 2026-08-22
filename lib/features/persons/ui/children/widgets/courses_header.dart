import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../general_analytics/logic/general_analytics_cubit.dart';
import '../../../../home/ui/student_home/widgets/terms_bottom_sheet.dart';
import '../../../../notifications/logic/notification_cubit.dart';
import '../../../../notifications/logic/notification_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class CoursesHeader extends StatefulWidget {
  final bool? hasHeader;

  const CoursesHeader({super.key, this.hasHeader = true});

  @override
  State<CoursesHeader> createState() => _CoursesHeaderState();
}

class _CoursesHeaderState extends State<CoursesHeader> {

  late     final cubit = context.read<NotificationCubit>();
  @override
  void initState() {
    super.initState();
    cubit.getGeneralInformation();
    //_selectedTermKey =( cubit.terms?.isNotEmpty??false) ? cubit.terms![0] : "first_term";
  }

  String _getTermText(int termKey, List<String> terms) {
    if (termKey > 0 && termKey <= terms.length) {
      return terms[termKey - 1]; // Convert 1-based to 0-based index
    }
    return terms.isNotEmpty ? terms[0] : "first_term"; // Fallback
  }

  // Helper to determine if this is a translation key or actual text
  bool _isTranslationKey(String text) {
    return text == "first_term" ||
        text == "second_term" ||
        text == "extendable";
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      buildWhen: (previous, current) =>
      current is CountSuccess || current is NotificationsSuccess,
      builder: (context, state) {

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.hasHeader ?? true)
              TitleText(text: "courses".tr(), color: blue800, fontSize: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: SubTitleText(
                  text: "added_courses_statistics".tr(),
                  fontSize: 16,align: .start,
                  color: blue800,
                ),),
                PressScale(
                  onTap: () async {
                    final selectedTerm = await showModalBottomSheet<int>(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) => TermsBottomSheet(terms: cubit.terms??[]),
                    );
                   // print("selectedTerm $selectedTerm");
                    if (selectedTerm != null) {

                        cubit.selectedTermKey = _getTermText(selectedTerm, cubit.terms??[]);
                      if(!context.mounted)return;
                      context.read<GeneralAnalyticsCubit>().getGeneralStatistics(termKey: selectedTerm);

                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.4),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radius * 2),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(Assets.svgsDownArrow),
                        SizedBox(width: edge * 0.2),
                        SubTitleText(
                          text: _isTranslationKey(cubit.selectedTermKey??"first_term")
                              ? (cubit.selectedTermKey??"first_term").tr()
                              : cubit.selectedTermKey??"first_term",
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
