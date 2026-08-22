import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../profile/logic/profile_cubit.dart';
import '../../../profile/logic/profile_state.dart';

class InvitationWidget extends StatefulWidget {
  const InvitationWidget({super.key});

  @override
  State<InvitationWidget> createState() => _InvitationWidgetState();
}

class _InvitationWidgetState extends State<InvitationWidget> {
  final TextEditingController _referralController = TextEditingController();
  @override
  void dispose() {
    _referralController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: edge / 2),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Divider(color: blue200, thickness: 1),
          SizedBox(height: edge * 0.6),
          SubTitleText(
            text: "enter_invitation_code".tr(),
            align: TextAlign.start,
            fontSize: 16,
            color: blue800,
          ),
          SizedBox(height: edge * 0.6),
          BlocConsumer<ProfileCubit, ProfileState>(
            listenWhen: (_, current) =>
            current is ApplyReferralCodeSuccess ||
                current is ApplyReferralCodeError,
            listener: (context, state) {
              state.whenOrNull(
                applyReferralCodeError: (message) {
                  context.showErrorToast(message);
                },
              );
            },
            buildWhen: (_, current) =>
            current is ApplyReferralCodeSuccess ||
                current is ApplyReferralCodeLoading ||
                current is ApplyReferralCodeError,
            builder: (context, state) {
              final isLoading = state is ApplyReferralCodeLoading;
              final isSuccess = state is ApplyReferralCodeSuccess;

              return Row(
                children: [
                  Expanded(
                    child: InputText(
                      hint: "invitation_code".tr(),
                      controller: _referralController,
                      borderColor: isSuccess ? mainGreenColor : null,
                    ),
                  ),
                  SizedBox(width: edge * 0.4),
                  GoButton(
                    fun: isLoading || isSuccess
                        ? null
                        : () {
                      final code = _referralController.text.trim();
                      if (code.isEmpty) return;
                      context.read<ProfileCubit>().applyReferralCode(
                        code,
                      );
                    },
                    titleKey: isSuccess ? "" : "apply".tr(),
                    icon: isSuccess
                        ? Icon(Icons.check_rounded, color: mainGreenColor)
                        : null,
                    btColor: isSuccess ? rateButtonSuccess : secBlueColor,
                    textColor: mainBlueColor,
                    w: isSuccess ? 50.w : 80.w,
                    hi: 50.h,
                    loading: isLoading,
                  ),
                ],
              );
            },
          ),
          SizedBox(height: edge * 0.3),
          SubTitleText(
            text: "on_time_use".tr(),
            fontSize: 14,
            color: blue300,
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }
}
