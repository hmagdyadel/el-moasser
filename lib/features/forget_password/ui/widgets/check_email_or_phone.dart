import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/error_line.dart';
import 'package:el_moasser_app/features/forget_password/logic/forget_password_cubit.dart';
import 'package:el_moasser_app/features/forget_password/logic/forget_password_states.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';

class CheckEmailOrPhone extends StatelessWidget {
  const CheckEmailOrPhone({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SubTitleText(
            text: "enter_email_description".tr(),
            color: blue600,
            align: TextAlign.start,
          ),
          SizedBox(
            height: edge,
          ),
          InputText(
            title: "phoneNumber_or_email".tr(),
            hint: "enter_phoneNumber_or_email".tr(),
            controller: context.read<ForgetPasswordCubit>().user,
            onChanged: (value) {
              context.read<ForgetPasswordCubit>().onIdentifierChanged(value);
            },
          ),
          BlocBuilder<ForgetPasswordCubit, ForgetPasswordStates>(
            builder: (context, state) {
              return state.whenOrNull(
                error: (error) {
                  if (error.validations?['identifier'] != null) {
                    return Column(
                      children: error.validations?['identifier']
                          ?.map((e) {
                        return ErrorLine(text: e);
                      })
                          .toList() ??
                          [],
                    );
                  }
                  return const SizedBox.shrink();
                },
                validationErrors: (errors) {
                  final identifierErrors = errors.where((e) => e.contains("phone_or_email"));
                  if (identifierErrors.isEmpty) return const SizedBox.shrink();

                  return Column(
                    children: identifierErrors.map((e) => ErrorLine(text: e.tr())).toList(),
                  );
                },
              ) ??
                  const SizedBox.shrink();
            },
          )
        ],
      ),
    );
  }
}
