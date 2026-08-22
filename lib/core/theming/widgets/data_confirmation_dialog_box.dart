import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:el_moasser_app/core/di/dependency_injection.dart';
import 'package:el_moasser_app/core/networking/api_service.dart';
import 'package:dio/dio.dart';
import 'package:el_moasser_app/core/networking/api_error_handler.dart';

import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'x_button.dart';
import 'profile_image_widget.dart';

class DataConfirmationDialogBox extends StatefulWidget {
  const DataConfirmationDialogBox({
    super.key,
    required this.person,
    required this.isParent,
    this.isTeacher,
    required this.isLoading,
    this.courseId,
  });
  final UserDataModel person;
  final bool isParent;
  final bool? isTeacher;
  final bool isLoading;
  final String? courseId;
  @override
  State<DataConfirmationDialogBox> createState() =>
      _DataConfirmationDialogBoxState();
}

class _DataConfirmationDialogBoxState
    extends State<DataConfirmationDialogBox> {
  bool _isDialogLoading = false;

  Future<void> _sendInvite() async {
    setState(() => _isDialogLoading = true);
    try {
      final response = await getIt<ApiService>().inviteStudentToCourse(
        widget.courseId!,
        {"studentId": widget.person.id!},
      );
      if (response.isSuccess) {
        if (mounted) {
          Navigator.pop(context, true);
        }
      } else {
        if (mounted) {
          context.showErrorToast(response.errorMessage ?? "unexpected_error".tr());
        }
      }
    } on DioException catch (e) {
      final apiError = ErrorHandler.handle(e).apiErrorModel;
      if (mounted) {
        context.showErrorToast(apiError.displayMessage);
      }
    } catch (e) {
      // Never show a raw exception to the user; keep it in the log instead.
      debugPrint("Invite student failed: $e");
      if (mounted) {
        context.showErrorToast("unexpected_error".tr());
      }
    } finally {
      if (mounted) {
        setState(() => _isDialogLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      padding: EdgeInsets.only(
        left: edge,
        right: edge,
        top: edge,
        bottom: bottomInset + edge,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            XButton(onTap: () => Navigator.pop(context, false)),

            SizedBox(height: edge / 2, width: width.w),

            TitleText(
              text: "send_add_request".tr(),
              color: mainBlueColor,
            ),

             SizedBox(height: edge * 0.5),

            Container(
              width: width.w,
              decoration: BoxDecoration(
                color: blue50,
                borderRadius: .circular(radiusInput)
              ),
              padding: .all(edge),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    clipBehavior: Clip.antiAlias, // مهم عشان يقص كل المحتوى دائريًا
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: profileImageWidget(
                      widget.person.profileImage ?? '',
                      isMale: widget.person.gender?.toLowerCase() != 'female',
                      isTeacher: widget.isTeacher ?? widget.isParent,
                    ),
                  ),
                  SizedBox(height: edge/2,),
                  TitleText(text: widget.person.fullName??"",fontSize: 20,color: blue800,),
                  SizedBox(height: edge/2,),
                  SubTitleText(text:widget.isParent? "parent".tr():widget.person.grade?.descriptions?.getNameByContext(context)??"",fontSize: 16,color: blue600,),
                  SizedBox(height: edge/2,),
                  SubTitleText(text:widget.person.phoneNumber??"",fontSize: 16,color: blue600,),

                ],
              ),
            ),

          SizedBox(height: edge * 1.2),

            Row(
              mainAxisAlignment: .center,
              children: [
                SubTitleText(text:"confirm_send_request".tr(),fontSize: 16,color: blue600,),
              ],
            ),
            SizedBox(height: edge ),
            GoButton(
              fun: () async {
                if (widget.courseId != null) {
                  await _sendInvite();
                } else {
                  Navigator.pop(context, true);
                }
              },
              titleKey: "send_add_request".tr(),
              loading: widget.courseId != null ? _isDialogLoading : widget.isLoading,
            ),
            SizedBox(height: edge ),

          ],
        ),
      ),
    );
  }
}