import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/input_text.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';



class AddParentQrCodeDialogBox extends StatefulWidget {
  const AddParentQrCodeDialogBox({super.key});

  @override
  State<AddParentQrCodeDialogBox> createState() =>
      _AddParentQrCodeDialogBoxState();
}

class _AddParentQrCodeDialogBoxState
    extends State<AddParentQrCodeDialogBox> {
  String? enteredPhone;

  bool get isValidPhone => (enteredPhone?.length ?? 0) >= 10;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(
        left: edge,
        right: edge,
        top: edge,
        bottom: bottomInset + edge,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            XButton(onTap: () => context.pop()),

            SizedBox(height: edge / 2, width: width.w),

            TitleText(
              text: "add_parent".tr(),
              color: mainBlueColor,
            ),

            SizedBox(height: edge * 0.5),

            SubTitleText(
              text: "add_parent_via_qr".tr(),
              align: TextAlign.start,
            ),

            SizedBox(height: edge * 1.2),

            /// 🔵 Scan QR Button
            GoButton(
              fun: () async {
                final result = await context.pushNamed(
                  Routes.barcodeScannerView,
                  arguments: "scan_qr_barcode_hint_parent".tr()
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
              text: "enter_parent_phone".tr(),
              align: TextAlign.start,
            ),

            SizedBox(height: edge * 0.7),

            /// 📱 Phone Input + Send Button
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: InputText(
                    hint: "phone_hint".tr(),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly
                    ],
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
                      Navigator.pop(context, enteredPhone);
                    }
                        : () {
                      context.showErrorToast(
                          "phone_hint_error".tr());
                    },
                    titleKey: "send".tr(),
                    btColor: secBlueColor,
                    textColor: mainBlueColor,
                    hi: 50,
                  ),
                ),
              ],
            ),

            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }
}