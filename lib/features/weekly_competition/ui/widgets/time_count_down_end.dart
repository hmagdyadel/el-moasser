import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/managers/color_manager.dart';

class TimeCountDownEnd extends StatefulWidget {
  const TimeCountDownEnd({
    super.key,
    required this.time,
  });

  final String time;

  @override
  State<TimeCountDownEnd> createState() => _TimeCountDownState();
}

class _TimeCountDownState extends State<TimeCountDownEnd> {
  late String remainingTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    remainingTime = widget.time;
    countDown();
  }

  void countDown() {
    // Update immediately
    updateTime();

    // Update every second
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      updateTime();
    });
  }

  void updateTime() {
    if (!mounted) return;

    final targetDate = DateTime.parse(widget.time);
    final now = DateTime.now();

    // Stop timer when countdown ends
    if (targetDate.isBefore(now)) {
      _timer?.cancel();
    }

    setState(() {
      remainingTime = getRemainingTime(widget.time);
    });
  }

  String getRemainingTime(String targetDateString) {
    final targetDate = DateTime.parse(targetDateString);
    final now = DateTime.now();

    Duration difference = targetDate.difference(now);

    // If date already passed
    if (difference.isNegative) {
      difference = now.difference(targetDate);
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    final List<String> parts = [];

    if (days > 0) parts.add("$days${'d'.tr()}: ");
    if (hours > 0) parts.add("$hours${'h'.tr()}: ");
    if (minutes > 0) parts.add("$minutes${'m'.tr()}: ");
    if (seconds > 0) parts.add("$seconds${'s'.tr()}");

    // If all values are zero
    if (parts.isEmpty) {
      return ":0${'s'.tr()}";
    }

    return parts.join("");
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width.w,
      child: Center(
        child: TitleText(
          text: remainingTime,
          fontSize: 40,color: blue800,
        ),
      ),
    );
  }
}