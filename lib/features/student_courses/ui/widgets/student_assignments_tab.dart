import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/student_assignments_cubit.dart';
import '../../logic/student_assignments_state.dart';
import 'student_assignment_item.dart';

class StudentAssignmentsTab extends StatelessWidget {
  const StudentAssignmentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudentAssignmentsCubit, StudentAssignmentsState>(
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox.shrink(),

          loading: () => Skeletonizer(
            enabled: true,
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (context, index) => Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: const Text('Loading...'),
                  subtitle: const Text('Loading...'),
                ),
              ),
            ),
          ),
          // Scrollable so the screen's pull-to-refresh still works with nothing
          // to show — a bare EmptyWidget swallows the gesture.
          empty: () => LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: "no_assignments_yet".tr(),
                  subtitle: "no_assignments_yet_hint".tr(),
                ),
              ),
            ),
          ),
          success: (data) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: edge, right: edge, top: edge),
                child: TitleText(
                  text: "${"course_assignments".tr()} (${data.length})",
                  fontSize: 16,
                  color: blue800,
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.all(edge),
                  // Keeps the list pullable even when it doesn't fill the tab,
                  // so the screen's RefreshIndicator gets its notification.
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: data.length,
                  separatorBuilder: (context, index) => SizedBox(height: edge / 2),
                  itemBuilder: (context, index) {
                    final item = data[index];
                    return StudentAssignmentItem(item: item);
                  },
                ),
              ),
            ],
          ),
          error: (message) => Center(child: Text(message)),
          orElse: () => const SizedBox.shrink(),
        );
      },
    );
  }
}
