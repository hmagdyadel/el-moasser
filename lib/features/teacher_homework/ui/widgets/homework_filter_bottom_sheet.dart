import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/custom_check_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/model/homework_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class HomeworkFilterBottomSheet extends StatefulWidget {
  /// The status in effect, or null for "all".
  final HomeworkStatus? currentFilter;

  /// Reports the chosen status, null meaning the filter was cleared.
  final Function(HomeworkStatus?) onApply;

  const HomeworkFilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.onApply,
  });

  @override
  State<HomeworkFilterBottomSheet> createState() => _HomeworkFilterBottomSheetState();
}

class _HomeworkFilterBottomSheetState extends State<HomeworkFilterBottomSheet> {
  /// One status at a time, null meaning "all".
  ///
  /// Single-select because the filter is applied by the server now, and
  /// `?status=` carries one value; the list would otherwise show a selection
  /// the fetch could not honour.
  HomeworkStatus? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentFilter;
  }

  void _select(HomeworkStatus? status) {
    setState(() => _selected = status);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80.h,
            decoration: BoxDecoration(
              color: secBlueColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            padding: EdgeInsets.all(edge),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                XButton(onTap: () => context.pop()),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(text: "filter".tr(), color: mainBlueColor, fontSize: 16),
                      SizedBox(height: edge * 0.2),
                      Expanded(
                        child: SubTitleText(
                          text: "choose_homework_status".tr(),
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
          Padding(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRadioOption(
                  title: "all".tr(),
                  isChecked: _selected == null,
                  onTap: () => _select(null),
                ),
                SizedBox(height: edge * 0.5),
                _buildRadioOption(
                  title: "sent".tr(),
                  isChecked: _selected == HomeworkStatus.sent,
                  onTap: () => _select(HomeworkStatus.sent),
                ),
                SizedBox(height: edge * 0.5),
                _buildRadioOption(
                  title: "ready_to_send".tr(),
                  isChecked: _selected == HomeworkStatus.readyToSend,
                  onTap: () => _select(HomeworkStatus.readyToSend),
                ),
                SizedBox(height: edge * 0.5),
                _buildRadioOption(
                  title: "scheduled".tr(),
                  isChecked: _selected == HomeworkStatus.scheduled,
                  onTap: () => _select(HomeworkStatus.scheduled),
                ),
                SizedBox(height: edge * 2),
                GoButton(
                  fun: () {
                    widget.onApply(_selected);
                    Navigator.pop(context);
                  },
                  titleKey: "apply_filter".tr(),
                  btColor: mainBlueColor,
                  textColor: whiteColor,
                ),
              ],
            ),
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }

  Widget _buildRadioOption({
    required String title,
    required bool isChecked,
    required VoidCallback onTap,
  }) {
    return PressScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: isChecked ? mainBlueColor.withValues(alpha: 0.08) : blue50,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(
            color: isChecked ? mainBlueColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            CustomCheckBox(
              isChecked: isChecked,
              isRadio: true,
              onChanged: (val) => onTap(),
            ),
            SizedBox(width: edge * 0.6),
            Expanded(
              child: SubTitleText(
                text: title,
                color: isChecked ? mainBlueColor : blue800,
                fontSize: 15,
                align: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
