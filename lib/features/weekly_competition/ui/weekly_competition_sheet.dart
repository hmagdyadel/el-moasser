import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../core/theming/widgets/x_button.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../generated/assets.dart';
import '../logic/competition_cubit.dart';
import '../logic/competition_status.dart';
import 'widgets/choose_subject_gift.dart';
import 'widgets/competition_widget.dart';
import 'widgets/time_count_down.dart';
import 'widgets/time_out_widget.dart';
class WeeklyCompetitionSheet extends StatefulWidget {
  const WeeklyCompetitionSheet({super.key});

  @override
  State<WeeklyCompetitionSheet> createState() => _WeeklyCompetitionSheetState();
}

class _WeeklyCompetitionSheetState extends State<WeeklyCompetitionSheet> {


  late final CompetitionCubit cubit;

  @override
  void initState() {
    cubit=context.read<CompetitionCubit>()..getCompetition();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<CompetitionCubit, CompetitionStatus>(
      listener: (context,state){
        state.whenOrNull(
          error: (error){
            context.showErrorToast(error);
          },
          claimSuccessWithSubjects:  (subjects){
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => BlocProvider.value(
                value: cubit,
                child: ChooseSubjectGift(subjects: subjects),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        bool isLoading=state is Loading;
        return SizedBox(
          height:cubit.missionTimeOut?0.60.sh: 0.8.sh,
          child:
          ClipRRect(
            borderRadius: BorderRadius.only(topLeft: .circular(radius * 1.5), topRight: .circular(radius * 1.5)),
            child: Container(
              color: whiteColor,
              child:isLoading?
              Loader(color: mainBlueColor,):
              Column(
                children: [
                  Container(
                    height: 85.h,
                    decoration: BoxDecoration(
                      color: secBlueColor,
                      borderRadius: BorderRadius.only(topLeft: .circular(radius * 1.5), topRight: .circular(radius * 1.5)),
                    ),
                    padding: .all(edge),
                    child: Row(
                      crossAxisAlignment: .center,
                      children: [
                        XButton(onTap: () => context.pop()),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .center,
                            children: [
                              TitleText(text: "daily_tasks".tr(), color: mainBlueColor, fontSize: 16),
                              Expanded(
                                child: SubTitleText(text: "daily_tasks_hint".tr(), color: mainBlueColor, fontSize: 16, align: TextAlign.start),
                              ),
                            ],
                          ),
                        ),
                        if(!cubit.missionTimeOut && cubit.competitionResponse != null && cubit.currentSection != null)
                          Container(
                            padding: .symmetric(horizontal: 8),height: 30,
                            alignment: .center,
                            decoration: BoxDecoration(
                                color:  blue800.withValues(alpha: 0.1),
                                borderRadius: .circular(50)
                            ),
                            child:TimeCountDown(time: cubit.competitionResponse?.remainingEndTime??DateTime.now().toString(),) ,
                          )
                      ],
                    ),
                  ),
                  if(cubit.missionTimeOut)
                    CompetitionTimeoutWidget()
                  // A live week can still come back with no sections
                  // ("sections": []). currentSection is then null, so treat it as
                  // empty instead of rendering CompetitionWidget with a 0-task list.
                  else if(cubit.competitionResponse == null || cubit.currentSection == null)
                    Expanded(
                      child: EmptyWidget(
                        iconUrl: Assets.svgsDailyTasks,
                        title: "لا توجد مهام حاليا",
                        subtitle: "",
                        haveButton: false,
                      ),
                    )
                  else
                    CompetitionWidget(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

}


