import 'package:el_moasser_app/features/directorates/logic/directorates_cubit.dart';
import 'package:el_moasser_app/features/divisions/logic/divisions_cubit.dart';
import 'package:el_moasser_app/features/education_type/logic/education_type_cubit.dart';
import 'package:el_moasser_app/features/governorates/logic/governorates_cubit.dart';
import 'package:el_moasser_app/features/grades/logic/grades_cubit.dart';
import 'package:el_moasser_app/features/schools/logic/schools_cubit.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/complete_account/ui/widgets/location_widget.dart';
import 'package:el_moasser_app/features/educational_info/ui/educational_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/alert_model_widget.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/image_upload_widget.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../general_analytics/logic/general_analytics_cubit.dart';
import '../../../../core/constants/app_enums.dart';
import '../../../register/logic/register_cubit.dart';
import '../../../register/logic/register_state.dart';
import '../../../register/ui/widgets/personal_information.dart';

import '../../../login/data/models/login_response.dart';
import '../../../../features/persons/logic/persons_cubit.dart';
import '../../../subjects/logic/subject_cubit.dart';

class EditChildInfoScreen extends StatefulWidget {
  const EditChildInfoScreen({super.key});

  @override
  State<EditChildInfoScreen> createState() => _EditChildInfoScreenState();
}

class _EditChildInfoScreenState extends State<EditChildInfoScreen> {
  XFile? selectedImage;

  void _onImageSelected(XFile? image) {
    selectedImage = image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "edit_child_data".tr()),
      body: Padding(
        padding: .all(edge),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubTitleText(text: "update_required_data".tr(), color: blue900, fontSize: 16),
              SizedBox(height: edge*0.4),
              ImageUploadWidget(
                onImageSelected: _onImageSelected,
                currentImage: UserUtilities().activeChildForParent?.profileImage,
              ),
              SizedBox(height: edge),
              PersonalInformation(setOldData: true,userType: UserTypeEnum.student),
              SizedBox(height: edge*0.4),
              EducationalInfoWidget(isEditing: true),
              LocationWidget(hasPhone: false),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge, right: edge, top: edge, bottom: edge * 2),
        child: BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (context, state) {
            state.whenOrNull(
              error: (message, errors) {
                context.showErrorToast(message);
              },
              successUpdate: (response) {
                if (response is UserDataModel) {
                  UserUtilities().activeChildForParent = response;
                  context.read<PersonsCubit>().refreshChildData(response);
                  context.read<GeneralAnalyticsCubit>().getGeneralStatistics(
                    termKey: context.read<SubjectCubit>().selectedTerm,
                  );
                }
                context.pop();
              },
            );
          },
          builder: (context, state) {
            return GoButton(
              fun: () {
                showSaveModel(context);
              },
              titleKey: "save_changes".tr(),
              loaderColor: Colors.white,
              loading: state is Loading,
            );
          },
        ),
      ),
    );
  }

  void showSaveModel(BuildContext con) {
    showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
      context: context,
      builder: (context) {
        return AlertModelWidget(
          modalTitleKey: 'save_changes',
          modalSubtitleKey: 'want_to_save',
          modalWarningKey: '',
          firstButtonFunction: () {
            context.pop().then((value) {
              if (!con.mounted) return;
              final educationTypeId = con.read<EducationTypeCubit>().selectedType?.id;
              final gradeId = con.read<GradesCubit>().selectedGrade?.id;
              final divisionId = con.read<DivisionsCubit>().selectedDivision?.id;
              final govId = con.read<GovernoratesCubit>().selectedGovernorate?.id;
              final dirId = con.read<DirectoratesCubit>().selectedDirectorate?.id;
              final schoolId = con.read<SchoolsCubit>().selectedSchool?.id;
              final schoolName = con.read<SchoolsCubit>().customSchoolName.text;
              final hasDivision = con.read<GradesCubit>().selectedGrade?.metaData?.systemList?.isNotEmpty ?? false;

              con.read<RegisterCubit>().editPersonalInfo(
                    photo: selectedImage,
                    educationTypeId: educationTypeId,
                    gradeId: gradeId,
                    divisionId: divisionId,
                    govId: govId,
                    dirId: dirId,
                    schoolId: schoolId,
                    schoolName: schoolName,
                    hasDivision: hasDivision,
                  );
            });
          },
          firstButtonTextKey: 'save',
        );
      },
    );
  }
}
