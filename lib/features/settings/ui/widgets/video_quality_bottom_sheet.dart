import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';



class VideoQualityBottomSheet extends StatefulWidget {
  final String? selectedValue;

  const VideoQualityBottomSheet({super.key, this.selectedValue});

  @override
  State<VideoQualityBottomSheet> createState() =>
      _VideoQualityBottomSheetState();
}

class _VideoQualityBottomSheetState extends State<VideoQualityBottomSheet> {
  late String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedValue ?? 'auto';
  }

  void _pick(String value) {
    setState(() => _selected = value);
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      Navigator.pop(context, value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final kQualityOptions = [
      ('auto'.tr(), 'auto'),
      ('360 p', '360'),
      ('480 p', '480'),
      ('720 p', '720'),
    ];
    return SizedBox(
      height: 0.4.sh,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
        child: Container(
          color: whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: edge, right: edge, left: edge),
                child: TitleText(
                  text: "choose_video_quality".tr(),
                  color: mainBlueColor,
                  fontSize: 18,
                  align: TextAlign.start,
                ),
              ),

              // ── options list ─────────────────────────────────────────
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    horizontal: edge,
                    vertical: edge * 0.9,
                  ),
                  itemCount: kQualityOptions.length,
                  separatorBuilder: (_, _) => SizedBox(height: edge * 0.4),
                  itemBuilder: (context, index) {
                    final (label, value) = kQualityOptions[index];
                    return _QualityOption(
                      label: label,
                      value: value,
                      selected: _selected,
                      onTap: _pick,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── single option row ────────────────────────────────────────────────────────

class _QualityOption extends StatelessWidget {
  final String label;
  final String value;
  final String? selected;
  final ValueChanged<String> onTap;

  const _QualityOption({
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  bool get _isSelected => selected == value;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () => onTap(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(
          color: _isSelected ? mainBlueColor.withValues(alpha: 0.08) : blue50,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(
            color: _isSelected ? mainBlueColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // radio circle
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isSelected
                      ? mainBlueColor
                      : blue800.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isSelected ? 12 : 0,
                height: _isSelected ? 12 : 0,
                decoration:  BoxDecoration(
                  shape: BoxShape.circle,
                  color: mainBlueColor,
                ),
              ),
            ),
            SizedBox(width: edge * 0.6),
            Directionality(textDirection: .ltr, child: SubTitleText(
              text: label,
              color: _isSelected ? mainBlueColor : blue800,
              fontSize: 15,
            ),)
          ],
        ),
      ),
    );
  }
}
