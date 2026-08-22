import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/features/education_type/logic/education_type_cubit.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:el_moasser_app/features/register/logic/register_cubit.dart';
import 'package:el_moasser_app/features/register/logic/register_state.dart';
import 'package:el_moasser_app/features/systems/logic/systems_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/models/success_screen_arguments.dart';
import '../../../../core/routing/direction_routing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/services/navigation_service.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../generated/assets.dart';
import '../../../divisions/logic/divisions_cubit.dart';
import '../../../educational_info/ui/educational_info_widget.dart';
import '../../../grades/logic/grades_cubit.dart';
import '../../../register/ui/widgets/personal_information.dart';

class CreateChildAccount extends StatefulWidget {
  const  CreateChildAccount({super.key});

  @override
  State<CreateChildAccount> createState() => _CreateChildAccountState();
}

class _CreateChildAccountState extends State<CreateChildAccount> {
  XFile? selectedImage;
  late final cubit = context.read<RegisterCubit>();
  late final gradeCubit = context.read<GradesCubit>();
  late final educationTypeCubit = context.read<EducationTypeCubit>();
  late final divisionsCubit = context.read<DivisionsCubit>();
  late final systemCubit = context.read<SystemsCubit>();
  @override
  void initState() {
    gradeCubit.resetSelection();
    educationTypeCubit.resetSelection();
    divisionsCubit.resetSelection();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "create_student_account".tr()),
      body: SingleChildScrollView(
        padding: .all(edge),
        child: Column(
          children: [
            PersonalInformation(setOldData: false,userType: UserTypeEnum.student,),
            SizedBox(height: edge),
            EducationalInfoWidget(),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge, right: edge, top: edge, bottom: edge * 2),
        child: BlocConsumer<RegisterCubit, RegisterStates>(
          builder: (context, state) {
            return GoButton(
              fun: () async {
                cubit.registerForChild(educationTypeId: educationTypeCubit.selectedType?.id, gradeId: gradeCubit.selectedGrade?.id, hasDivision: context.read<GradesCubit>().selectedGrade?.metaData?.systemList?.isNotEmpty ?? false, divisionId: divisionsCubit.selectedDivision?.id);


              },
              titleKey: "register".tr(),
              loaderColor: Colors.white,
              loading: state is Loading,
            );
          },
          listener: (context, state){
            state.whenOrNull(
              successAddChild: (response){
                response as UserDataModel;
                UserUtilities().activeChildForParent=response;
                context.pushNamedAndRemoveUntil(
                  Routes.successScreen,
                  slideDirection: SlideDirection.bottomToTop,
                  predicate: false,
                  arguments: SuccessScreenArguments(
                    headTitle: "congratulations".tr(),
                    lottieUrl: Assets.lottieFilesAccountCreatedSuccessfully,
                    title: "account_created_successfully".tr(),
                    subtitle: "account_created_successfully_hint".tr(),
                    buttonText: "completingInformation".tr(),
                    fun: () {
                      NavigationService.navigatorKey.currentContext?.pushNamedAndRemoveUntil(
                        Routes.completeRegistrationInformation,
                        predicate: false,
                        arguments: false
                      );
                    },
                  ),
                );
              }
            );
          },
        ),
      ),
    );
  }
}
