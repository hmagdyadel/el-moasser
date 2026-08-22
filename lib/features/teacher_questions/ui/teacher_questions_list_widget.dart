import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/teacher_questions/logic/teacher_questions_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../generated/assets.dart';
import '../logic/teacher_questions_state.dart';
import 'widgets/question_card.dart';
import 'widgets/question_list_shimmer_loading.dart';
class TeacherQuestionsListWidget extends StatefulWidget {
  const TeacherQuestionsListWidget({super.key,this.forSelect=false});
  final bool? forSelect;
  @override
  State<TeacherQuestionsListWidget> createState() => _QuestionListWidgetState();
}

class _QuestionListWidgetState extends State<TeacherQuestionsListWidget> {
  late final TeacherQuestionsCubit cubit;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    cubit = context.read<TeacherQuestionsCubit>();
    cubit.getTeacherQuestions();
    
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        cubit.getTeacherQuestions(loadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TeacherQuestionsCubit, TeacherQuestionsState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (message) {
              if (cubit.questionList.isNotEmpty) {
                 context.showErrorToast(message);
              }
            }
          );
        },
        builder: (context, state) {
          if (state is LoadingTeacherQuestions && cubit.questionList.isEmpty) {
            return const QuestionListShimmerLoading();
          }

          if (state is ErrorTeacherQuestions && cubit.questionList.isEmpty) {
             return SizedBox.shrink(); 
          }

          if (cubit.filteredQuestionList.isEmpty) {
            return SingleChildScrollView(
              child: EmptyWidget(
                iconUrl: Assets.svgsEmptySubjects,
                title: "no_question".tr(),
                subtitle: "no_question_hint".tr(),
                backToHome: false,
                customButtonLabel: "add".tr(),
                onCustomButtonTap: () async {
                  final result = await context.pushNamed(Routes.addQuestion);
                  if (result == true) {
                    cubit.getTeacherQuestions();
                  }
                },
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubTitleText(text: "${"my_questions".tr()} (${cubit.totalCount} ${'question'.tr()})"),
              SizedBox(height: edge / 2),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: ()async{
                    cubit.getTeacherQuestions();
                  },
                  child: ListView.separated(
                    controller: _scrollController,
                    shrinkWrap: true,
                    itemCount: cubit.filteredQuestionList.length + (cubit.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= cubit.filteredQuestionList.length) {
                        return Center(child: Padding(padding: EdgeInsets.all(edge), child: Loader(color: mainBlueColor,)));
                      }
                      return QuestionCard(question: cubit.filteredQuestionList[index],forSelect: widget.forSelect,);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: edge / 2);
                    },
                  ),
                )
              )
            ],
          );
        }
    );
  }
}
