import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/public_tab_bar.dart';
import '../../general_analytics/data/models/general_analytics_response.dart';
import 'widgets/child_subject_appbar.dart';
import 'child_subject_classes.dart';
import 'child_subject_statistics.dart';
import 'child_subject_progress.dart';

class ChildSubjectDetailsScreen extends StatefulWidget {
  final AnalyticsSubject subject;
  const ChildSubjectDetailsScreen({super.key, required this.subject});

  @override
  State<ChildSubjectDetailsScreen> createState() =>
      _ChildSubjectDetailsScreenState();
}

class _ChildSubjectDetailsScreenState extends State<ChildSubjectDetailsScreen> {
  final _tabController = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChildSubjectAppbar(
        backGroundColor: whiteColor,
        backBt: true,
        title: widget.subject.name,
      ),
      body: RefreshIndicator(
        backgroundColor: whiteColor,
        color: mainBlueColor,
        onRefresh: () async {
          // await context.read<LibraryCubit>().getLibraryContent();
        },
        child: PublicTabBar(
          initialIndex: _tabController.value,
          tabs: ["statistics".tr(), "academic_progress".tr(), "chapters".tr()],
          widgets: [
            ChildSubjectStatistics(subject: widget.subject,),
            ChildSubjectProgress(subjectId: widget.subject.id ?? ""),
            ChildSubjectClasses(subjectId: widget.subject.id ?? ""),
          ],
        ),
      ),
    );
  }
}
