import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text_with_action.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/student_courses_cubit.dart';
import '../../logic/student_courses_state.dart';

class JoinCourseBottomSheet extends StatefulWidget {
  const JoinCourseBottomSheet({super.key});

  @override
  State<JoinCourseBottomSheet> createState() => _JoinCourseBottomSheetState();
}

class _JoinCourseBottomSheetState extends State<JoinCourseBottomSheet> {
  final TextEditingController _courseCodeController = TextEditingController();

  @override
  void dispose() {
    _courseCodeController.dispose();
    super.dispose();
  }

  void _getBarcode() async {
    String result = await context.pushNamed(
      Routes.barcodeScannerView,
      arguments: "scan_qr_barcode_hint_join_course".tr(),
    );
    if (result.isNotEmpty && mounted) {
      final successMessage = await context.read<StudentCoursesCubit>().joinCourse(result);
      if (successMessage != null && mounted) {
        context.pop();
        context.showSuccessToast(successMessage);
      }
    }
  }

  void _submitCode() async {
    final code = _courseCodeController.text.trim();
    if (code.isNotEmpty) {
      final successMessage = await context.read<StudentCoursesCubit>().joinCourse(code);
      if (successMessage != null && mounted) {
        context.pop();
        context.showSuccessToast(successMessage);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: DraggableScrollableSheet(
        initialChildSize: keyboardHeight > 0 ? 0.8 : 0.35,
        minChildSize: 0.35,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                XButton(
                  onTap: () {
                    context.pop();
                  },
                ),
                SizedBox(height: edge * 0.6),
                Row(
                  children: [
                    TitleText(
                      text: 'add_new_course_student'.tr(),
                      color: mainBlueColor,
                      fontSize: 24,
                    ),
                  ],
                ),
                SizedBox(height: edge),
                Container(
                  padding: EdgeInsets.all(edge * 0.6),
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInput),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SubTitleText(
                        text: 'add_new_course_hint_student'.tr(),
                        color: blue800,
                        fontSize: 14,
                        align: TextAlign.start,
                      ),
                      SizedBox(height: edge * 0.6),
                      BlocBuilder<StudentCoursesCubit, StudentCoursesState>(
                        builder: (context, state) {
                          final isLoading = state.maybeWhen(
                            loading: () => true,
                            orElse: () => false,
                          );
                          final isError = state.maybeWhen(
                            error: (_) => true,
                            orElse: () => false,
                          );
                          final errorMessage = state.maybeWhen(
                            error: (msg) => msg,
                            orElse: () => null,
                          );

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: InputTextWithAction(
                                  hint: 'course_code_hint'.tr(),
                                  actionIcon: Assets.svgsAddChildAction,
                                  onActionTap: _submitCode,
                                  actionLoading: isLoading,
                                  controller: _courseCodeController,
                                  errorMessage: errorMessage,
                                  isError: isError,
                                  enable: !isLoading,
                                  keyboardType: TextInputType.text,
                                  onChanged: (value) {},
                                ),
                              ),
                              SizedBox(width: edge * 0.5),
                              GoButton.imageOnly(
                                fun: isLoading ? null : _getBarcode,
                                image: SvgPicture.asset(
                                  Assets.svgsAddNewChildChoices,
                                  width: 24,
                                  height: 24,
                                ),
                                w: 50,
                                hi: 50,
                                btColor: secBlueColor,
                                enable: !isLoading,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
