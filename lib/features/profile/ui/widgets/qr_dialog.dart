import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';

void showQrBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const _QrBottomSheet(),
  );
}

class _QrBottomSheet extends StatelessWidget {
  const _QrBottomSheet();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 0.5.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            children: [
              // ── Body ─────────────────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: edge),
                      XButton(
                        onTap: () => context.pop(),
                        //iconPath: Assets.svgsArrowLeft,
                      ),
                      SizedBox(height: edge * 0.2),
                      Center(
                        child: TitleText(
                          text: "qr".tr(),
                          color: mainBlueColor,
                          fontSize: 24,
                        ),
                      ),
                      SizedBox(height: edge * 0.7),
                      Center(
                        child: Container(
                          width: 270,
                          height: 220,
                          padding: EdgeInsets.symmetric(horizontal: edge),

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(radiusInput),
                            child:
                                UserUtilities()
                                        .userDataForActiveAccount
                                        ?.qrCodeUrl ==
                                    null
                                ? QrImageView(
                                    data:
                                        UserUtilities()
                                            .userDataForActiveAccount
                                            ?.userCode ??
                                        "",
                                    version: QrVersions.auto,
                                    backgroundColor: Colors.white,
                                    eyeStyle: QrEyeStyle(
                                      eyeShape: QrEyeShape.square,
                                      color: blue900,
                                    ),
                                    errorCorrectionLevel: QrErrorCorrectLevel.H,
                                  )
                                : SvgPicture.network(
                                    "${UserUtilities().userDataForActiveAccount?.qrCodeUrl}",
                                  ),
                          ),
                        ),
                      ),
                      SizedBox(height: edge),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: edge * 0.7),
                        child: SubTitleText(
                          text: "qr_description".tr(),
                          align: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
