import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpPin extends StatelessWidget {
  const OtpPin({super.key,required this.onSubmit});
  final Function(String) onSubmit;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        length: 6,
        closeKeyboardWhenCompleted: true,
        defaultPinTheme: PinTheme(
          width: 55,
          height: 55,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(radiusInput),
            border: Border.all(color: blue300, width: 1),
          ),
          margin: EdgeInsets.symmetric(horizontal: edge * 0.1),
          textStyle: TextStyle(
            color: mainBlueColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        keyboardType: TextInputType.number,
        onCompleted: (pin) {
         onSubmit(pin);
        },
      ),
    );
  }
}

