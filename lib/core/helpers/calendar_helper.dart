import 'package:flutter/material.dart';

import '../../../core/theming/managers/color_manager.dart';

class CalendarHelper {
  CalendarHelper._();

  // ── Localised labels ──────────────────────────────────────────────────────

  /// Column order: Sat=0, Sun=1, Mon=2 … Fri=6  (Arabic/Middle-East week)
  static const arDayNames = ['سبت', 'أحد', 'اتنين', 'ثلاثاء', 'اربعاء', 'خميس', 'جمعة'];
  static const enDayNames = ['Sat', 'Sun', 'Mon',   'Tue',    'Wed',    'Thu',  'Fri'];

  static const arMonthNames = [
    'يناير', 'فبراير', 'مارس',   'أبريل', 'مايو',   'يونيو',
    'يوليو', 'أغسطس',  'سبتمبر', 'أكتوبر','نوفمبر', 'ديسمبر',
  ];
  static const enMonthNames = [
    'January', 'February', 'March',     'April',   'May',      'June',
    'July',    'August',   'September', 'October', 'November', 'December',
  ];

  // ── Demo data ─────────────────────────────────────────────────────────────



  // ── Day list builder ──────────────────────────────────────────────────────

  /// Maps Flutter weekday (Mon=1 … Sun=7) → column index (Sat=0 … Fri=6).
  static int weekdayToColumn(int weekday) {
    if (weekday == 6) return 0; // Saturday
    if (weekday == 7) return 1; // Sunday
    return weekday + 1;         // Mon=2 … Fri=6
  }

  /// Flat list of nullable day numbers (null = empty placeholder cell).
  static List<int?> buildDayList(DateTime month) {
    final firstWeekday = DateTime(month.year, month.month, 1).weekday;
    final daysInMonth  = DateTime(month.year, month.month + 1, 0).day;
    final startColumn  = weekdayToColumn(firstWeekday);

    final days = <int?>[...List.filled(startColumn, null)];
    for (int d = 1; d <= daysInMonth; d++) {
      days.add(d);
    }
    while (days.length % 7 != 0) {
      days.add(null);
    }
    return days;
  }

  // ── Colour helpers ────────────────────────────────────────────────────────

  static int minutesForDay({
    required DateTime month,
    required int day,
    required Map<String, int> data,
  }) =>
      data[_dateKey(month, day)] ?? 0;

  static Color dayBgColor({
    required DateTime month,
    required int day,
    required Map<String, int> data,
  }) {
    final m = minutesForDay(month: month, day: day, data: data)/60;
    if (m <= 0)  return whiteColor;
    if (m <= 30) return mainBlueColor.withValues(alpha: 0.3);
    if (m <= 60) return mainBlueColor.withValues(alpha: 0.65);
    return mainBlueColor;
  }

  static Color dayTextColor({
    required DateTime month,
    required int day,
    required Map<String, int> data,
  }) =>
      minutesForDay(month: month, day: day, data: data) <= 0
          ? blue800
          : whiteColor;

  // ── Private ───────────────────────────────────────────────────────────────

  static String _dateKey(DateTime month, int day) =>
      '${month.year}-${month.month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
}