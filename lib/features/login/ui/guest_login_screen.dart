import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/login/logic/login_cubit.dart';
import 'package:el_moasser_app/features/systems/logic/systems_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../divisions/logic/divisions_cubit.dart';
import '../../education_type/logic/education_type_cubit.dart';
import '../../educational_info/ui/educational_info_widget.dart';
import '../../grades/logic/grades_cubit.dart';
import '../logic/login_state.dart';

class GuestLoginScreen extends StatefulWidget {
  const GuestLoginScreen({super.key});

  @override
  State<GuestLoginScreen> createState() => _GuestLoginScreenState();
}

class _GuestLoginScreenState extends State<GuestLoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(title: "login_as_guest".tr(), backBt: true, backGroundColor: whiteColor),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(edge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            //title description
            SubTitleText(text: "guest_login_description".tr(), color: blue600, align: TextAlign.start),
            SubTitleText(text: "guest_login_description_two".tr(), color: blue600, align: TextAlign.start),

            SizedBox(height: edge * 2),

            EducationalInfoWidget(),
          ],
        ),
      ),
      bottomNavigationBar: BlocConsumer<LoginCubit, LoginState>(
        builder: (context, state) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge),
            child: GoButton(
              fun: () {
                if (context.read<EducationTypeCubit>().selectedType?.id == null || context.read<GradesCubit>().selectedGrade?.id == null) {
                  context.showErrorToast("select_grade_education".tr());
                } else {
                  if((context.read<GradesCubit>().selectedGrade!.metaData?.systemList?.isNotEmpty??false)&&context.read<SystemsCubit>().selectedSystem==null){
                    context.showErrorToast("divisionId_required".tr());
                  }
                  else{
                    context.read<LoginCubit>().loginGuest(
                      divisionId: context.read<DivisionsCubit>().selectedDivision?.id,
                      eduGradeId: context.read<GradesCubit>().selectedGrade?.id,
                      educationType: context.read<EducationTypeCubit>().selectedType?.id,
                    );
                  }
                }
              },
              titleKey: "browse_subjects".tr(),
              loading: state is LoadingLogin,
            ),
          );
        },
        listener: (context, current) {
          current.whenOrNull(
            error: (error) {
              context.showErrorToast(error.errorMessage ?? "");
            },
            success: (data) {
              context.pushNamedAndRemoveUntil(Routes.landingScreen, predicate: false);
            },
          );
        },
      ),
    );
  }
}
