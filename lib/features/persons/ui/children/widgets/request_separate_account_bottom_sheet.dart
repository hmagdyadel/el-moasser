import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../../generated/assets.dart';
import '../../../../login/data/models/login_response.dart';
import '../../../logic/persons_cubit.dart';
import 'separate_account_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showRequestSeparateAccountBottomSheet(
  BuildContext context,
  UserDataModel childDetails,
) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) =>
        _RequestSeparateAccountBottomSheet(childDetails: childDetails),
  );
}

class _RequestSeparateAccountBottomSheet extends StatefulWidget {
  const _RequestSeparateAccountBottomSheet({required this.childDetails});

  final UserDataModel childDetails;

  @override
  State<_RequestSeparateAccountBottomSheet> createState() =>
      _RequestSeparateAccountBottomSheetState();
}

class _RequestSeparateAccountBottomSheetState
    extends State<_RequestSeparateAccountBottomSheet> {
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
              DragHandle(),
              SizedBox(height: edge * 0.4),

              PressScale(
                onTap: () {
                  final cubit = context.read<PersonsCubit>();
                  context.pop();
                  showSeparateAccountBottomSheet(
                    context,
                    widget.childDetails,
                    cubit,
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(radiusInput),
                    color: blue50,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(Assets.svgsSeparateAccount),
                      SizedBox(width: edge * 0.5),
                      SubTitleText(
                        text: "unlink_child_account".tr(),
                        align: TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 1.2),
            ],
          ),
        ),
      ),
    );
  }
}
