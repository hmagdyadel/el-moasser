import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';
import '../../logic/course_student_details_cubit.dart';
import '../../logic/course_student_details_states.dart';

void showSendStudentParentNotificationBottomSheet({
  required BuildContext context,
  required String userType,
  required String studentId,
  required String courseId,

}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,

    // Pass the cubit from the parent context into the sheet's context
    builder: (_) => BlocProvider.value(
      value: context.read<CourseStudentDetailsCubit>(),
      child: _SendStudentParentNotificationBottomSheet(userType: userType, studentId: studentId, courseId: courseId,),
    ),

  );
}

class _SendStudentParentNotificationBottomSheet extends StatefulWidget {
  final String userType;
  final String studentId;
  final String courseId;

  const _SendStudentParentNotificationBottomSheet({required this.userType,required this. studentId,
    required this. courseId,});

  @override
  State<_SendStudentParentNotificationBottomSheet> createState() =>
      _SendStudentParentNotificationBottomSheetState();
}

class _SendStudentParentNotificationBottomSheetState
    extends State<_SendStudentParentNotificationBottomSheet> {
  late final cubit=context.read<CourseStudentDetailsCubit>();
  final TextEditingController _controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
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
              XButton(onTap: () => context.pop(), iconColor: mainBlueColor),
              SizedBox(height: edge * 0.4),
              TitleText(
                text: widget.userType == "parent"
                    ? "send_notification_to_parent".tr()
                    : "send_notification_to_student".tr(),
                color: mainBlueColor,
                fontSize: 16,
              ),
              SizedBox(height: edge * 0.4),
              SubTitleText(
                text: "notification_content_hint".tr(),
                align: TextAlign.start,
                color: blue800,
                fontSize: 16,
              ),
              SizedBox(height: edge * 0.9),
              InputText(
                maxLine: 9,
                hint: "notification_content".tr(),
                controller: _controller,
                onChanged: (c)=>setState(() {

                }),
              ),
              SizedBox(height: edge * 1.3),
              BlocConsumer<CourseStudentDetailsCubit,CourseStudentDetailsStates>(
                listener: (context,state){
                  state.whenOrNull(
                    successNotify: () {
                      context.pop();
                      context.showSuccessToast("notification_sent_successfully".tr());
                    },
                    errorNotify: (message) {
                      context.showErrorToast(message);
                    },
                  );
                },
                  builder: (context,state){
                return GoButton(
                  fun: () {
                    cubit.notifyPerson(
                        personType: widget.userType,
                        message: _controller.text,
                        studentId:widget.studentId,
                        courseId: widget.courseId
                    );
                  //  widget.userType, _controller.text
                  },
                  titleKey: "send_notification_action".tr(),
                  btColor: mainBlueColor,
                  textColor: whiteColor,
                  loading: state is LoadingSendingNotify,
                  enable:_controller.text.isNotEmpty ,
                );
              }),
              SizedBox(height: edge),
            ],
          ),
        ),
      ),
    );
  }
}
