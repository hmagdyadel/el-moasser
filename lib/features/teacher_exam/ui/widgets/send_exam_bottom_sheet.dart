
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/features/teacher_exam/logic/add_exam/add_exams_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/loader.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../data/model/send_exam_args.dart';
import '../../logic/add_exam/add_exams_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showExamBottomSheet(
  BuildContext context, {
  required SendExamArgs args,
  bool isEditMode = false,
  String? quizId,
  String? courseQuizId,
  DateTime? courseEndDate,
}) {
  final cubit = context.read<AddExamCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _SendExamBottomSheet(
        args: args,
        isEditMode: isEditMode,
        quizId: quizId,
        courseQuizId: courseQuizId,
        courseEndDate: courseEndDate,
      ),
    ),
  );
}

class _SendExamBottomSheet extends StatefulWidget {
  final SendExamArgs args;
  final bool isEditMode;
  final String? quizId;

  /// The distribution being updated. The update endpoint needs it to know which
  /// course distribution to take out of draft.
  final String? courseQuizId;
  final DateTime? courseEndDate;

  const _SendExamBottomSheet({
    required this.args,
    this.isEditMode = false,
    this.quizId,
    this.courseQuizId,
    this.courseEndDate,
  });

  @override
  State<_SendExamBottomSheet> createState() => _SendExamBottomSheetState();
}

class _SendExamBottomSheetState extends State<_SendExamBottomSheet> {
  final TextEditingController _daysNowController = TextEditingController();
  final TextEditingController _daysScheduleController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();

  DateTime? _selectedStartDate;

  /// Tracks which action triggered the loading state so only that
  /// card/button shows the loader.
  bool? _lastIsNow;

  @override
  void dispose() {
    _daysNowController.dispose();
    _daysScheduleController.dispose();
    _startDateController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
     _startDateController.text = "";
    _daysNowController.text = widget.args.numberOfDays != null && widget.args.numberOfDays! > 0
        ? widget.args.numberOfDays.toString()
        : "";
     _daysScheduleController.text = widget.args.numberOfDays != null && widget.args.numberOfDays! > 0
         ? widget.args.numberOfDays.toString()
         : "";
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddExamCubit, AddExamStates>(
      listener: (context, state) {
        // The create flow handles its own success in AddExam; only the edit
        // flow owns navigation here.
        if (!widget.isEditMode) return;
        state.whenOrNull(
          success: (_) {
            final navigator = Navigator.of(context);
            navigator.pop(); // close this bottom sheet
            navigator.pop(true); // close the edit screen, signaling refresh
            context.showSuccessToast('create_exam_successfully'.tr());
          },
          error: (message) {
            context.showErrorToast(message);
          },
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);

        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius * 1.5),
              topRight: Radius.circular(radius * 1.5),
            ),
            child: Container(
              padding: EdgeInsets.all(edge),
              color: whiteColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  XButton(
                    onTap: () {
                      context.pop();
                    },
                  ),
                  SizedBox(height: edge * 0.6,width: width.w,),
                  TitleText(text: "send_exam".tr(), fontSize: 18, color: blue800),
                  SizedBox(height: edge * 0.4),

                  PressScale(
                    onTap: () {
                     if (!isLoading) {
                       _submit(isNow: true);
                     }

                    },
                    child: Container(
                      width: width.w,
                      padding: EdgeInsets.all(edge * 0.8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radiusInput),
                        color: blue50,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(text: "send_exam_now".tr(), fontSize: 16, color: blue900),
                          SizedBox(height: edge * 0.5),
                          SubTitleText(
                            text: "send_exam_now_hint".tr(),
                            fontSize: 14,
                            color: blue800,
                            align: .start,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: edge * 0.4),

                  Container(
                    padding: EdgeInsets.all(edge * 0.8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radiusInput),
                      color: blue50,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleText(text: "schedule_exam".tr(), fontSize: 16, color: blue900),
                        SizedBox(height: edge * 0.5),
                        SubTitleText(
                          text: "schedule_exam_hint".tr(),
                          fontSize: 14,
                          color: blue800,
                          align: .start,
                        ),
                        SizedBox(height: edge),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: InputText(
                                hint: "choose_date".tr(),
                                controller: _startDateController,
                                isReadOnly: true,
                                onTap: () async {
                                  final date = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now().add(const Duration(days: 1)),
                                    firstDate: DateTime.now().add(const Duration(days: 1)),
                                    lastDate: widget.courseEndDate ??
                                        DateTime.now().add(const Duration(days: 365)),
                                  );
                                  if (date != null) {
                                    _selectedStartDate = date;
                                    _startDateController.text = DateFormat('yyyy-MM-dd').format(date);
                                  }
                                },
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: SvgPicture.asset(
                                    Assets.svgsDate,
                                    colorFilter: ColorFilter.mode(blue500, BlendMode.srcIn),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: edge * 0.5),
                            PressScale(
                              onTap: () {
                               if (!isLoading) {
                                 _submit(isNow: false);
                               }
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(radiusInput),
                                  color: mainBlueColor,
                                ),
                                child: Center(
                                  child: isLoading && _lastIsNow == false
                                      ? Loader(color: Colors.white)
                                      : SvgPicture.asset(
                                          Assets.svgsSendMessage,
                                          colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: edge * 1.2),


                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit({required bool isNow}) {
    if (!isNow && _selectedStartDate == null) {
      context.showErrorToast("choose_date".tr());
      return;
    }
    final int numberOfDays = isNow
        ? int.tryParse(_daysNowController.text) ?? 0
        : int.tryParse(_daysScheduleController.text) ?? 0;


    if (numberOfDays <= 0) {

      context.showErrorToast("enter_number_of_days".tr());

      return;
    }

    final DateTime startDate = isNow ? DateTime.now(): _selectedStartDate!;
    final DateTime dueDate = startDate.add(Duration(days: numberOfDays));

    // The due date can't be after the course's end date (backend enforces this).
    if (widget.courseEndDate != null && dueDate.isAfter(widget.courseEndDate!)) {
      context.showErrorToast("due_date_exceeds_course_end".tr());
      return;
    }

    widget.args.startDate = startDate.toIso8601String();
    widget.args.dueDate = dueDate.toIso8601String();
    setState(() {
      _lastIsNow = isNow;
    });

    if (widget.isEditMode) {
      context.read<AddExamCubit>().updateQuiz(
            quizId: widget.quizId!,
            body: {
              // Identifies the distribution to publish. `distributionIsDraft`
              // is the key the update endpoint reads — `isDraftDistribution`
              // (the name the details response uses) was silently ignored, so
              // sending a draft never took it out of draft.
              'courseQuizId': ?widget.courseQuizId,
              'distributionIsDraft': false,
              'startDate': widget.args.startDate,
              'name': widget.args.name,
              'description': widget.args.description,
              'isRandomize': widget.args.isRandomize,
              'contentQuestions': widget.args.contentQuestions,
              'questions': widget.args.questions,
              'courseIds': widget.args.courseIds,
              'numberOfDays': numberOfDays,
              'dueDate': widget.args.dueDate,
            },
          );
    } else {
      context.read<AddExamCubit>().createExam(args: widget.args);
    }
  }
}
