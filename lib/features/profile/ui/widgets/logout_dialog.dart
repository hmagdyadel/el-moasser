import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';

void showLogoutBottomSheet(
  BuildContext context, {
  required VoidCallback onConfirm,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _LogoutBottomSheet(onConfirm: onConfirm),
  );
}

class _LogoutBottomSheet extends StatefulWidget {
  final VoidCallback onConfirm;

  const _LogoutBottomSheet({required this.onConfirm});

  @override
  State<_LogoutBottomSheet> createState() => _LogoutBottomSheetState();
}

class _LogoutBottomSheetState extends State<_LogoutBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          padding: EdgeInsets.all(edge),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              XButton(onTap: () => context.pop()),
              SizedBox(height: edge * 0.4),
              TitleText(
                text: "logout".tr(),
                color: mainBlueColor,
                fontSize: 24,
              ),
              SizedBox(height: edge * 0.4),
              SubTitleText(
                text: "logout_description".tr(),
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 1.2),
              // Row(
              //   crossAxisAlignment: CrossAxisAlignment.end,
              //   children: [
              //     Expanded(
              //       child: InputText(
              //         title: "password".tr(),
              //         hint: "enter_password".tr(),
              //         isPassword: true,
              //         controller: _passwordController,
              //       ),
              //     ),
              //     SizedBox(width: edge * 0.5),
              //     GoButton.imageOnly(
              //       fun: () {
              //        
              //       },
              //       image: SvgPicture.asset(
              //         // Placeholder logic: switch icons based on need
              //         // For now using Face ID as primary example
              //         Assets.svgsFingerprint,
              //         width: 24,
              //         height: 24,
              //
              //       ),
              //       w: 55,
              //       hi: 50,
              //       btColor: secBlueColor,
              //     ),
              //   ],
              // ),
              // SizedBox(height: edge * 1.4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: GoButton(
                      fun: () {
                        context.pop();
                        widget.onConfirm();
                      },
                      titleKey: "exit".tr(),
                    ),
                  ),
                  SizedBox(width: edge * 0.4),
                  Expanded(
                    child: GoButton(
                      fun: () => context.pop(),
                      titleKey: "back".tr(),
                      btColor: secBlueColor,
                      textColor: mainBlueColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: edge),
            ],
          ),
        ),
      ),
    );
  }
}
