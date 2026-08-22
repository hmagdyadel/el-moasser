import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/route_arguments.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/loader.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/model/create_homework_request.dart';
import '../../data/model/edit_homework_request.dart';
import '../../logic/homework_cubit.dart';
import '../../logic/homework_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showSendHomeworkBottomSheet(BuildContext context, {required SendHomeworkArgs args}) {
  final cubit = context.read<HomeworkCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: _SendHomeworkBottomSheet(args: args),
    ),
  );
}

class _SendHomeworkBottomSheet extends StatefulWidget {
  final SendHomeworkArgs args;

  const _SendHomeworkBottomSheet({required this.args});

  @override
  State<_SendHomeworkBottomSheet> createState() => _SendHomeworkBottomSheetState();
}

class _SendHomeworkBottomSheetState extends State<_SendHomeworkBottomSheet> {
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
    return BlocConsumer<HomeworkCubit, HomeworkStates>(
      listener: (context, state) {
        state.maybeWhen(
          createSuccess: () {
            // Capture the navigator so the two pops are deterministic even
            // after the bottom sheet's own context is torn down.
            final navigator = Navigator.of(context);
            navigator.pop();       // close this bottom sheet
            navigator.pop(true);   // close the create/edit screen, signaling
                                   // success so the homework list tab refreshes
          },
          error: (error) {
            context.showErrorToast(error);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);

        return PopScope(
          // Block back button / swipe-to-dismiss while a request is in flight.
          canPop: !isLoading,
          child: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius * 1.5),
              topRight: Radius.circular(radius * 1.5),
            ),
            // AbsorbPointer swallows every touch inside the sheet while loading,
            // so no button (close, send, schedule) can be tapped again until the
            // API responds.
            child: AbsorbPointer(
            absorbing: isLoading,
            child: Container(
              padding: EdgeInsets.all(edge),
              color: whiteColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  XButton(
                    onTap: () {
                      if (!isLoading) context.pop();
                    },
                  ),
                  SizedBox(height: edge * 0.6),
                  TitleText(text: "send_homework".tr(), fontSize: 18, color: blue800),
                  SizedBox(height: edge * 0.4),
                  PressScale(
                    onTap: () {
                      if (!isLoading) _submit(isNow: true);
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
                          Row(
                            children: [
                              Expanded(
                                child: TitleText(text: "send_assignment_now".tr(), fontSize: 16, color: blue900,align: .start,),
                              ),
                              if (isLoading && _lastIsNow == true) ...[
                                SizedBox(width: edge * 0.5),
                                Loader(color: mainBlueColor, size: 16),
                              ],
                            ],
                          ),
                          SizedBox(height: edge * 0.5),
                          SubTitleText(
                            text: "send_assignment_now_hint".tr(),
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
                        TitleText(text: "schedule_assignment".tr(), fontSize: 16, color: blue900),
                        SizedBox(height: edge * 0.5),
                        SubTitleText(
                          text: "schedule_assignment_hint".tr(),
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
                                    lastDate: DateTime.now().add(const Duration(days: 365)),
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
                                if (!isLoading) _submit(isNow: false);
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
                                      ? Loader(color: Colors.white, size: 16)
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

    final DateTime startDate = isNow ? DateTime.now().add(const Duration(seconds: 2)) : _selectedStartDate!;

    setState(() {
      _lastIsNow = isNow;
    });

    if (widget.args.isEditMode) {
      final req = EditHomeworkRequest(
        name: widget.args.name,
        description: widget.args.description,
        attachment: widget.args.attachment,
        courseId: widget.args.singleCourseId,
        startDate: DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(startDate),
        numberOfDays: numberOfDays,
        isDraft: false,
        isDeleted: false,
        isArchived: false,
      );
      context.read<HomeworkCubit>().editHomework(widget.args.assignmentId!, req);
    } else if (widget.args.isResendMode) {
      final req = CreateHomeworkRequest(
        name: widget.args.name,
        description: widget.args.description,
        attachment: widget.args.attachment,
        courseIds: widget.args.courseIds,
        startDate: DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(startDate),
        numberOfDays: numberOfDays,
        isDraft: false,
      );
      context.read<HomeworkCubit>().resendHomework(widget.args.assignmentId!, req);
    } else {
      final req = CreateHomeworkRequest(
        name: widget.args.name,
        description: widget.args.description,
        attachment: widget.args.attachment,
        courseIds: widget.args.courseIds,
        startDate: DateFormat("yyyy-MM-ddTHH:mm:ss.SSS'Z'").format(startDate),
        numberOfDays: numberOfDays,
        isDraft: false,
      );
      context.read<HomeworkCubit>().createHomework(req);
    }
  }
}
