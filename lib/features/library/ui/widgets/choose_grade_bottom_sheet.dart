import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../data/models/library_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChooseGradeBottomSheet extends StatefulWidget {
  final String? selectedValue;
  final List<FilterOption> options;
  final bool showAllOption;

  const ChooseGradeBottomSheet({
    super.key,
    this.selectedValue,
    required this.options,
    this.showAllOption = true,
  });

  @override
  State<ChooseGradeBottomSheet> createState() => _ChooseGradeBottomSheetState();
}

class _ChooseGradeBottomSheetState extends State<ChooseGradeBottomSheet> {
  late String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedValue ?? '';
  }

  void _pick(String value) {
    setState(() => _selected = value);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      Navigator.pop(context, value.isEmpty ? null : value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final allOption = FilterOption(id: '', name: "all".tr(), value: '');
    final options = widget.showAllOption ? [allOption, ...widget.options] : widget.options;
    return SizedBox(
      height: 0.6.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              Container(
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
                    XButton(
                      onTap: () => context.pop(),
                      iconPath: Assets.svgsArrowLeft,
                    ),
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
              ),

              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: edge,
                    vertical: edge * 0.9,
                  ),
                  itemCount: options.length,
                  separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
                  itemBuilder: (context, index) {
                    final option = options[index];
                    return _GradeOption(
                      label: option.name ?? '',
                      value: option.value ?? '',
                      selected: _selected,
                      onTap: _pick,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradeOption extends StatelessWidget {
  final String label;
  final String value;
  final String? selected;
  final ValueChanged<String> onTap;

  const _GradeOption({
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  bool get _isSelected => selected == value;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () => onTap(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: _isSelected ? mainBlueColor.withValues(alpha: 0.08) : blue50,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(
            color: _isSelected ? mainBlueColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isSelected
                      ? mainBlueColor
                      : blue800.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isSelected ? 12 : 0,
                height: _isSelected ? 12 : 0,
                decoration:  BoxDecoration(
                  shape: BoxShape.circle,
                  color: mainBlueColor,
                ),
              ),
            ),
            SizedBox(width: edge * 0.6),
            SubTitleText(
              text: label,
              color: _isSelected ? mainBlueColor : blue800,
              fontSize: 15,
            ),
          ],
        ),
      ),
    );
  }
}
