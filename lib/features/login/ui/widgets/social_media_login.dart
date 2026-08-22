import 'dart:io';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/features/login/logic/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../generated/assets.dart';
import '../../logic/login_state.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SocialMediaLogin extends StatelessWidget {
  const SocialMediaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isTablet=DeviceUtilities().isTablet(context);
    final loginCubit = context.read<LoginCubit>();

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final isBusy = state is LoadingLogin;

        return Row(
     // mainAxisAlignment: MainAxisAlignment.center,
    //  spacing:  10,
          children: [

            if(Platform.isIOS)
              ...[
                _SocialButton(
                  icon: Assets.svgsApple,
                  isTablet: isTablet,
                  // The provider sheet is native and takes a moment to appear,
                  // so the press needs an answer of its own; without one the
                  // whole tap read as ignored.
                  loading: isBusy && loginCubit.loadingMethod == LoginMethod.apple,
                  onTap: isBusy ? null : loginCubit.loginWithApple,
                ),
                SizedBox(width: edge/2.5,),
              ],

            _SocialButton(
              icon: Assets.svgsGoogle,
              isTablet: isTablet,
              loading: isBusy && loginCubit.loadingMethod == LoginMethod.google,
              onTap: isBusy ? null : loginCubit.loginWithGoogle,
            ),
          ],
        );
      },
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.isTablet,
    required this.loading,
    required this.onTap,
  });

  final String icon;
  final bool isTablet;
  final bool loading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        // Width is only pinned while the spinner is up, so the button keeps the
        // size its icon gives it the rest of the time.
        width: loading ? 55 : null,
        height: 55,
        alignment: Alignment.center,
        padding: EdgeInsets.all( isTablet? 8:14),
        decoration: BoxDecoration(
          color: secBlueColor,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: loading
            ? SizedBox(
                width: 25,
                height: 25,
                child: CircularProgressIndicator(strokeWidth: 2, color: mainBlueColor),
              )
            : SvgPicture.asset(icon, width: 25, height: 25),
      ),
    );
  }
}
