import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/string_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../routing/routes.dart';
import 'custom_check_box.dart';




class TermsAndConditions extends StatefulWidget {
  final ValueChanged<bool> onChanged;
  final bool isTermsAccepted;
  final Color? color;
  const TermsAndConditions({
    super.key,
    required this.onChanged,
     this.color,
    required this.isTermsAccepted,
  });

  @override
  State<TermsAndConditions> createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions> {
  late bool _isAccepted;

  @override
  void initState() {
    super.initState();
    _isAccepted = widget.isTermsAccepted;
  }
  void _onChanged(bool value) {
    setState(() {
      _isAccepted = value;
    });
    widget.onChanged(value); // notify parent
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomCheckBox(
          isChecked: _isAccepted,
          color:widget.color ,
          onChanged: (value) => _onChanged(value),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: RichText(
            text: TextSpan(
              text: 'agree_for'.tr(),
              style: TextStyle(color: blue800,fontFamily: fontName,fontSize: 16),
              children: [
                TextSpan(
                  text: 'terms_and_conditions'.tr(),
                  style:TextStyle(color: mainBlueColor,fontFamily: fontName,fontSize: 16,fontWeight: FontWeight.bold),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      // Handle terms and conditions tap event here
                      context.pushNamed(Routes.termsAndConditions);
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
