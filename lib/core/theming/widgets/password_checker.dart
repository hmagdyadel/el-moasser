import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';

import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'input_text.dart';

class PasswordConfirmationBottomSheet extends StatefulWidget {
  const PasswordConfirmationBottomSheet({
    super.key,
    required this.title,
    required this.description,
    required this.confirmText,
    required this.onConfirm,
    required this.isLoading,
    this.listener,
    this.fingerprintWidget,
    this.confirmButtonColor,
  });

  final String title;
  final String description;
  final String confirmText;

  final bool isLoading;

  /// listener for success/error/loading
  final void Function(BuildContext context)? listener;

  /// called after password entered
  final Future<void> Function(String password) onConfirm;

  final Widget? fingerprintWidget;

  final Color? confirmButtonColor;

  @override
  State<PasswordConfirmationBottomSheet> createState() =>
      _PasswordConfirmationBottomSheetState();
}

class _PasswordConfirmationBottomSheetState
    extends State<PasswordConfirmationBottomSheet> {
  final TextEditingController _passwordController =
  TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    widget.listener?.call(context);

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
              XButton(
                onTap: () => context.pop(),
                iconColor: mainBlueColor,
              ),

              SizedBox(height: edge * 0.4),

              TitleText(
                text: widget.title,
                color: mainRedColor,
                fontSize: 24,
              ),

              SizedBox(height: edge * 0.4),

              SubTitleText(
                text: widget.description,
                align: TextAlign.start,
                color: blue800,
                fontSize: 16,
              ),

              SizedBox(height: edge * 1.2),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: InputText(
                      title: "password".tr(),
                      hint: "enter_password".tr(),
                      isPassword: true,
                      controller: _passwordController,
                    ),
                  ),

                  if (widget.fingerprintWidget != null) ...[
                    SizedBox(width: edge * 0.5),
                    widget.fingerprintWidget!,
                  ],
                ],
              ),

              SizedBox(height: edge * 1.4),

              Row(
                children: [
                  Expanded(
                    child: GoButton(
                      fun: widget.isLoading
                          ? () {}
                          : () async {
                        await widget.onConfirm(
                          _passwordController.text,
                        );
                      },
                      titleKey:
                      widget.isLoading ? "" : widget.confirmText,
                      btColor:
                      widget.confirmButtonColor ?? mainRedColor,
                      loading: widget.isLoading,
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