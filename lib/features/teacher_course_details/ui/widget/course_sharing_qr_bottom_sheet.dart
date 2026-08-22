import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showCourseSharingQrBottomSheet(BuildContext context, TeacherCoursesModel teacherCourse) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _CourseSharingQrBottomSheet(teacherCourse: teacherCourse),
  );
}

class _CourseSharingQrBottomSheet extends StatelessWidget {
  final TeacherCoursesModel teacherCourse;
  const _CourseSharingQrBottomSheet({required this.teacherCourse});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: 0.8.sh,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: SingleChildScrollView(
          child: Container(
              color: whiteColor,
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: edge),
                  XButton(
                    onTap: () => context.pop(),
                  ),
                  SizedBox(height: edge * 0.2),
                  Center(
                    child: TitleText(
                      text: "course_qr".tr(),
                      color: mainBlueColor,
                      fontSize: 24,
                    ),
                  ),
                  SizedBox(height: edge * 0.7),
                  Center(
                    child: Container(
                      width: 270,
                      height: 220,
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(radiusInput),
                        child: QrImageView(
                          data: teacherCourse.code ?? "",
                          version: QrVersions.auto,
                          backgroundColor: Colors.white,
                          eyeStyle: QrEyeStyle(
                            eyeShape: QrEyeShape.square,
                            color: blue900,
                          ),
                          errorCorrectionLevel: QrErrorCorrectLevel.H,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: edge),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: edge * 0.7),
                    child: SubTitleText(
                      text: "course_qr_description".tr(),
                      align: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: edge * 0.85),
                  Container(
                    padding: .all(edge * 0.8),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: .circular(radiusInput),
                    ),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              SubTitleText(
                                text: "course_code".tr(),
                                color: blue800,
                                fontSize: 16,
                              ),
                              TitleText(
                                text: teacherCourse.code ?? "",
                                color: blue800,
                                fontSize: 20,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: edge),
                        PressScale(
                          onTap: () {

                            final code = teacherCourse.code ?? "";
                            debugPrint('code: $code');
                            Clipboard.setData(ClipboardData(text: code));
                            context.showSuccessToast("copied".tr());
                          },
                          child: Container(
                            padding: .all(edge * 0.8),
                            decoration: BoxDecoration(
                              color: secBlueColor,
                              borderRadius: .circular(radiusInput),
                            ),
                            child: SvgPicture.asset(
                              Assets.svgsCopyIcon,
                              colorFilter: ColorFilter.mode(
                                mainBlueColor,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: edge * 2),
                ],
              )),
        ),
      ),
    );
  }
}
