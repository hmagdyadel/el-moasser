import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

enum HomeworkSortOrder {
  sentScheduledReady,
  readyScheduledSent;

  /// The `sortBy` value: a status priority order, highest first.
  ///
  /// Ordering used to be applied to the pages already fetched, so the list
  /// reshuffled every time another page arrived and never reflected the full
  /// set. The server orders the whole thing now.
  String get query => switch (this) {
        HomeworkSortOrder.sentScheduledReady => 'sent,upcoming,draft',
        HomeworkSortOrder.readyScheduledSent => 'draft,upcoming,sent',
      };
}

class HomeworkSortBottomSheet extends StatefulWidget {
  final HomeworkSortOrder currentSortOrder;
  final Function(HomeworkSortOrder) onApply;

  const HomeworkSortBottomSheet({
    super.key,
    required this.currentSortOrder,
    required this.onApply,
  });

  @override
  State<HomeworkSortBottomSheet> createState() => _HomeworkSortBottomSheetState();
}

class _HomeworkSortBottomSheetState extends State<HomeworkSortBottomSheet> {
  late HomeworkSortOrder _selectedSortOrder;

  @override
  void initState() {
    super.initState();
    _selectedSortOrder = widget.currentSortOrder;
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
                XButton(onTap: () => context.pop(),),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(text: "sort".tr(), color: mainBlueColor, fontSize: 16),
                      SizedBox(height: edge * 0.2),
                      Expanded(
                        child: SubTitleText(
                          text: "choose_homework_sort".tr(),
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
                  title: "sort_sent_scheduled_ready".tr(),
                  value: HomeworkSortOrder.sentScheduledReady,
                ),
                SizedBox(height: edge * 0.5),
                _buildRadioOption(
                  title: "sort_ready_scheduled_sent".tr(),
                  value: HomeworkSortOrder.readyScheduledSent,
                ),
                SizedBox(height: edge * 2),
                GoButton(
                  fun: () {
                    widget.onApply(_selectedSortOrder);
                    Navigator.pop(context);
                  },
                  titleKey: "reorder".tr(),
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

  Widget _buildRadioOption({required String title, required HomeworkSortOrder value}) {
    bool isSelected = _selectedSortOrder == value;
    return PressScale(
      onTap: () {
        setState(() {
          _selectedSortOrder = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: isSelected ? mainBlueColor.withValues(alpha: 0.08) : blue50,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(
            color: isSelected ? mainBlueColor : Colors.transparent,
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
                  color: isSelected
                      ? mainBlueColor
                      : blue800.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isSelected ? 12 : 0,
                height: isSelected ? 12 : 0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: mainBlueColor,
                ),
              ),
            ),
            SizedBox(width: edge * 0.6),
            Expanded(
              child: SubTitleText(
                text: title,
                color: isSelected ? mainBlueColor : blue800,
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
