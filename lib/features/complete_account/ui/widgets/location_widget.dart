import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../directorates/logic/directorates_cubit.dart';
import '../../../directorates/logic/directorates_states.dart';
import '../../../fraction_progress/logic/progress_cubit.dart';
import '../../../governorates/logic/governorates_cubit.dart';
import '../../../governorates/logic/governorates_status.dart';
import '../../../login/data/models/login_response.dart';
import '../../../schools/logic/schools_cubit.dart';
import '../../../schools/logic/schools_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LocationWidget extends StatefulWidget {
  const LocationWidget({
    super.key,
    required this.hasPhone,
    this.usePoints = true,
    this.directorateError,
    this.schoolError,
  });

  final bool hasPhone;
  final bool usePoints;

  /// Already-translated messages shown under the directorate / school fields.
  /// The widget has no validator of its own — it is shared by flows that
  /// validate in different places — so the owner passes the text down and is
  /// responsible for dropping it once the field is filled.
  final String? directorateError;
  final String? schoolError;

  @override
  State<LocationWidget> createState() => _LocationWidgetState();
}

class _LocationWidgetState extends State<LocationWidget> {
  late final GovernoratesCubit governoratesCubit;

  late final DirectoratesCubit directorateCubit;

  late final SchoolsCubit schoolsCubit;

  late final CompletionProgressCubit completionProgressCubit;

  late final bool hadGov;
  late final bool hadDir;
  bool? hadSchool;
  final UserDataModel? user = (UserUtilities().loginData?.userData.userType == 'parent')
      ? UserUtilities().activeChildForParent
      : UserUtilities().userDataForActiveAccount;
  late final bool isPhoneVerified;

  @override
  void initState() {
    super.initState();
    hadSchool = false;
    governoratesCubit = context.read<GovernoratesCubit>();
    directorateCubit = context.read<DirectoratesCubit>();
    schoolsCubit = context.read<SchoolsCubit>();
    completionProgressCubit = context.read<CompletionProgressCubit>();

    isPhoneVerified = user?.isPhoneVerified ?? false;

    hadGov = user?.govId != null;
    hadDir = user?.dirId != null;
    hadSchool = user?.schoolId != null;

    governoratesCubit.getGovernorates();

    // Pre-fill cubits if user has saved data
    if (user?.governorate != null) {
      governoratesCubit.preSelect(user!.governorate!);
    } else {
      governoratesCubit.resetSelection();
    }

    if (user?.directorate != null) {
      directorateCubit.preSelect(user!.directorate!);
      // Also fetch the directorates list for this gov so user can change
      if (user?.govId != null) {
        directorateCubit.getDirectorates(user!.govId!);
      }
    } else {
      directorateCubit.resetSelection();
    }

    if (user?.school != null) {
      schoolsCubit.preSelect(user!.school!);
      // Also fetch schools list so user can change
      if (user?.dirId != null) {
        schoolsCubit.getSchools(user!.dirId!);
      }
    } else if (user?.newSchool != null) {
      // User previously chose "Other" and entered a custom school name
      schoolsCubit.preSelectOther(user!.newSchool!.schoolName ?? "");
      // Fetch schools list so autocomplete works if user wants to change
      if (user?.dirId != null) {
        schoolsCubit.getSchools(user!.dirId!);
      }
    } else {
      schoolsCubit.resetSelection();
      // If directorate is set but school is not, still fetch schools
      // so the bottom sheet isn't empty when user taps school field
      if (user?.dirId != null) {
        schoolsCubit.getSchools(user!.dirId!);
      }
    }
    if (widget.usePoints) {
      completionProgressCubit.update(
        hasGov: hadGov,
        hasDir: hadDir,
        hasSchool: hadSchool ?? false,
        hasPhone: widget.hasPhone ? isPhoneVerified : false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //gov
        BlocBuilder<GovernoratesCubit, GovernoratesStates>(
          builder: (context, state) {
            return BottomSheetButton(
              valueText: (governoratesCubit.selectedGovernorate?.descriptions)?.getNameByContext(context),
              hint: "governorate_hint".tr(),
              title: "governorate".tr(),
              pointCount: (widget.usePoints && !(hadGov)) ? 5 : null,
              sheetBuilder: (context) => BlocBuilder<GovernoratesCubit, GovernoratesStates>(
                builder: (context, state2) {
                  return BottomSheetList(
                    value: governoratesCubit.selectedGovernorate,
                    list: governoratesCubit.governoratesList,
                    onChange: (gov) {
                      governoratesCubit.selectGovernorate(gov);
                      directorateCubit.resetSelection();
                      directorateCubit.getDirectorates(gov.id);
                      schoolsCubit.resetSelection();
                      completionProgressCubit.update(
                        hasPhone: widget.hasPhone ? isPhoneVerified : false,

                        hasGov: true,
                        hasDir: directorateCubit.selectedDirectorate != null,
                        hasSchool: schoolsCubit.selectedSchool != null,
                      );
                      context.pop();
                    },
                    loading: state2 is LoadingGovernorates,
                    titleHint: "governorate_hint".tr(),
                  );
                },
              ),
            );
          },
        ),

        SizedBox(height: edge * 0.8),

        //Directorate
        BlocBuilder<DirectoratesCubit, DirectoratesStates>(
          builder: (context, state) {
            return BottomSheetButton(
              valueText: (directorateCubit.selectedDirectorate?.descriptions)?.getNameByContext(context),
              hint: "directorate_hint".tr(),
              title: "directorate".tr(),
              pointCount: (widget.usePoints && !(hadDir)) ? 5 : null,
              canOpen: governoratesCubit.selectedGovernorate != null,
              sheetBuilder: (context) => BlocBuilder<DirectoratesCubit, DirectoratesStates>(
                builder: (context, state2) {
                  return BottomSheetList(
                    value: directorateCubit.selectedDirectorate,
                    list: directorateCubit.directoratesList,

                    //hint: "directorate".tr(),
                    onChange: (v) {
                      directorateCubit.selectDirectorate(v);
                      schoolsCubit.resetSelection();
                      schoolsCubit.getSchools(v.id);
                      completionProgressCubit.update(
                        hasPhone: widget.hasPhone ? isPhoneVerified : false,

                        hasGov: governoratesCubit.selectedGovernorate != null,
                        hasDir: true,
                        hasSchool: schoolsCubit.selectedSchool != null,
                      );
                      context.pop();
                    },
                    loading: state2 is LoadingDirectorates,
                    titleHint: "directorate_hint".tr(),
                  );
                },
              ),
            );
          },
        ),

        if (widget.directorateError != null) ErrorLine(text: widget.directorateError!),

        SizedBox(height: edge * 0.8),

        // School
        BlocBuilder<SchoolsCubit, SchoolsStates>(
          builder: (context, state) {

            return BottomSheetButton(
              valueText: (schoolsCubit.selectedSchool?.descriptions)?.getNameByContext(context),
              hint: "school_hint".tr(),
              title: "school".tr(),
              pointCount: (widget.usePoints && !(hadSchool ?? false)) ? 5 : null,
              canOpen: directorateCubit.selectedDirectorate != null,
              sheetBuilder: (context) => BlocBuilder<SchoolsCubit, SchoolsStates>(
                builder: (context, state2) {
                  return BottomSheetList(
                    value: schoolsCubit.selectedSchool,
                    list: schoolsCubit.schoolsList,
                    onChange: (v) {
                      schoolsCubit.selectSchools(v);
                      completionProgressCubit.update(
                        hasPhone: widget.hasPhone ? isPhoneVerified : false,

                        hasGov: governoratesCubit.selectedGovernorate != null,
                        hasDir: directorateCubit.selectedDirectorate != null,
                        hasSchool:
                            schoolsCubit.selectedSchool != null &&
                            !schoolsCubit.isOtherSchool(schoolsCubit.selectedSchool),
                      );
                      context.pop();
                    },
                    loading: state2 is LoadingSchoolss,
                    titleHint: "school_hint".tr(),
                  );
                },
              ),
            );
          },
        ),

        BlocBuilder<SchoolsCubit, SchoolsStates>(
          builder: (context, state) {
            if (!schoolsCubit.showCustomSchoolInput) {
              return const SizedBox.shrink();
            }
            return Column(
              children: [
                SizedBox(height: edge * 0.8),
                InputText(
                  title: "school_name".tr(),
                  hint: "school_hint".tr(),
                  keyboardType: TextInputType.name,
                  controller: schoolsCubit.customSchoolName,
                  label: Container(
                    padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.25),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: thirdOrangeColor,
                      borderRadius: BorderRadius.circular(radius),
                    ),
                    child: SubTitleText(text: "in_reviewing".tr(), fontSize: 12, color: mainOrangeColor),
                  ),
                  onChanged: (v) {
                    schoolsCubit.filterSchools(v);
                    completionProgressCubit.update(
                      hasPhone: widget.hasPhone ? isPhoneVerified : false,

                      hasGov: governoratesCubit.selectedGovernorate != null,
                      hasDir: directorateCubit.selectedDirectorate != null,
                      hasSchool: false,
                    );
                  },
                ),
                // ── Autocomplete suggestions ─────────────────────
                if (schoolsCubit.filteredSchools.isNotEmpty)
                  Container(
                    margin: EdgeInsets.only(top: edge * 0.4),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                      border: Border.all(color: blue100),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(vertical: edge * 0.4),
                      itemCount: schoolsCubit.filteredSchools.length > 5
                          ? 5 // cap suggestions at 5
                          : schoolsCubit.filteredSchools.length,
                      separatorBuilder: (_, _) =>
                          Divider(height: 1, color: blue200, indent: edge, endIndent: edge),
                      itemBuilder: (context, index) {
                        final school = schoolsCubit.filteredSchools[index];
                        return PressScale(
                          onTap: () {
                            // Option A: switch selection to the real school
                            schoolsCubit.selectFromAutocomplete(school);
                            completionProgressCubit.update(
                              hasPhone: widget.hasPhone ? isPhoneVerified : false,

                              hasGov: governoratesCubit.selectedGovernorate != null,
                              hasDir: directorateCubit.selectedDirectorate != null,
                              hasSchool: true,
                            );
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.4),
                            child: SubTitleText(
                              text: (school.descriptions)?.getNameByContext(context) ?? "",
                              fontSize: 14,
                              color: blue700,
                              align: TextAlign.start,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                if (schoolsCubit.isOtherSchool(schoolsCubit.selectedSchool)) ...[
                  SizedBox(height: edge * 0.8),
                  Container(
                    width: width.w,
                    padding: EdgeInsets.symmetric(vertical: edge / 2, horizontal: edge),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: secOrangeColor,
                      borderRadius: BorderRadius.circular(radiusInput),
                      border: Border.all(color: mainOrangeColor),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleText(
                                text: "school_in_reviewing".tr(),
                                fontSize: 14,
                                color: mainOrangeColor,
                              ),
                              SizedBox(height: edge * 0.2),
                              SubTitleText(
                                text: "school_in_reviewing_hint".tr(),
                                fontSize: 14,
                                color: blue500,
                              ),
                            ],
                          ),
                        ),
                        SvgPicture.asset("$svgsUrl/in_reviewing.svg", width: 40, height: 40),
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),

        // Sits after the custom-name input rather than before it, so an
        // "Other" school with no name typed still reads as being about the
        // field directly above the message.
        if (widget.schoolError != null) ErrorLine(text: widget.schoolError!),
      ],
    );
  }
}
