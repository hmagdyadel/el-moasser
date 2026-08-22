import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/app_enums.dart';
import '../../../features/landing/ui/widgets/qr_code_dialog_box.dart';
import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/user_utilities.dart';
import '../managers/color_manager.dart';
import 'login_bottom_sheet.dart';

class QrScanner extends StatelessWidget {
  const QrScanner({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (UserUtilities().isAuthenticated) {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            isDismissible: false,
            backgroundColor: Colors.transparent,
            builder: (_) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: const QrCodeDialogBox(),
              );
            },
          );
        } else {
          loginBottomSheet(context);
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: edge * 0.25),

        padding: EdgeInsets.all(10),
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: blue900.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(radius * 2),
        ),
        child: SvgPicture.asset(
          Assets.svgsSubscribeIcon,
          colorFilter:  UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name
              ?  ColorFilter.mode(mainBlueColor, BlendMode.srcIn)
              : null,
        ),
      ),
    );
  }
}
