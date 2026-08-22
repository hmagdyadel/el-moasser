import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/navigation_service.dart';
import '../../logic/settings_cubit.dart';
import '../../logic/settings_states.dart';

void showDeleteAccountDialog(BuildContext context) {
  final settingsCubit = context.read<SettingsCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: settingsCubit,
      child: _DeleteAccountBottomSheet(),
    ),
  );
}

class _DeleteAccountBottomSheet extends StatefulWidget {
  const _DeleteAccountBottomSheet();

  @override
  State<_DeleteAccountBottomSheet> createState() =>
      _DeleteAccountBottomSheetState();
}

class _DeleteAccountBottomSheetState extends State<_DeleteAccountBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsCubit, SettingsStates>(
      listener: (context, state) async {
        if (state is SuccessSettingsStates) {
          context.pop();

          // ✅ Call NavigationService directly instead of ProfileCubit
          if (!NavigationService.isLoggingOut && context.mounted) {
            await NavigationService.handleLogout();
          }
        } else if (state is ErrorSettingsStates) {
          context.showErrorToast(state.message);
        }
      },
      child: Padding(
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
                  text: "delete_account".tr(),
                  color: mainRedColor,
                  fontSize: 24,
                ),
                SizedBox(height: edge * 0.7),
                SubTitleText(
                  text: "delete_account_subtitle".tr(),
                  fontSize: 16,
                  color: blue800,
                  align: TextAlign.start,
                ),
                SizedBox(height: edge * 0.9),
                InputText(
                  hint: "password_hint".tr(),
                  title: "password".tr(),
                  controller: _passwordController,
                  isPassword: true,
                ),
                SizedBox(height: edge * 1.5),
                BlocBuilder<SettingsCubit, SettingsStates>(
                  builder: (context, state) {
                    final isLoading = state is LoadingSettingsStates;
                    return Row(
                      children: [
                        Expanded(
                          child: GoButton(
                            fun: () {
                                    context.read<SettingsCubit>().deleteAccount(
                                      _passwordController.text,
                                    );
                                  },
                            loading: isLoading,
                            titleKey: isLoading ? "" : "delete".tr(),
                            btColor: mainRedColor,
                            textColor: whiteColor,
                          ),
                        ),
                        SizedBox(width: edge * 0.5),
                        Expanded(
                          child: GoButton(
                            fun: isLoading ? null : () => context.pop(),
                            titleKey: "back".tr(),
                            btColor: secBlueColor,
                            textColor: mainBlueColor,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: edge * 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
