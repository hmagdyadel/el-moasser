import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/error_line.dart';
import 'package:el_moasser_app/features/register/logic/register_cubit.dart';
import 'package:el_moasser_app/features/register/logic/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../divisions/data/model/divisions_response.dart';
import '../../divisions/logic/divisions_cubit.dart';
import '../../divisions/logic/divisions_states.dart';
import '../../education_type/logic/education_type_cubit.dart';
import '../../education_type/logic/education_type_states.dart';
import '../../grades/logic/grades_cubit.dart';
import '../../grades/logic/grades_states.dart';
import '../../register/ui/widgets/selection_button.dart';
import '../../register/ui/widgets/selection_skeleton.dart';
import '../../systems/logic/systems_cubit.dart';
import '../../systems/logic/systems_states.dart';

class EducationalInfoWidget extends StatefulWidget {
  const EducationalInfoWidget({super.key , this.isEditing=false });
  final bool isEditing;
  @override
  State<EducationalInfoWidget> createState() => _EducationalInfoWidgetState();
}

class _EducationalInfoWidgetState extends State<EducationalInfoWidget> {
  late final EducationTypeCubit educationTypeCubit;

  late final GradesCubit gradeCubit;
  late final SystemsCubit systemCubit;
  late final DivisionsCubit divisionsCubit;
  late final RegisterCubit registerCubit;

  @override
  void initState() {
    super.initState();
    educationTypeCubit = context.read<EducationTypeCubit>();

    gradeCubit = context.read<GradesCubit>();
    systemCubit = context.read<SystemsCubit>();
    divisionsCubit = context.read<DivisionsCubit>();
    registerCubit = context.read<RegisterCubit>();

    //gradeCubit.resetSelection();
   // systemCubit.resetSelection();
    //divisionsCubit.resetSelection();
    getData();
    
  }
  void getData()async{
    educationTypeCubit.getEducationType(setOld: widget.isEditing);
    await gradeCubit.getGrades(setOld: widget.isEditing);
    if (widget.isEditing&&(gradeCubit.selectedGrade?.metaData?.systemList?.isNotEmpty ?? false)) {
    await  systemCubit.getSystem(setOld: widget.isEditing);
    } else {
      systemCubit.resetSelection();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildEducationTypeSection(),
        SizedBox(height: edge),
        _buildGradeSection(),
        SizedBox(height: edge),
        BlocBuilder<RegisterCubit, RegisterStates>(
          builder: (context, state) {
            return state.whenOrNull(
                validationErrors: (errors){
                  // Directorate and school belong to LocationWidget further down
                  // the page, and EditEducationalInfoScreen renders their errors
                  // beneath it. Skipping them here keeps each message next to the
                  // field it refers to, instead of showing it twice.
                  const locationKeys = {"directorate_required", "school_required"};
                  final shown = errors.where((e) => !locationKeys.contains(e)).toList();
                  if (shown.isEmpty) return const SizedBox.shrink();
                  return Column(
                    children: shown.map((errorKey){
                      return ErrorLine(text: errorKey.tr());
                    }).toList(),
                  );
                }
            )??SizedBox.shrink();
          },
        ),


      ],
    );
  }

  // Education Type Section
  Widget _buildEducationTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleText(
          text: "education_type".tr(),
          fontSize: 16,
          color: blue800,
          align: TextAlign.start,
        ),
        SizedBox(height: edge / 2),
        BlocBuilder<EducationTypeCubit, EducationTypeStates>(
          builder: (context, state) {
            if (state is LoadingEducationType || educationTypeCubit.eductionTypesList.isEmpty) {
              return const SelectionSkeleton(title: "education_type");
            }

            return Wrap(
              spacing: edge / 2,
              runSpacing: edge / 2,
              alignment: WrapAlignment.start,
              children: educationTypeCubit.eductionTypesList.map((
                educationType,
              ) {
                return SelectionButton(
                  text:
                      educationType.descriptions?.getNameByContext(context) ??
                      "text",
                  isSelected:
                      educationType.code ==
                      educationTypeCubit.selectedType?.code,
                  onTap: (){
                    educationTypeCubit.selectType(educationType);
                    registerCubit.validateEducationType(
                      educationTypeId: educationType.id,
                      gradeId: gradeCubit.selectedGrade?.id,
                    );
                  },
                );
              }).toList(),
            );
          },
        ),

      ],
    );
  }

  // Grade Section
  Widget _buildGradeSection() {
    return BlocBuilder<GradesCubit, GradesStates>(
      builder: (context, gradeState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BottomSheetButton(
              valueText: gradeCubit.selectedGrade?.descriptions
                  ?.getNameByContext(context),
              hint: "grade".tr(),
              title: "grade".tr(),
              sheetBuilder: (context) => BlocBuilder<GradesCubit, GradesStates>(
                builder: (context, innerState) {
                  return BottomSheetList(
                    value: gradeCubit.selectedGrade,
                    list: gradeCubit.gradesList,
                    onChange: (v) {
                      gradeCubit.selectGrade(v);
                  
                      context.pop().then((_) {
                        if (gradeCubit.selectedGrade?.metaData?.systemList?.isNotEmpty ?? false) {
                          systemCubit.getSystem(setOld: widget.isEditing);
                        } else {
                          systemCubit.resetSelection();
                        }
                      });

                      registerCubit.validateGrade(
                        gradeId: v?.id,
                        educationTypeId: educationTypeCubit.selectedType?.id,
                        hasDivision: v?.metaData?.systemList?.isNotEmpty ?? false,
                      );
                    },
                    loading: innerState is LoadingGrades,
                    titleHint: "grade_hint".tr(),
                  );
                },
              ),
            ),
            SizedBox(height: edge/2,),
            _buildSystemsSection(),
          ],
        );
      },
    );
  }

  // Systems Section
  Widget _buildSystemsSection() {
    return BlocBuilder<SystemsCubit, SystemsStates>(
      builder: (context, state) {
        if (state is LoadingSystems) {
          return SelectionSkeleton(title: "secondary_type".tr());
        }

        // Null safety check
        if (gradeCubit.selectedGrade?.metaData?.systemList == null) {
          return const SizedBox.shrink();
        }

        final filteredSystemsList = systemCubit.systemList
            .where(
              (obj) => gradeCubit.selectedGrade!.metaData!.systemList!.contains(
                obj.code,
              ),
            )
            .toList();

        if (filteredSystemsList.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge),
            TitleText(
              text: "secondary_type".tr(),
              fontSize: 16,
              color: blue800,
              align: TextAlign.start,
            ),
            SizedBox(height: edge / 4),
            Wrap(
              spacing: edge / 2,
              runSpacing: edge / 2,
              alignment: WrapAlignment.start,
              children: filteredSystemsList.map((system) {
                return SelectionButton(
                  text: system.descriptions?.getNameByContext(context) ?? "",
                  isSelected: systemCubit.selectedSystem?.code == system.code,
                  onTap: () {
                    systemCubit.selectSystem(system);
                    final divisionList =
                        systemCubit.selectedSystem?.metaData?.divisionsList ??
                        [];
                    if (divisionList.isNotEmpty) {
                      divisionsCubit.getDivisions(setOld: widget.isEditing);
                    } else {
                      divisionsCubit.resetSelection();
                    }
                  },
                );
              }).toList(),
            ),
            _buildDivisionsSection(),
          ],
        );
      },
    );
  }

  // Divisions Section
  Widget _buildDivisionsSection() {
    return BlocBuilder<DivisionsCubit, DivisionsStates>(
      builder: (context, state) {
        if (state is LoadingDivisions) {
          return SelectionSkeleton(title: "department".tr());
        }

        if (divisionsCubit.divisionList.isEmpty) {
          return const SizedBox.shrink();
        }

        final filteredDivisions = divisionsCubit.divisionList
            .where(_shouldShowDivision)
            .toList();

        if (filteredDivisions.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge),
            TitleText(
              text: "department".tr(),
              fontSize: 16,
              color: blue800,
              align: TextAlign.start,
            ),
            SizedBox(height: edge / 4),
            Wrap(
              spacing: edge / 2,
              runSpacing: edge / 2,
              alignment: WrapAlignment.start,
              children: filteredDivisions.map((division) {
                return SelectionButton(
                  text: division.descriptions?.getNameByContext(context) ?? "",
                  isSelected: divisionsCubit.selectedDivision?.code == division.code,
                  onTap: () {
                    divisionsCubit.selectDivision(division);
                    registerCubit.validateDivision(
                      divisionId: division.id,
                      gradeId: gradeCubit.selectedGrade?.id,
                      educationTypeId: educationTypeCubit.selectedType?.id,
                      hasDivision: context.read<GradesCubit>().selectedGrade?.metaData?.systemList?.isNotEmpty??false,
                    );
                  },
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  // Helper method to filter divisions
  bool _shouldShowDivision(DivisionsModel division) {
    return division.metaData?.system == 'all' ||
        division.metaData?.system == systemCubit.selectedSystem?.code;
  }
}
