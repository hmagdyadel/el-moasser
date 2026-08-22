import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../core/theming/widgets/x_button.dart';
import '../../../../login/data/models/login_response.dart';
import '../../../logic/persons_cubit.dart';
import '../../../logic/persons_state.dart';

void showActivateChildAccountBottomSheet(BuildContext context, UserDataModel childDetails) {
  final personsCubit = context.read<PersonsCubit>();
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider.value(
      value: personsCubit,
      child: _ActivateChildAccountBottomSheet(childDetails: childDetails),
    ),
  );
}

class _ActivateChildAccountBottomSheet extends StatefulWidget {
  const _ActivateChildAccountBottomSheet({required this.childDetails});

  final UserDataModel childDetails;

  @override
  State<_ActivateChildAccountBottomSheet> createState() => _ActivateChildAccountBottomSheetState();
}

class _ActivateChildAccountBottomSheetState extends State<_ActivateChildAccountBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PersonsCubit, PersonsState>(
      listener: (context, state) {
        state.maybeWhen(
          successActivate: (_) async {
            Navigator.of(context).pop();
            await context.pushNamed(Routes.childDetails, arguments: widget.childDetails);
            if (context.mounted) {
              UserUtilities().activeChildForParent = null;
              context.read<PersonsCubit>().getLinkedUsers();
            }
          },
          error: (error) {
            UserUtilities().activeChildForParent = null;
            context.showErrorToast(error.errorMessage ?? "unknown_error".tr());
          },
          orElse: () {},
        );
      },
      child: BlocSelector<PersonsCubit, PersonsState, bool>(
        selector: (state) => state.maybeWhen( loadingActivate: () => true,
          orElse: () => false,),
        builder: (context, isLoading) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
                    XButton(onTap: () => context.pop(), iconColor: mainBlueColor),
                    SizedBox(height: edge * 0.4),
                    TitleText(text: "reactive".tr(), color: mainBlueColor, fontSize: 24),
                    SizedBox(height: edge * 0.4),
                    SubTitleText(
                      text: "reactive_hint".tr(),
                      align: TextAlign.start,
                      color: blue800,
                      fontSize: 16,
                    ),
                    SizedBox(height: edge * 1.2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: GoButton(
                            fun: isLoading
                                ? () {}
                                : () {
                              UserUtilities().activeChildForParent = widget.childDetails;
                              context.read<PersonsCubit>().activateChild();
                                  },
                            titleKey: isLoading ? "" : "reactive_title".tr(),
                            btColor: mainBlueColor,
                            loading: isLoading,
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
        },
      ),
    );
  }
}
