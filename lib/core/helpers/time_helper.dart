import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';


class TimeHelper {
  static String getTimeAgo(DateTime? dateTime) {
    if (dateTime == null) {
      return "long_time_ago".tr();
    }

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return "from_min".tr(args: [difference.inMinutes.toString()]);
    } else if (difference.inHours < 24) {
      return "from_hours".tr(args: [difference.inHours.toString()]);
    } else if (difference.inDays < 30) {
      return "from_days".tr(args: [difference.inDays.toString()]);
    } else {
      final months = (difference.inDays / 30).floor();
      return "from_month".tr(args: [months.toString()]);
    }
  }

  static ({int? value, String unit, String prefix}) getTimeAgoParts(
      DateTime? dateTime,
      ) {
    if (dateTime == null) {
      return (
      value: null,
      unit: "",
      prefix: "long_time_ago".tr(),
      );
    }

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 60) {
      return (
      value: difference.inMinutes,
      unit: "minutes_ago".tr(),
      prefix: "ago".tr(),
      );
    } else if (difference.inHours < 24) {
      return (
      value: difference.inHours,
      unit: "hours_ago".tr(),
      prefix: "ago".tr(),
      );
    } else if (difference.inDays < 30) {
      return (
      value: difference.inDays,
      unit: "days_ago".tr(),
      prefix: "ago".tr(),
      );
    } else {
      final months = (difference.inDays / 30).floor();

      return (
      value: months,
      unit: "months_ago".tr(),
      prefix: "ago".tr(),
      );
    }
  }

  /// Returns:
  /// AR: تبقى 5 ساعات
  /// EN: 5 hours left
  static ({int value, String text, bool isLessThanDay}) getTimeRemaining(
      DateTime? futureDate,
      BuildContext context,
      ) {
    if (futureDate == null) {
      return (
      value: 0,
      text: "expired".tr(),
      isLessThanDay: false,
      );
    }

    final diff = futureDate.difference(DateTime.now());

    if (diff.isNegative) {
      return (
      value: 0,
      text: "expired".tr(),
      isLessThanDay: false,
      );
    }

    final isAr = context.locale.languageCode == 'ar';

    if (diff.inMinutes < 60) {
      final value = diff.inMinutes == 0 ? 1 : diff.inMinutes;

      return (
      value: value,
      text: isAr
          ? "تبقى $value ${value == 1 ? "دقيقة" : "دقائق"}"
          : "$value ${value == 1 ? "minute" : "minutes"} left",
      isLessThanDay: true,
      );
    }

    if (diff.inHours < 24) {
      final value = diff.inHours;

      return (
      value: value,
      text: isAr
          ? "تبقى $value ${value == 1 ? "ساعة" : "ساعات"}"
          : "$value ${value == 1 ? "hour" : "hours"} left",
      isLessThanDay: true,
      );
    }

    if (diff.inDays < 30) {
      final value = diff.inDays;

      return (
      value: value,
      text: isAr
          ? "تبقى $value ${value == 1 ? "يوم" : "أيام"}"
          : "$value ${value == 1 ? "day" : "days"} left",
      isLessThanDay: false,
      );
    }

    final value = (diff.inDays / 30).floor();

    return (
    value: value,
    text: isAr
        ? "تبقى $value ${value == 1 ? "شهر" : "أشهر"}"
        : "$value ${value == 1 ? "month" : "months"} left",
    isLessThanDay: false,
    );
  }

  static ({int value, String unit}) getTimeRemainingParts(
      DateTime? futureDate,
      ) {
    if (futureDate == null) {
      return (value: 0, unit: "");
    }

    final diff = futureDate.difference(DateTime.now());

    if (diff.isNegative) {
      return (value: 0, unit: "");
    }

    if (diff.inMinutes < 60) {
      final value = diff.inMinutes == 0 ? 1 : diff.inMinutes;
      return (
      value: value,
      unit: value == 1 ? "minute".tr() : "minutes".tr(),
      );
    }

    if (diff.inHours < 24) {
      return (
      value: diff.inHours,
      unit: diff.inHours == 1 ? "hour".tr() : "hours".tr(),
      );
    }

    if (diff.inDays < 30) {
      return (
      value: diff.inDays,
      unit: diff.inDays == 1 ? "day".tr() : "days".tr(),
      );
    }

    final months = (diff.inDays / 30).floor();
    return (
    value: months,
    unit: months == 1 ? "month".tr() : "months".tr(),
    );
  }

  static DateTime? stringToDateTime(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }

    return DateTime.tryParse(value);
  }

  static ({int value, String unit}) getDurationParts(int? seconds) {
    if (seconds == null) {
      return (value: 0, unit: "");
    }

    if (seconds < 60) {
      return (
      value: seconds,
      unit: "seconds".tr(),
      );
    } else if (seconds < 3600) {
      final minutes = (seconds / 60).floor();

      return (
      value: minutes,
      unit: "minutes".tr(),
      );
    } else if (seconds < 86400) {
      final hours = (seconds / 3600).floor();

      return (
      value: hours,
      unit: "hours".tr(),
      );
    } else if (seconds < 2592000) {
      final days = (seconds / 86400).floor();

      return (
      value: days,
      unit: "days".tr(),
      );
    } else {
      final months = (seconds / 2592000).floor();

      return (
      value: months,
      unit: "months".tr(),
      );
    }
  }

  static String formatDate(String isoDate) {
    final date = DateTime.parse(isoDate).toLocal();

    const monthKeys = [
      '',
      'january',
      'february',
      'march',
      'april',
      'may',
      'june',
      'july',
      'august',
      'september',
      'october',
      'november',
      'december',
    ];

    return '${date.day} ${monthKeys[date.month].tr()} ${date.year}';
  }
  String formatMinutes(int totalMinutes) {
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;

    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  static String formatDuration(int? seconds, BuildContext context) {
    if (seconds == null) return '';

    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;

    if (h == 0 && m == 0) {
      final suffix = isArabic ? 'ثانية' : 'second';
      return '$s $suffix';
    } else if (h == 0) {
      final suffix = isArabic ? 'دقيقة' : 'minute';
      return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')} $suffix';
    } else {
      final suffix = isArabic ? 'ساعة' : 'hour';
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')} $suffix';
    }
  }
}