import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/device_utilities.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../general_analytics/logic/general_analytics_cubit.dart';
import '../../../../notifications/logic/notification_cubit.dart';
import '../../../../notifications/logic/notification_state.dart';
import '../../../../subjects/logic/subject_cubit.dart';
import 'terms_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class MyCoursesHeader extends StatefulWidget {
  final bool? hasHeader;

  const MyCoursesHeader({super.key, this.hasHeader = true});

  @override
  State<MyCoursesHeader> createState() => _MyCoursesHeaderState();
}

class _MyCoursesHeaderState extends State<MyCoursesHeader> {
  /// 1-based term index, matching what [TermsBottomSheet] returns and what the
  /// API expects. Deliberately NOT the resolved label: NotificationCubit.terms
  /// starts out as the hardcoded keys ('first_term', …) and is replaced by the
  /// server's own wording once getGeneralInformation lands. Caching the label in
  /// initState captured the placeholder, so the button kept saying "الترم الأول"
  /// while the sheet — which reads the live list — offered "الفصل الدراسي الأول".
  /// Resolving it at build time keeps the two in step.
  int _selectedTermIndex = 1;

  @override
  void initState() {
    super.initState();
    // The landing screen builds one tab at a time, so this widget is disposed
    // when the student leaves home and built from scratch on the way back. The
    // default above then claimed the first term while the subjects underneath
    // were still the ones actually chosen — SubjectCubit keeps that choice and
    // refetches with it, so the label has to come from there rather than from a
    // constant.
    //
    // Only in the subjects mode: the analytics variant (hasHeader == false)
    // drives GeneralAnalyticsCubit, which keeps no term to read back.
    if (widget.hasHeader ?? true) {
      _selectedTermIndex = context.read<SubjectCubit>().selectedTerm;
    }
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
        final terms = context.read<NotificationCubit>().terms;
        // Resolved against the very list handed to TermsBottomSheet below, so
        // the button label can never drift from the options it opens.
        final termLabel = _getTermText(_selectedTermIndex, terms ?? []);

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: edge,
            vertical: DeviceUtilities().isTablet(context) ? edge / 6 : edge / 2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.hasHeader ?? true)
                TitleText(text: "my_courses".tr(), color: blue800, fontSize: 20),
              SizedBox(height: edge * 0.25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SubTitleText(
                    text: "added_subjects".tr(),
                    fontSize: 16,
                    color: blue800,
                  ),
                  PressScale(
                    onTap: () async {
                      final selectedTerm = await showModalBottomSheet<int>(
                        context: context,
                        isScrollControlled: true,
                        builder: (context) => TermsBottomSheet(terms: terms??[]),
                      );

                      if (selectedTerm != null) {
                        setState(() {
                          _selectedTermIndex = selectedTerm;
                        });
                        if ((widget.hasHeader ?? true) && context.mounted) {
                          context.read<SubjectCubit>().getHomeSubjectsList(
                            termKey: selectedTerm,
                          );
                        } else if ((widget.hasHeader == false) && context.mounted) {
                          context
                              .read<GeneralAnalyticsCubit>()
                              .getGeneralStatistics(termKey: selectedTerm);
                        }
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
                            text: _isTranslationKey(termLabel)
                                ? termLabel.tr()
                                : termLabel,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}