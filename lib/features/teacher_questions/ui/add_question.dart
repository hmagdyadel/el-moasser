import 'package:easy_localization/easy_localization.dart'as tr;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/time_text_input_formatter.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/input_text.dart';
import '../../../core/theming/widgets/html_latex_view.dart';
import '../../../core/theming/widgets/rich_text_editor.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../core/theming/widgets/x_button.dart';
import '../../../generated/assets.dart';
import '../data/models/teacher_question_model.dart';
import '../logic/add_question_cubit.dart';
import '../logic/add_question_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AddQuestion extends StatefulWidget {
  final TeacherQuestionModel? question;
  const AddQuestion({super.key, this.question});

  @override
  State<AddQuestion> createState() => _AddQuestionState();
}

class _AddQuestionState extends State<AddQuestion> {
  late final TextEditingController questionTitleController;
  late final TextEditingController questionDurationController;
  late final TextEditingController questionDegreeController;

  /// Rich HTML produced by [RichTextEditor] for the question body. Kept as a
  /// plain string (not a controller) since the editor owns its own state.
  late String questionContentHtml;

  bool get isEditing => widget.question != null;

  String _formatDuration(int? durationInSeconds) {
    if (durationInSeconds == null || durationInSeconds <= 0) return "";
    int minutes = durationInSeconds ~/ 60;
    int seconds = durationInSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  int _parseDuration(String timeString) {
    if (timeString.trim().isEmpty) return 0;
    List<String> parts = timeString.split(':');
    if (parts.length == 2) {
      int minutes = int.tryParse(parts[0]) ?? 0;
      int seconds = int.tryParse(parts[1]) ?? 0;
      return (minutes * 60) + seconds;
    } else {
      return int.tryParse(timeString.replaceAll(':', '')) ?? 0;
    }
  }

  @override
  void initState() {
    super.initState();
    questionTitleController = TextEditingController(text: widget.question?.head ?? "");
    questionContentHtml = widget.question?.body ?? "";
    questionDurationController = TextEditingController(text: _formatDuration(widget.question?.duration));
    questionDegreeController = TextEditingController(text: widget.question?.degree?.toString() ?? "");

    if (isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final cubit = context.read<AddQuestionCubit>();
        final choices = widget.question!.choicesList ?? [];
        cubit.loadChoicesFromQuestion(choices);
      });
    }
  }

  @override
  void dispose() {
    questionTitleController.dispose();
    questionDurationController.dispose();
    questionDegreeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddQuestionCubit>();
    return Scaffold(
      appBar: InnerAppBar(
        backGroundColor: whiteColor,
        x: false,
        backBt: true,
        title: isEditing ? "edit_question".tr() : "create_question".tr(),
      ),
      body: SingleChildScrollView(
        padding: .all(edge),
        child: Column(
          crossAxisAlignment: .start,
          children: [

            InputText(title: 'question_title'.tr(), hint: "question_title_hint".tr(), controller: questionTitleController),
            SizedBox(height: edge),
            RichTextEditor(
              title: 'question_content'.tr(),
              hint: "enter_question_content".tr(),
              initialHtml: widget.question?.body,
              onHtmlChanged: (html) => questionContentHtml = html,
              defaultAlign: TextAlign.right,
              defaultDirection: TextDirection.rtl,
            ),
            SizedBox(height: edge),
            InputText(
              title: 'question_duration'.tr(),
              hint: "00:00",
              controller: questionDurationController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                TimeTextInputFormatter(),
              ],
            ),
            SizedBox(height: edge),
            InputText(
              title: 'question_degree'.tr(),
              hint: "enter_question_degree".tr(),
              controller: questionDegreeController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ),
            SizedBox(height: edge),
            BlocBuilder<AddQuestionCubit, AddQuestionState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Row(
                      children: [
                        TitleText(text: 'choices'.tr(), fontSize: 14, color: blue800, align: TextAlign.start),
                        Spacer(),
                        if (cubit.choicesList.length != 4)
                          GoButton(
                            fun: () async {
                              String currentHtml = "";
                              String? result = await showModalBottomSheet(
                                context: context,
                                isScrollControlled: true, // Allow full height control
                                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                                backgroundColor: Colors.white,
                                builder: (sheetContext) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      top: edge,
                                      left: edge,
                                      right: edge,
                                      bottom: MediaQuery.of(sheetContext).viewInsets.bottom + edge,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        XButton(onTap: () => Navigator.pop(sheetContext)),
                                        SizedBox(height: edge, width: width.w),
                                        TitleText(text: 'add_new_choice'.tr(), color: mainBlueColor),
                                        SizedBox(height: edge),
                                        RichTextEditor(
                                          title: "choice_content".tr(),
                                          hint: 'choice_content_hint'.tr(),
                                          onHtmlChanged: (html) => currentHtml = html,
                                          defaultAlign: TextAlign.right,
                                          defaultDirection: TextDirection.rtl,
                                        ),
                                        SizedBox(height: edge),
                                        GoButton(fun: () => Navigator.pop(sheetContext, currentHtml), titleKey: "add".tr()),
                                        SizedBox(height: edge * 2),
                                      ],
                                    ),
                                  );
                                },
                              );

                              if (result != null && result.trim().isNotEmpty) {
                                cubit.addChoice(ChoiceModel(answer: result.trim(), isCorrect: cubit.choicesList.isEmpty));
                              }
                            },
                            titleKey: "add".tr(),
                            w: 80.w,
                            hi: 32,
                            btColor: secBlueColor,
                            textColor: mainBlueColor,
                            fontSize: 14,
                            icon: Icon(Icons.add, size: 18, color: mainBlueColor),
                          ),
                      ],
                    ),
                    SizedBox(height: edge / 2),

                    cubit.choicesList.isEmpty
                        ? EmptyWidget(iconUrl: Assets.svgsEmptySubjects, title: "no_added_choices".tr(), subtitle: "no_added_choices_hint".tr(), haveButton: false)
                        : ListView.separated(
                            itemBuilder: (context, index) {
                              var choice = cubit.choicesList[index];
                              return PressScale(
                                onTap: () {

                                  cubit.toggleChoice(index);
                                },
                                child: Container(
                                  width: width.w,
                                  padding: .all(edge / 2),
                                  decoration: BoxDecoration(
                                    color: blue50,
                                    borderRadius: .circular(radiusInput),
                                    border: .all(color: choice.isCorrect ? mainBlueColor : blue50),
                                  ),
                                  child: Row(
                                    children: [
                                      choice.isCorrect ? Icon(Icons.check_circle_outline_rounded, color: mainBlueColor) : Icon(Icons.circle_outlined, color: blue300),
                                      SizedBox(width: 4),
                                      Expanded(
                                        child: HtmlLatexView(
                                          htmlText: choice.answer ?? "",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(height: edge / 2);
                            },
                            itemCount: cubit.choicesList.length,
                            shrinkWrap: true,
                          ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge,right: edge,top: edge,bottom: edge*2),
        child: BlocConsumer<AddQuestionCubit, AddQuestionState>(
          builder: (context, state) {
            return GoButton(
              fun: () {
                // Null when the field is left blank — the degree is optional and
                // the key is dropped from the payload entirely.
                final degree = int.tryParse(questionDegreeController.text.trim());
                if (isEditing) {
                  cubit.updateQuestion(
                    id: widget.question!.id!,
                    head: questionTitleController.text,
                    body: questionContentHtml,
                    duration: _parseDuration(questionDurationController.text),
                    degree: degree,
                  );
                } else {
                  cubit.createQuestion(
                    head: questionTitleController.text,
                    body: questionContentHtml,
                    duration: _parseDuration(questionDurationController.text),
                    degree: degree,
                  );
                }
              },
              titleKey: isEditing ? "edit".tr() : "create".tr(),
              loading: state is LoadingAddQuestionState,
            );
          },
            listener: (context, state){
            state.whenOrNull(
              error: (error){
                context.showErrorToast(error);
              },
              success: (data){
                context.pop(true);
                context.showSuccessToast(
                  isEditing ? 'edit_question_successfully'.tr() : 'create_question_successfully'.tr(),
                );
              }
            );
            }
        ),
      ),
    );
  }
}