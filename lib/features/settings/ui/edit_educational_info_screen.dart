import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/complete_account/logic/teacher_subjects_cubit.dart';
import 'package:el_moasser_app/features/complete_account/ui/widgets/teaching_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/auth_manger.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/alert_model_widget.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../complete_account/ui/widgets/location_widget.dart';
import '../../directorates/logic/directorates_cubit.dart';
import '../../directorates/logic/directorates_states.dart';
import '../../divisions/logic/divisions_cubit.dart';
import '../../education_type/logic/education_type_cubit.dart';
import '../../educational_info/ui/educational_info_widget.dart';
import '../../governorates/logic/governorates_cubit.dart';
import '../../grades/logic/grades_cubit.dart';
import '../../../core/constants/app_enums.dart';
import '../../profile/logic/profile_cubit.dart';
import '../../register/logic/register_cubit.dart';
import '../../register/logic/register_state.dart';
import '../../schools/logic/schools_cubit.dart';
import '../../schools/logic/schools_states.dart';

class EditEducationalInfoScreen extends StatefulWidget {
  const EditEducationalInfoScreen({super.key});

  @override
  State<EditEducationalInfoScreen> createState() => _EditEducationalInfoScreenState();
}

class _EditEducationalInfoScreenState extends State<EditEducationalInfoScreen> {
  late final bool isTeacher;

  @override
  void initState() {
    super.initState();
    isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
    if (isTeacher) {
      context.read<TeacherSubjectsCubit>().loadSavedSubjects();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "education_information".tr()),
      body: SingleChildScrollView(
        padding: .all(edge),
        child: Column(
          crossAxisAlignment: .start,
          children: isTeacher
              ? [
                  SubTitleText(text: "change_educational_info".tr(), color: blue600, align: TextAlign.start),
                  SizedBox(height: edge / 2),
                  _buildLocationSection(hasPhone: true, usePoints: false),
                  SizedBox(height: edge),
                  const TeachingInformation(),
                ]
              : [
                  SubTitleText(text: "change_educational_info".tr(), color: blue600, align: TextAlign.start),
                  SizedBox(height: edge / 2),
                  EducationalInfoWidget(isEditing: true),
                  SizedBox(height: edge / 2),
                  Divider(color: blue100),
                  SizedBox(height: edge / 2),
                  TitleText(text: "additional_data".tr(), fontSize: 20, color: mainBlueColor),
                  SizedBox(height: edge / 2),
                  SubTitleText(text: "complete_your_data_hint".tr(), color: blue600, align: TextAlign.start),
                  SizedBox(height: edge / 2),
                  _buildLocationSection(hasPhone: false),
                ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge, right: edge, top: edge, bottom: edge * 2),
        child: BlocConsumer<RegisterCubit, RegisterStates>(
          listener: (con, state) {
            state.whenOrNull(
              error: (message, errors) {
                context.showErrorToast(message);
              },
              successUpdate: (response) {
                GetIt.I<AuthManager>().refreshTokenOnce();
                // The grade decides which ranking the student is placed in, and
                // that is computed server side, so the menu needs a refetch
                // rather than a re-read of the cached user. ProfileScreen loads
                // it in initState and nothing else does — and popping back does
                // not re-run initState, so the previous grade's rank and degree
                // stayed on screen until a tab switch rebuilt the page.
                context.read<ProfileCubit>().refreshAll(callProfile: true);
                context.pop();
              },
            );
          },
          builder: (con, state) {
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

  /// Resolved here rather than inside LocationWidget: that widget is shared with
  /// the complete-account and edit-child flows, which have no RegisterCubit
  /// above them, so it cannot watch this state itself.
  ///
  /// The keys from the rejected save are re-checked against the live selections
  /// on every rebuild instead of being replayed as-is. Changing the governorate
  /// clears the directorate and school, so a save right after it raises both
  /// messages at once — and they used to sit there unchanged while the user
  /// picked the missing values, since only another save could retire them.
  ///
  /// The three cubits are always in the tree in this order, error or not:
  /// dropping the wrappers when there is nothing to show would rebuild
  /// LocationWidget from scratch and its initState would reset the pickers.
  Widget _buildLocationSection({required bool hasPhone, bool usePoints = true}) {
    return BlocBuilder<RegisterCubit, RegisterStates>(
      builder: (context, state) {
        final errors = state.whenOrNull(validationErrors: (errors) => errors) ?? const <String>[];
        return BlocBuilder<DirectoratesCubit, DirectoratesStates>(
          builder: (context, _) {
            return BlocBuilder<SchoolsCubit, SchoolsStates>(
              builder: (context, _) {
                return LocationWidget(
                  hasPhone: hasPhone,
                  usePoints: usePoints,
                  directorateError: errors.contains("directorate_required") && !_hasDirectorate
                      ? "directorate_required".tr()
                      : null,
                  schoolError: errors.contains("school_required") && !_hasSchool
                      ? "school_required".tr()
                      : null,
                );
              },
            );
          },
        );
      },
    );
  }

  bool get _hasDirectorate => context.read<DirectoratesCubit>().selectedDirectorate != null;

  /// Mirrors the rule the cubit saves by: "Other" with no name typed is no
  /// school at all. Typing in that field runs through the schools cubit, so
  /// the message clears on the first character.
  bool get _hasSchool {
    final schools = context.read<SchoolsCubit>();
    final school = schools.selectedSchool;
    if (school == null) return false;
    if (schools.isOtherSchool(school)) return schools.customSchoolName.text.trim().isNotEmpty;
    return true;
  }

  bool _hasTeacherLocationChanged() {
    final user = UserUtilities().userDataForActiveAccount;
    final currentGovId = context.read<GovernoratesCubit>().selectedGovernorate?.id;
    final currentDirId = context.read<DirectoratesCubit>().selectedDirectorate?.id;
    final currentSchoolId = context.read<SchoolsCubit>().selectedSchool?.id;
    final currentSchoolName = context.read<SchoolsCubit>().customSchoolName.text;

    if (currentGovId != user?.govId) return true;
    if (currentDirId != user?.dirId) return true;
    if (currentSchoolId != user?.schoolId) return true;
    if (currentSchoolName != (user?.newSchool?.schoolName ?? '')) return true;

    return false;
  }

  void showSaveModel(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: false,
      isDismissible: false,
      context: context,
      builder: (con) {
        return AlertModelWidget(
          modalTitleKey: 'save_education_data',
          modalSubtitleKey: 'education_data_note',
          modalWarningKey: '',
          firstButtonFunction: () {
            con.pop().then((value) {
              if (!context.mounted) return;
              if (isTeacher) {
                if (!_hasTeacherLocationChanged()) {
                  context.pop();
                  return;
                }
                String? govId = context.read<GovernoratesCubit>().selectedGovernorate?.id;
                String? dirId = context.read<DirectoratesCubit>().selectedDirectorate?.id;
                String? schoolId = context.read<SchoolsCubit>().selectedSchool?.id;
                String? schoolName = context.read<SchoolsCubit>().customSchoolName.text;
                context.read<RegisterCubit>().editEducationalInfo(
                  govId: govId,
                  dirId: dirId,
                  schoolId: schoolId,
                  schoolName: schoolName,
                  hasDivision: false,
                );
              } else {
                String? educationTypeId = context.read<EducationTypeCubit>().selectedType?.id;
                String? gradeId = context.read<GradesCubit>().selectedGrade?.id;
                String? divisionId = context.read<DivisionsCubit>().selectedDivision?.id;
                String? govId = context.read<GovernoratesCubit>().selectedGovernorate?.id;
                String? dirId = context.read<DirectoratesCubit>().selectedDirectorate?.id;
                String? schoolId = context.read<SchoolsCubit>().selectedSchool?.id;
                String? schoolName = context.read<SchoolsCubit>().customSchoolName.text;
                context.read<RegisterCubit>().editEducationalInfo(
                  educationTypeId: educationTypeId,
                  gradeId: gradeId,
                  divisionId: divisionId,
                  govId: govId,
                  dirId: dirId,
                  schoolId: schoolId,
                  schoolName: schoolName,
                  hasDivision:
                      context.read<GradesCubit>().selectedGrade?.metaData?.systemList?.isNotEmpty ?? false,
                );
              }
            });
          },
          firstButtonTextKey: 'save',
        );
      },
    );
  }
}
