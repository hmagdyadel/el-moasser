import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/search_input.dart';
import 'package:el_moasser_app/features/student_courses/data/models/student_course_model.dart';
import 'package:el_moasser_app/features/student_courses/logic/student_courses_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'join_course_bottom_sheet.dart';
import 'student_course_card.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class StudentCoursesList extends StatelessWidget {
  final bool isLoading;
  final List<StudentCourseModel> list;
  final bool isArchived;
  final String searchQuery;
  final TextEditingController? searchController;

  const StudentCoursesList({
    super.key,
    this.isLoading = false,
    required this.list,
    this.isArchived = false,
    this.searchQuery = '',
    this.searchController,
  });

  List<StudentCourseModel> _applySearch(List<StudentCourseModel> courses) {
    if (searchQuery.trim().isEmpty) return courses;
    final q = _normalize(searchQuery.trim().toLowerCase());
    return courses.where((c) => _normalize((c.name ?? '').toLowerCase()).contains(q)).toList();
  }

  String _normalize(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'[ً-ٰٟ]'), '');
  }

  void _showJoinCourse(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      builder: (_) => const JoinCourseBottomSheet(),
    ).then((_) {
      // Refresh after joining
      if (context.mounted) {
        context.read<StudentCoursesCubit>().getCourses();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _applySearch(list);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: edge),
      physics: const AlwaysScrollableScrollPhysics(),
      child: Skeletonizer(
        enabled: isLoading,
        child: Column(
          children: [
            // Search input inside each tab
            if (searchController != null)
              Padding(
                padding: EdgeInsets.only(top: edge * 0.5, bottom: edge * 0.25),
                child: SearchInput(hint: 'search_for_course'.tr(), controller: searchController!),
              ),
            SizedBox(height: edge * 0.5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               TitleText(
                 text: isArchived ? "archived_courses".tr(args: [list.length.toString()]) : "subscribed_courses".tr(), 
                 fontSize: 18, 
                 color: blue800
               ),
                if (!isArchived)
                  PressScale(
                    onTap: () => _showJoinCourse(context),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.3),
                      decoration: BoxDecoration(
                        color: mainBlueColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(radiusInput),
                      ),
                      child: Row(
                        children: [
                          TitleText(text: "add".tr(), fontSize: 14, color: mainBlueColor),
                          SizedBox(width: edge * 0.15),
                          Icon(Icons.add, color: mainBlueColor, size: 20),
                        ],
                      ),
                    ),
                  )
              ],
            ),
            SizedBox(height: edge * 0.5),
            if (filtered.isEmpty && !isLoading)
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.5,
                child: EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: isArchived ? 'no_archived_courses_student'.tr() : 'no_courses_joined'.tr(),
                  subtitle: isArchived ? '' : 'no_courses_joined_hint'.tr(),
                  haveButton: !isArchived,
                  customButtonLabel: isArchived ? null : 'join_course'.tr(),
                  customButtonColor: mainBlueColor.withValues(alpha: 0.15),
                  onCustomButtonTap: isArchived ? null : () => _showJoinCourse(context),
                ),
              )
            else
              ListView.separated(
                itemCount: filtered.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (_, _) => SizedBox(height: edge / 2),
                itemBuilder: (context, index) {
                  return StudentCourseCard(item: filtered[index], isArchived: isArchived);
                },
              ),
            SizedBox(height: edge * 2),
          ],
        ),
      ),
    );
  }
}
