import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TimeCountDown extends StatefulWidget {
  const TimeCountDown({
    super.key,
    required this.time,
  });

  /// Examples:
  /// 4.10:31:02.6202935
  /// 10:31:02.6202935
  /// 00:15:30.000000
  /// 00:00:45.000000
  final String time;

  @override
  State<TimeCountDown> createState() => _TimeCountDownState();
}

class _TimeCountDownState extends State<TimeCountDown> {
  late Duration _remainingDuration;
  late String remainingTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _remainingDuration = parseDuration(widget.time);
    remainingTime = formatDuration(_remainingDuration);

    startCountdown();
  }

  @override
  void didUpdateWidget(covariant TimeCountDown oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.time != widget.time) {
      _timer?.cancel();

      _remainingDuration = parseDuration(widget.time);
      remainingTime = formatDuration(_remainingDuration);

      startCountdown();
    }
  }

  void startCountdown() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        if (!mounted) return;

        if (_remainingDuration.inSeconds <= 0) {
          _timer?.cancel();

          setState(() {
            remainingTime = formatDuration(Duration.zero);
          });

          return;
        }

        setState(() {
          _remainingDuration -= const Duration(seconds: 1);
          remainingTime = formatDuration(_remainingDuration);
        });
      },
    );
  }

  Duration parseDuration(String value) {
    try {
      final regex = RegExp(
        r'^(?:(\d+)\.)?(\d+):(\d+):(\d+)(?:\.\d+)?$',
      );

      final match = regex.firstMatch(value);

      if (match == null) {
        return Duration.zero;
      }

      final days = int.tryParse(match.group(1) ?? '0') ?? 0;
      final hours = int.tryParse(match.group(2) ?? '0') ?? 0;
      final minutes = int.tryParse(match.group(3) ?? '0') ?? 0;
      final seconds = int.tryParse(match.group(4) ?? '0') ?? 0;

      return Duration(
        days: days,
        hours: hours,
        minutes: minutes,
        seconds: seconds,
      );
    } catch (_) {
      return Duration.zero;
    }
  }

  String formatDuration(Duration duration) {
    if (duration.inSeconds <= 0) {
      return '00${'m'.tr()}:00${'s'.tr()}';
    }

    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    String twoDigits(int value) => value.toString().padLeft(2, '0');

    // dd:hh
    if (days > 0) {
      return '${twoDigits(days)}${'d'.tr()}:${twoDigits(hours)}${'h'.tr()}';
    }

    // hh:mm
    if (hours > 0) {
      return '${twoDigits(hours)}${'h'.tr()}:${twoDigits(minutes)}${'m'.tr()}';
    }

    // mm:ss
    return '${twoDigits(minutes)}${'m'.tr()}:${twoDigits(seconds)}${'s'.tr()}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      remainingTime,
      style: const TextStyle(
        fontSize: 14,
      ),
    );
  }
}