import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../managers/color_manager.dart';

class NewStepper extends StatelessWidget {
  const NewStepper({
    super.key,
    required this.currentStep,
    required this.stepLabels,
     this.widgetColor,
  });

  final int currentStep;
  final List<String> stepLabels;
  final Color? widgetColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      width: width.w,
      height: 110,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          stepLabels.length,
              (index) => Expanded(
            child: Column(
              children: [
                // Row for circle and dashes (aligned horizontally)
                Row(
                  children: [
                    // Left spacer - Expanded dash or empty Expanded space
                    if (index == 0)
                      Expanded(child: SizedBox.shrink()) // ✅ Fixed: Use Expanded with empty space
                    else
                      Expanded(child: _buildDash(index - 1)),

                    // Circle only (no text here)
                    _buildStepCircle(index),

                    // Right spacer - Expanded dash or empty Expanded space
                    if (index == stepLabels.length - 1)
                      Expanded(child: SizedBox.shrink()) // ✅ Fixed: Use Expanded with empty space
                    else
                      Expanded(child: _buildDash(index)),
                  ],
                ),

                // Label below the circle
                const SizedBox(height: 6),
                SizedBox(
                  width: 90,
                  child: Text(
                    stepLabels[index],
                    style: _getTextStyle(index,context),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // ✅ UI Components
  // ------------------------------------------------------------

  Widget _buildStepCircle(int index) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      margin: EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _getBackgroundColor(index),
        border: Border.all(color: _getBorderColor(index), width: 2),
      ),
      child: _getChildWidget(index),
    );
  }

  Widget _buildDash(int index) {
    return Container(
      height: 2,
      color: _getDashColor(index),
    );
  }

  // ------------------------------------------------------------
  // ✅ State-Based Colors and Widgets
  // ------------------------------------------------------------

  TextStyle _getTextStyle(int index,BuildContext con) {
    return TextStyle(
      color: index == currentStep ? blue900 : Colors.grey,
      fontSize: _resolvedFontSize(11,con),
      fontWeight: FontWeight.w600,
    );
  }

  double _resolvedFontSize(double fontSize,BuildContext context) {
    final base = fontSize ;

    // ScreenUtil base scaling
    double size = base.sp;

    // Small tablet boost (NOT double scaling)
    if (DeviceUtilities().isTablet(context)) {
      size *= 0.7; // 15% bigger than phone
    }

    // Safety clamp
    return size.clamp(10, 28);
  }
  Color _getBorderColor(int index) {
    return index < currentStep
        ? mainGreenColor
        : index == currentStep
        ? (widgetColor??mainBlueColor)
        : Colors.grey;
  }

  Color _getDashColor(int index) {
    return index < currentStep ? mainGreenColor : Colors.grey.withValues(alpha: 0.5);
  }

  Color _getBackgroundColor(int index) {
    return index < currentStep
        ? mainGreenColor
        : index == currentStep
        ? (widgetColor??mainBlueColor)
        : whiteColor;
  }

  Widget _getChildWidget(int index) {
    final isDone = index < currentStep;

    return isDone
        ? Icon(Icons.check, size: 18, color: whiteColor)
        : Text(
      "${index + 1}",
      style: TextStyle(
        color: index == currentStep ? whiteColor : Colors.grey,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}