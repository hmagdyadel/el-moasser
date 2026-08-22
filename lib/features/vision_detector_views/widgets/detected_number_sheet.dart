import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/managers/font_size_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';

/// Confirmation step for a barcode number recovered by OCR rather than by
/// decoding the bars.
///
/// OCR on our dot-matrix prints confuses 5/6, 0/8 and 1/7, and the value goes
/// straight into a subject lookup — so the number is always presented as an
/// editable suggestion the user has to accept, never submitted on its own.
class DetectedNumberSheet extends StatefulWidget {
  const DetectedNumberSheet({super.key, required this.detectedNumber, this.expectedLength = 16});

  final String detectedNumber;
  final int expectedLength;

  @override
  State<DetectedNumberSheet> createState() => _DetectedNumberSheetState();
}

class _DetectedNumberSheetState extends State<DetectedNumberSheet> {
  late final TextEditingController _controller = TextEditingController(text: widget.detectedNumber);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _isValid => _controller.text.length == widget.expectedLength;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(left: edge, right: edge, top: edge, bottom: bottomInset + edge),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TitleText(text: "scan_number_found".tr(), color: mainBlueColor),

            SizedBox(height: edge * 0.5),

            SubTitleText(text: "scan_number_confirm_hint".tr(), align: TextAlign.start),

            SizedBox(height: edge),

            // Spaced-out digits so the user can compare against the paper
            // character by character.
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              // Deliberately not length-limited: OCR can over-read a digit, and
              // silently truncating would hide the very character the user
              // needs to delete. The Use button enforces the exact length.
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: text20,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
                color: mainBlueColor,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: blue50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radiusInput),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),

            SizedBox(height: edge * 0.4),
            SubTitleText(
              text: _isValid
                  ? "${_controller.text.length}/${widget.expectedLength}"
                  : "${"scan_number_invalid".tr()} (${_controller.text.length}/${widget.expectedLength})",
              color: _isValid ? blue800 : Colors.red,
              align: TextAlign.start,
              fontSize: text14,
            ),

            SizedBox(height: edge),

            GoButton(
              fun: () {
                if (!_isValid) return;
                context.pop(_controller.text);
              },
              titleKey: "scan_number_use".tr(),
              enable: _isValid,
            ),

            SizedBox(height: edge * 0.4),

            GoButton(
              fun: () => context.pop(),
              titleKey: "scan_number_retry".tr(),
              btColor: secBlueColor,
              textColor: mainBlueColor,
            ),

            SizedBox(height: edge * 0.5),
          ],
        ),
      ),
    );
  }
}
