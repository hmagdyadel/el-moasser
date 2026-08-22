
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/generated/assets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

//import '../../../../core/helpers/user_utilities.dart';
//import '../../../../core/theming/widgets/login_bottom_sheet.dart';


import '../../../../core/theming/widgets/drag_handle.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../persons/ui/children/widgets/scan_child_qr_code.dart';
import 'qr_code_dialog_box.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class SelectQrCodeTypeBox extends StatelessWidget {
  const SelectQrCodeTypeBox({super.key});



  @override
  Widget build(BuildContext context) {
    final actions = [
      ActionButtonItem(
        icon: Assets.svgsArIcon,
        title: "AR",
        onTap: () =>context.pop(),
      ),
      ActionButtonItem(
        icon: Assets.svgsBarcodeIcon,
        title: "Barcode",
        onTap: () async{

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
        },

      ),

      ActionButtonItem(
        icon: Assets.svgsQrIcon,
        title: "QR Code",
        // Only the parent landing FAB opens this sheet, so "QR code" means a
        // child's personal code and the scan ends in a link request. The
        // navigator is taken before the sheet closes: this context dies with it,
        // and the rest of the flow outlives both.
        onTap: () async {
          final navigator = Navigator.of(context);
          navigator.pop();
          await scanChildQrCode(navigator);
        },
      ),
    ];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// 👇 NOW it will be flush to the top
          DragHandle(),
          SizedBox(height: edge/2),
          Row(
            children: [
              XButton(onTap: () => context.pop()),
              SizedBox(width: edge / 2),
              TitleText(
                text: "scan_qr".tr(),
                color: mainBlueColor,
              ),
            ],
          ),

          SizedBox(height: edge),

          SizedBox(
            height: 120,
            child: Row(
              children: actions
                  .map(
                    (item) => Expanded(
                  child: Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: edge / 4),
                    child: ActionButton(item: item),
                  ),
                ),
              )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}


class ActionButton extends StatelessWidget {
  final ActionButtonItem item;

  const ActionButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: item.onTap,
      child: Container(
        alignment: Alignment.center,
        //padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInner),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(item.icon),
            const SizedBox(height: 8),
            SubTitleText(
              text: item.title,
              fontSize: 14,
              color: blue600,
            ),
          ],
        ),
      ),
    );
  }
}


class ActionButtonItem {
  final String icon;
  final String title;
  final VoidCallback onTap;

  const ActionButtonItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}
