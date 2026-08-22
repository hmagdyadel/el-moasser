import 'package:another_flushbar/flushbar.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final List<Flushbar> _active = [];

  static const double _startTop = 10;
  static const double _spacing = 85;

  void show({
    required BuildContext context,
    required Widget message,
    required Widget title,
    required Widget icon,
    Color? backgroundColor ,
    Duration duration = const Duration(seconds: 4),
  }) {
    final index = _active.length;

    final flushBar = Flushbar(
      messageText: message,
      borderColor: mainBlueColor,
      titleText: title,

      flushbarPosition: FlushbarPosition.TOP,
      duration: duration,
      isDismissible: true,
      backgroundColor: backgroundColor??secBlueColor,
      icon: icon,
      padding: EdgeInsets.symmetric(horizontal: edge,vertical: edge/2),
      margin: EdgeInsets.only(
        top: _startTop + (index * _spacing),
        left: 8,
        right: 8,
      ),
      borderRadius: BorderRadius.circular(15),
    );

    _active.add(flushBar);

    flushBar.show(context).then((_) {
      _active.remove(flushBar);
      if(!context.mounted)return;
      _rebuildStack(context);
    });
  }

  void _rebuildStack(BuildContext context) {
    // IMPORTANT:
    // Flushbar cannot be repositioned after show,
    // so we just clean list and rely on next renders.

    for (final f in List<Flushbar>.from(_active)) {
      f.dismiss();
    }

    _active.clear();
  }

  void clearAll() {
    for (final f in _active) {
      f.dismiss();
    }
    _active.clear();
  }
}