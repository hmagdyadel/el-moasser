import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/input_text.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';

class AddAssistantTeacherSheet extends StatefulWidget {
  const AddAssistantTeacherSheet({super.key});

  @override
  State<AddAssistantTeacherSheet> createState() => _AddAssistantTeacherSheetState();
}

class _AddAssistantTeacherSheetState extends State<AddAssistantTeacherSheet> {
  String? enteredPhone;

  bool get isValidPhone => (enteredPhone?.length ?? 0) >= 10;

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(
        left: edge,
        right: edge,
        top: edge,
        bottom: keyboardHeight + edge,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            XButton(
              onTap: () {
                context.pop();
              },
            ),
            SizedBox(height: edge * 0.6),
            TitleText(
              text: "add_assistant_teacher".tr(),
              color: mainBlueColor,
              fontSize: 24,
            ),
            SizedBox(height: edge),
            SubTitleText(
              text: "scan_qr_barcode_hint_assistant".tr(),
              align: TextAlign.start,
            ),
            SizedBox(height: edge * 1.2),

            /// 🔵 Scan QR Button
            GoButton(
              fun: () async {
                final result = await context.pushNamed(
                  Routes.barcodeScannerView,
                  arguments: "scan_qr_barcode_hint_assistant".tr(),
                );
                if (result != null) {
                  if (!context.mounted) return;
                  context.pop(result);
                }
              },
              titleKey: "scan_qr_parent_hint".tr(),
            ),

            SizedBox(height: edge * 0.4),

            /// Divider with "OR"
            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: blue300)),
                SizedBox(width: edge / 5),
                SubTitleText(text: "or".tr()),
                SizedBox(width: edge / 5),
                Expanded(child: Divider(thickness: 1, color: blue300)),
              ],
            ),

            SizedBox(height: edge * 0.5),

            SubTitleText(
              text: "add_assistant_by_phone".tr(),
              align: TextAlign.start,
            ),

            SizedBox(height: edge * 0.7),

            /// 📱 Phone Input + Send Button
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: InputText(
                    hint: "phone_hint".tr(),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (v) {
                      setState(() {
                        enteredPhone = v;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: GoButton(
                    fun: isValidPhone
                        ? () {
                            context.pop(enteredPhone);
                          }
                        : () {
                            context.showErrorToast("phone_hint_error".tr());
                          },
                    titleKey: "send".tr(),
                    btColor: secBlueColor,
                    textColor: mainBlueColor,
                    hi: 50,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
