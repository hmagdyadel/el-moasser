import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/services/audio_service.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/learn_object_and_points_handle/shareable_widget.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../logic/claim_points_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ClaimPointsScreen extends StatefulWidget {
  // final ClaimPointsModel claimPointsModel;
  final int points;

  const ClaimPointsScreen({super.key, required this.points});

  @override
  State<ClaimPointsScreen> createState() => _ClaimPointsScreenState();
}

class _ClaimPointsScreenState extends State<ClaimPointsScreen> {
  final AudioService _audioService = AudioService();
  bool _hasPopped = false; // ✅ Prevent multiple pops
  late final claimPointsCubit = context.read<ClaimPointsCubit>();

  @override
  void initState() {
    super.initState();
   _playCoinsSound();
  }

  /// Play coin collection sound
  void _playCoinsSound() {
    try {
      _audioService.playAudio(src: Assets.soundsWin, isAsset: true);
    } catch (e) {
      debugPrint('Failed to play coin sound: $e');
    }
  }

  void _safePop([dynamic result]) {
    if (_hasPopped) return;
    _hasPopped = true;
    //print(result);
    context.pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // ✅ Prevent back button during operations
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // User tried to go back - allow it
          _safePop(widget.points);
        }
      },
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width:DeviceUtilities().isTablet(context)?500: 320,
            height:DeviceUtilities().isTablet(context)?500: 430,
            margin: .all(edge),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Align(
                  alignment: .bottomCenter,
                  child: Container(
                    width: width.w,
                    height:DeviceUtilities().isTablet(context)?460: 370,

                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: .circular(20),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 120),
                        TitleText(
                          text: "congratulations".tr(),
                          color: mainBlueColor,
                          fontSize: 30,
                        ),
                        SizedBox(height: edge * 0.6),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: TitleText(
                            text: "claim_points_title".tr(
                              args: [widget.points.toString()],
                            ),
                            color: blue800,
                            fontSize: 20,
                            maxLine: 2,
                          ),
                        ),
                        SizedBox(height: edge * 0.6),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: SubTitleText(
                            text: "claim_points_hint".tr(
                              args: [widget.points.toString()],
                            ),
                            color: blue500,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            SizedBox(width: 20),
                            Expanded(
                              child: GoButton(
                                w: 300,
                                fun: () {
                                  _safePop(widget.points);
                                },
                                titleKey: 'claim_points'.tr(),
                              ),
                            ),
                            SizedBox(width: 10),
                            PressScale(
                              onTap: () async {
                                XFile imageBytes = await shareableImageWidget(
                                  points: widget.points,
                                  isRtl: context.locale.languageCode == 'ar',
                                );
                                SharePlus.instance.share(
                                  ShareParams(
                                    previewThumbnail: imageBytes,
                                    files: [imageBytes],
                                  ),
                                );
                              },
                              child: Container(
                                width: 55,
                                height: 55,
                                padding: .all(12),
                                decoration: BoxDecoration(
                                  color: secBlueColor,
                                  borderRadius: .circular(radiusInput),
                                ),
                                child: SvgPicture.asset(
                                  Assets.svgsShare,
                                  colorFilter: .mode(mainBlueColor, .srcIn),
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                          ],
                        ),
                        SizedBox(height: edge ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: .topCenter,
                  child: Container(
                    width: 160,
                    height: 150,
                    alignment: Alignment.center,
                    child: SvgPicture.asset(Assets.svgsPointBox),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
