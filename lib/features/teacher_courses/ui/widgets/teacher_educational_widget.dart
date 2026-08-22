import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../grades/logic/grades_cubit.dart';
import '../../../grades/logic/grades_states.dart';
import '../../../subjects/logic/subject_cubit.dart';
import '../../../subjects/logic/subject_states.dart';

class TeacherEducationalWidget extends StatefulWidget {
  const TeacherEducationalWidget({super.key});

  @override
  State<TeacherEducationalWidget> createState() => _TeacherEducationalWidgetState();
}

class _TeacherEducationalWidgetState extends State<TeacherEducationalWidget>
    with RouteAware {
  late final GradesCubit gradeCubit;
  late final SubjectCubit subjectCubit;

  @override
  void initState() {
    super.initState();
    gradeCubit = context.read<GradesCubit>();
    subjectCubit = context.read<SubjectCubit>();

    // Reset selections on start
    gradeCubit.resetSelection();
    subjectCubit.resetSelection();

    getData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Subscribe here (not initState) because ModalRoute.of requires a valid
    // BuildContext with an active route — only available after first build.
    // Cast to PageRoute: only full-screen routes qualify, so bottom sheets
    // (which are PopupRoutes) will never trigger didPopNext.
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      NavigationService.routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    NavigationService.routeObserver.unsubscribe(this);
    super.dispose();
  }

  /// Called when the user returns to this screen by popping the top route.
  @override
  void didPopNext() {
    getData();
  }

  void getData() {
    gradeCubit.getTeacherGrades();
  }

  void _filterSubjects() {
    final gradeId = gradeCubit.selectedGrade?.id;
    final termId = gradeCubit.selectedTerm?.id;
    if (gradeId != null && termId != null) {
      subjectCubit.filterSubjects(
        gradeId: gradeId,
        termId: termId,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<GradesCubit, GradesStates>(
          builder: (context, gradeState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Grade
                BottomSheetButton(
                  valueText: gradeCubit.selectedGrade?.descriptions
                      ?.getNameByContext(context),
                  hint: "grade_hint".tr(),
                  title: "grade".tr(),
                  sheetBuilder: (context) => BlocBuilder<GradesCubit, GradesStates>(
                    builder: (context, innerState) {
                      return BottomSheetList(
                        value: gradeCubit.selectedGrade,
                        list: gradeCubit.gradesList,
                        onChange: (v) {
                          gradeCubit.selectGrade(v);
                          if (v.id != null) {
                            gradeCubit.getTermsForGrade(v.id!);
                          }
                          subjectCubit.selectedSubject = null; // reset subject on grade change
                          _filterSubjects();
                          context.pop();
                        },
                        loading: innerState is LoadingGrades,
                        titleHint: "grade".tr(),
                      );
                    },
                  ),
                ),
                SizedBox(height: edge),

                // Term
                BottomSheetButton(
                  valueText: gradeCubit.selectedTerm?.descriptions
                      ?.getNameByContext(context),
                  hint: "term_hint".tr(),
                  title: "term".tr(),
                  canOpen: gradeCubit.selectedGrade != null,
                  sheetBuilder: (context) => BlocBuilder<GradesCubit, GradesStates>(
                    builder: (context, innerState) {
                      return BottomSheetList(
                        value: gradeCubit.selectedTerm,
                        list: gradeCubit.termsList,
                        onChange: (v) {
                          gradeCubit.selectTerm(v);
                          subjectCubit.selectedSubject = null; // reset subject on term change
                          _filterSubjects();
                          context.pop();
                        },
                        loading: innerState is LoadingGrades,
                        titleHint: "teacher_term".tr(),
                      );
                    },
                  ),
                ),
                SizedBox(height: edge),

                // Subject
                BottomSheetButton(
                  valueText: subjectCubit.selectedSubject?.descriptions
                      ?.getNameByContext(context),
                  hint: "subject_hint".tr(),
                  title: "subject".tr(),
                  canOpen: gradeCubit.selectedTerm != null,
                  sheetBuilder: (context) => BlocBuilder<SubjectCubit, SubjectStates>(
                    builder: (context, innerState) {
                      return BottomSheetList(
                        value: subjectCubit.selectedSubject,
                        list: subjectCubit.subjectList ?? [],
                        onChange: (v) {
                          subjectCubit.selectSubject(v);
                          context.pop();
                        },
                        loading: innerState is Loading,
                        titleHint: "subjects".tr(),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
