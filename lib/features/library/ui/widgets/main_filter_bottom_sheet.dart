import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import 'filter_bottom_sheet_controller.dart';
import 'filter_row_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class MainFilterBottomSheet extends StatefulWidget {
  final LibraryFilters filters;
  final LibraryCubit cubit;

  const MainFilterBottomSheet({
    super.key,
    required this.filters,
    required this.cubit,
  });

  @override
  State<MainFilterBottomSheet> createState() => _MainFilterBottomSheetState();
}

class _MainFilterBottomSheetState extends State<MainFilterBottomSheet> {
  late FilterBottomSheetController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FilterBottomSheetController(
      filters: widget.filters,
      cubit: widget.cubit,
    );
  }
  Future<void> _onGradeTap() async {
    final result = await _controller.openGradeSheet(context);
    setState(() {
      _controller.selectedGradeValue = result; // null = "all"
      if (result == null ||
          !FilterBottomSheetController.gradesRequiringDivision.contains(result)) {
        _controller.selectedEducationSystemValue = null;
        _controller.selectedDivisionValue = null;
      }
    });
  }

  Future<void> _onEducationSystemTap() async {
    final result = await _controller.openEducationSystemSheet(context);
    if (result != null) {
      setState(() {
        _controller.selectedEducationSystemValue = result;
        _controller.selectedDivisionValue = null; // reset division
      });
    }
  }

  Future<void> _onEducationTypeTap() async {
    final result = await _controller.openEducationTypeSheet(context);
    if (result != null) {
      setState(() => _controller.selectedEducationTypeValue = result);
    }
  }

  Future<void> _onTermTap() async {
    final result = await _controller.openTermSheet(context);
    if (result != null) setState(() => _controller.selectedTermValue = result);
  }

  // Future<void> _onYearTap() async {
  //   final result = await _controller.openYearSheet(context);
  //   if (result != null) setState(() => _controller.selectedYearValue = result);
  // }

  Future<void> _onDivisionTap() async {
    final result = await _controller.openDivisionSheet(context);
    if (result != null) {
      setState(() => _controller.selectedDivisionValue = result);
    }
  }

  void _onApply() {
    widget.cubit.applyFilters(
      gradeValue: _controller.selectedGradeValue,
      termValue: _controller.selectedTermValue,
      yearValue: _controller.selectedYearValue,
      educationSystemValue: _controller.selectedEducationSystemValue,
      divisionValue: _controller.selectedDivisionValue,
      educationTypeValue: _controller.selectedEducationTypeValue,
    );
    context.pop();
  }

  double get _sheetHeight {
    int rowCount = 2; // grade + term + year always visible

    final gradeNeedsDivision = FilterBottomSheetController
        .gradesRequiringDivision
        .contains(_controller.selectedGradeValue);

    if (gradeNeedsDivision) {
      rowCount++; // educational system
      if (_controller.showDivisionRow) rowCount++; // division
    }

    if (widget.filters.educationTypes?.isNotEmpty ?? false) {
      rowCount++; // education type
    }

    return rowCount <= 4 ? 0.6.sh : 0.85.sh;
  }

  void _onReset() {
    setState(() => _controller.reset());
    widget.cubit.resetFilters();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _sheetHeight,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              _buildHeader(),
              SizedBox(height: edge * 0.9),
              _buildFilterRows(),
              const Spacer(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
      ),
      padding: EdgeInsets.all(edge),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TitleText(
                  text: "filter".tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                ),
                SizedBox(height: edge * 0.2),
                Expanded(
                  child: SubTitleText(
                    text: "choose_courses_wanted".tr(),
                    color: mainBlueColor,
                    fontSize: 16,
                    align: TextAlign.start,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRows() {
    return Column(
      children: [
        PressScale(
          onTap: _onGradeTap,
          child: FilterRow(label: "grade_".tr(), value: _controller.gradeLabel),
        ),
        SizedBox(height: edge * 0.4),

        if (_controller.showDivisionRow) ...[
          PressScale(
            onTap: _onDivisionTap,
            child: FilterRow(
              label: "division_".tr(),
              value: _controller.divisionLabel,
            ),
          ),
          SizedBox(height: edge * 0.4),
        ],

        PressScale(
          onTap: _onTermTap,
          child: FilterRow(label: "term".tr(), value: _controller.termLabel),
        ),
        SizedBox(height: edge * 0.4),

        // PressScale(
        //   onTap: _onYearTap,
        //   child: FilterRow(
        //     label: "academic_year".tr(),
        //     value: _controller.yearLabel,
        //   ),
        // ),
        // SizedBox(height: edge * 0.4),

        if ((widget.filters.educationSystems?.isNotEmpty ?? false) &&
            FilterBottomSheetController.gradesRequiringDivision.contains(
              _controller.selectedGradeValue,
            )) ...[
          PressScale(
            onTap: _onEducationSystemTap,
            child: FilterRow(
              label: "educational_system".tr(),
              value: _controller.educationSystemLabel,
            ),
          ),
          SizedBox(height: edge * 0.4),
        ],

        if (_controller.showDivisionRow) ...[
          PressScale(
            onTap: _onDivisionTap,
            child: FilterRow(
              label: "division_".tr(),
              value: _controller.divisionLabel,
            ),
          ),
          SizedBox(height: edge * 0.4),
        ],

        if (widget.filters.educationTypes?.isNotEmpty ?? false) ...[
          PressScale(
            onTap: _onEducationTypeTap,
            child: FilterRow(
              label: "education_type_".tr(),
              value: _controller.educationTypeLabel,
            ),
          ),
          SizedBox(height: edge * 0.4),
        ],
      ],
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: EdgeInsets.all(edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SubTitleText(
                text: "filter_applied".tr(
                  args: [_controller.appliedFiltersCount.toString()],
                ),
                color: blue800,
                fontSize: 14,
              ),
              PressScale(
                onTap: _onReset,
                child: IntrinsicWidth(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TitleText(
                        text: "filter_reset".tr(),
                        color: mainBlueColor,
                        fontSize: 14,
                      ),
                      SizedBox(height: edge * 0.1),

                      Container(
                        height: 1.5,
                        color: mainBlueColor.withValues(alpha: 0.7),
                        width: double.infinity,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: edge * 0.5),
          GoButton(fun: _onApply, titleKey: "apply_filter".tr()),
          SizedBox(height: edge * 0.5),
        ],
      ),
    );
  }
}
