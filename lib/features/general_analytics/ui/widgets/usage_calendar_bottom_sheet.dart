import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/services/usage_service.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/calendar_helper.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';

import 'circle_nav_button.dart';
import 'day_cell.dart';
import 'legend_dot.dart';




/// Firestore-integrated calendar with usage data
class UsageCalendarBottomSheet extends StatefulWidget {


  const UsageCalendarBottomSheet({super.key});

  @override
  State<UsageCalendarBottomSheet> createState() =>
      _UsageCalendarBottomSheetState();
}

class _UsageCalendarBottomSheetState extends State<UsageCalendarBottomSheet> {
  late DateTime _currentMonth;
  Map<String, int> _usageData = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _currentMonth = DateTime(now.year, now.month);
    _fetchUsage();
  }

  Future<void> _fetchUsage() async {
    setState(() => _isLoading = true);
    final data =await  UsageService. getMonthUsage(
      userId:UserUtilities().activeChildForParent?.id?? UserUtilities().userDataForActiveAccount!.id!,
      year: _currentMonth.year,
      month: _currentMonth.month,
    );
    setState(() {
      _usageData = data.map((key, value) {
        final dayStr =
            "${_currentMonth.year}-${_currentMonth.month.toString().padLeft(2, '0')}-${key.toString().padLeft(2, '0')}";
        return MapEntry(dayStr, value);
      });
      _isLoading = false;
    });
  }

  void _goToPreviousMonth() {
    setState(() =>
    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1));
    _fetchUsage();
  }

  void _goToNextMonth() {
    setState(() =>
    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1));
    _fetchUsage();
  }

  Map<String, int> get _effectiveData =>
      _usageData.isNotEmpty ? _usageData : {};

  @override
  Widget build(BuildContext context) {
    //final bool isTablet = width.w > 600;
    final bool isArabic = context.locale.languageCode == 'ar';

    final dayNames = isArabic ? CalendarHelper.arDayNames : CalendarHelper.enDayNames;
    final monthNames = isArabic ? CalendarHelper.arMonthNames : CalendarHelper.enMonthNames;

    final monthLabel = isArabic
        ? 'شهر ${monthNames[_currentMonth.month - 1]}'
        : '${monthNames[_currentMonth.month - 1]} ${_currentMonth.year}';

    final dayList = CalendarHelper.buildDayList(_currentMonth);
    final rowCount = dayList.length ~/ 7;

    return SizedBox(
      height: 0.7.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              // ── Header ────────────────────────────────────────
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
                      iconPath: Assets.svgsCloseIcon,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TitleText(
                            text: 'usage_table'.tr(),
                            color: mainBlueColor,
                            fontSize: 16,
                          ),
                          SizedBox(height: edge * 0.2),
                          Expanded(
                            child: SubTitleText(
                              text: 'days_of_usage'.tr(),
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

              // ── Body ──────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(edge, edge, edge, 0),
                  child: Column(
                    children: [
                      // Month navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CircleNavButton(
                            isTablet: DeviceUtilities().isTablet(context),
                            onTap: _goToPreviousMonth,
                            angle: isArabic ? 3.14 : 0,
                          ),
                          TitleText(
                            text: monthLabel,
                            fontSize: 14,
                            color: blue800,
                          ),
                          CircleNavButton(
                            isTablet: DeviceUtilities().isTablet(context),
                            onTap: _goToNextMonth,
                            angle: isArabic ? 0 : 3.14,
                          ),
                        ],
                      ),

                      SizedBox(height: edge * 1.5),

                      // Day-name header
                      Row(
                        children: dayNames
                            .map(
                              (name) => Expanded(
                            child: Center(
                              child: SubTitleText(
                                text: name,
                                color: blue400,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        )
                            .toList(),
                      ),

                      SizedBox(height: edge * 0.4),

                      // Calendar rows
                      _isLoading
                          ?  Center(child: Loader(color: mainBlueColor,))
                          : Column(
                        children: List.generate(rowCount, (rowIdx) {
                          final slice = dayList.sublist(
                            rowIdx * 7,
                            rowIdx * 7 + 7,
                          );
                          return Padding(
                            padding: EdgeInsets.only(bottom: edge * 0.7),
                            child: Row(
                              children: List.generate(slice.length, (colIdx) {
                                final day = slice[colIdx];
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: edge * 0.2,
                                    ),
                                    child: Center(
                                      child: day == null
                                          ? const SizedBox()
                                          : DayCell(
                                        day: day,
                                        backgroundColor:
                                        CalendarHelper.dayBgColor(
                                          month: _currentMonth,
                                          day: day,
                                          data: _effectiveData,
                                        ),
                                        textColor:
                                        CalendarHelper.dayTextColor(
                                          month: _currentMonth,
                                          day: day,
                                          data: _effectiveData,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Legend ─────────────────────────────────────────
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: edge * 0.7,
                  horizontal: edge * 1.3,
                ),
                margin: EdgeInsets.all(edge),
                decoration: BoxDecoration(
                  color: blue50,
                  borderRadius: BorderRadius.circular(radius * 0.5),
                ),
                child: Wrap(
                  spacing: edge * 0.7,
                  runSpacing: edge * 0.4,
                  children: [
                    LegendDot(
                      color: mainBlueColor.withValues(alpha: 0.3),
                      label: 'to_30'.tr(),
                    ),
                    LegendDot(
                      color: mainBlueColor.withValues(alpha: 0.65),
                      label: 'from_30_to_60'.tr(),
                    ),
                    LegendDot(color: mainBlueColor, label: 'over_than_60'.tr()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
