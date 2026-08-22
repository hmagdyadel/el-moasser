import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:collection/collection.dart';
import '../../../generated/assets.dart';
import '../managers/color_manager.dart';
import 'loader.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class BottomSheetList extends StatelessWidget {
  final dynamic value;
  final dynamic list;

  // final String hint;
  // final String? title;
  final String? titleHint;
  final bool radio;
  final Function(dynamic) onChange;
  final bool loading;
  final String Function(BuildContext context, dynamic item)? itemTextBuilder;

//  final bool enable;
  // final double? w;

  const BottomSheetList({
    required this.value,
    required this.list,
    //required this.hint,
    required this.onChange,
    //this.title,
    this.titleHint,
    this.loading = false,
    this.radio = true,
    this.itemTextBuilder,
    super.key,
  });

  /// Resolves an item's identity. Plain [String] items act as their own id;
  /// objects fall back to their `.id` getter.
  String? _idOf(dynamic item) {
    if (item == null) return null;
    if (item is String) return item;
    try {
      return item.id as String?;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(edge),
        width: width.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            TitleText(
              text: titleHint ?? "",
              fontSize: 18,
              color: mainBlueColor,
            ),
            if (loading)
              SizedBox(
                  height: 100.h, child:  Loader(color: mainBlueColor)),
            SizedBox(height: edge),
            if (!loading)
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: 0.60 * height.h,
                ),
                child: RadioGroup<String?>(
                  groupValue: _idOf(value),
                  onChanged: (id) {
                    var selectedItem = (list as List).firstWhereOrNull(
                      (e) => _idOf(e) == id,
                    );
                    if (selectedItem != null) {
                      onChange(selectedItem);
                    }
                  },
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      bool isSelected = value == item;
                      if (!isSelected && value != null && item != null) {
                        isSelected = _idOf(value) == _idOf(item);
                      }

                      return PressScale(
                        onTap: () => onChange(item),
                        child: Container(
                          height: 55.h,
                          padding: EdgeInsets.symmetric(
                              horizontal: edge * 0.5, vertical: 0.25 * edge),
                          margin: EdgeInsets.only(bottom: 0.5 * edge),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                            border: Border.all(
                              color: isSelected
                                  ? mainBlueColor
                                  : Colors.transparent,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              if (radio)
                                Radio<String?>(
                                  value: _idOf(item),
                                  activeColor: mainBlueColor,
                                ),
                                Expanded(
                                  child: SubTitleText(
                                    text: itemTextBuilder != null
                                        ? itemTextBuilder!(context, item)
                                        : _getFallbackText(context, item),
                                    color: blue700,
                                    align: TextAlign.start,
                                  ),
                                ),
                              if (!radio)
                                Transform.rotate(
                                  angle: !(context.locale.languageCode == "ar")
                                      ? 3.14
                                      : 0,
                                  child: SvgPicture.asset(Assets.svgsArrowLeft),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            SizedBox(height: edge * 2),
          ],
        ),
      ),
    );
  }

  String _getFallbackText(BuildContext context, dynamic item) {
    if (item is String) return item.tr();
    try {
      final descriptions = item.descriptions as Name?;
      final name = descriptions?.getNameByContext(context);
      if (name != null && name.isNotEmpty) return name;
    } catch (_) {}
    try {
      final name = item.name as String?;
      if (name != null && name.isNotEmpty) return name;
    } catch (_) {}
    return "";
  }
}
