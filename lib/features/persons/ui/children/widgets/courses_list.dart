import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../generated/assets.dart';
import '../../../../general_analytics/data/models/general_analytics_response.dart';
import '../../../../general_analytics/logic/general_analytics_cubit.dart';
import '../../../../general_analytics/logic/general_analytics_states.dart';
import 'course_card.dart';
import 'courses_header.dart';

class CoursesList extends StatefulWidget {
  const CoursesList({super.key});

  @override
  State<CoursesList> createState() => _CoursesListState();
}

class _CoursesListState extends State<CoursesList> {

  late final cubit=context.read<GeneralAnalyticsCubit>();
  @override
  void initState() {
    super.initState();
    cubit.getGeneralStatistics(termKey: 1);

  }



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(vertical: edge),
      child: BlocBuilder<GeneralAnalyticsCubit, GeneralAnalyticsStates>(
        builder: (context,state){
          final isLoading = state is Loading;
          final subjects = isLoading
              ? List.generate(3, (_) => const AnalyticsSubject())
              : cubit.subjectList?.subjects ?? <AnalyticsSubject>[];
          return state is EmptySubject?
            Column(
              children: [
                CoursesHeader(),
                SizedBox(height: edge,),
                EmptyWidget(
                    iconUrl: Assets.svgsNoSearchResult,
                    title: "no_courses_for_me".tr(),
                    subtitle: "no_courses_for_me_hint".tr(),
                  backToHome: false,
                  haveButton: false,
                ),
              ],
            ):
            Column(
            crossAxisAlignment: .start,
            children: [
              CoursesHeader(),
              // const MyCoursesHeader(hasHeader: true),
              SizedBox(height: edge,),
              Skeletonizer(
                enabled: isLoading,
                child: GridView.builder(
                  shrinkWrap: true,
                  padding: .zero,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: edge,
                    mainAxisSpacing: edge,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: subjects.length,
                  itemBuilder: (_, index) => CourseCard(subject: subjects[index]),
                ),
              ),
              SizedBox(height: edge,),


              SizedBox(height: edge,),
            ],
          );
        },
      )

    );
  }
}
