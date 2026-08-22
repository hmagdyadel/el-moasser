import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// A button/field that shows selected items as chips and opens a bottom sheet
/// for multi-selection. Each chip has an X to remove it individually.
class MultiSelectChipsButton extends StatelessWidget {
  /// Currently selected items. Each item must have `.id` and either
  /// `.descriptions` (Name) or `.name` (String).
  final List<dynamic> selectedItems;

  /// Hint text when no items are selected.
  final String hint;

  /// Label displayed above the field.
  final String? title;

  /// Whether the bottom sheet can be opened.
  final bool canOpen;

  /// Builder for the bottom sheet content.
  final Widget Function(BuildContext)? sheetBuilder;

  /// Called when an item is removed via its chip's X button.
  final Function(dynamic item)? onRemove;

  final Color? backgroundColor;

  const MultiSelectChipsButton({
    required this.selectedItems,
    required this.hint,
    this.title,
    this.canOpen = true,
    this.sheetBuilder,
    this.onRemove,
    this.backgroundColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            TitleText(
              text: title ?? "",
              fontSize: 14,
              color: blue800,
              align: TextAlign.start,
            ),
            SizedBox(height: edge / 4),
          ],
          PressScale(
            onTap: () {
              if (canOpen && sheetBuilder != null) {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) {
                    return sheetBuilder!(context);
                  },
                );
              }
            },
            child: Container(
              width: width.w,
              constraints: BoxConstraints(minHeight: 50),
              padding: EdgeInsets.symmetric(
                  horizontal: edge * 0.5, vertical: edge * 0.3),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(radiusInput),
                border: Border.all(color: blue300, width: 1),
              ),
              child: selectedItems.isEmpty
                  ? Row(
                      children: [
                        Expanded(
                          child: SubTitleText(
                            text: hint,
                            fontSize: 14,
                            align: TextAlign.start,
                            color: blue300,
                          ),
                        ),
                        Transform.rotate(
                          angle:
                              !(context.locale.languageCode == "ar") ? 3.14 : 0,
                          child: SvgPicture.asset(Assets.svgsArrowLeft),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: edge * 0.4,
                            runSpacing: edge * 0.3,
                            children: [
                              ...selectedItems.map(
                                (item) => _buildChip(context, item),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            top: edge * 0.3,
                            left: edge * 0.2,
                            right: edge * 0.2
                          ),
                          child: PressScale(
                            onTap: () {
                              if (canOpen && sheetBuilder != null) {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (context) {
                                    return sheetBuilder!(context);
                                  },
                                );
                              }
                            },
                            child: Transform.rotate(
                              angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                              child: SvgPicture.asset(
                                Assets.svgsArrowLeft,
                                colorFilter: ColorFilter.mode(
                                    blue500, BlendMode.srcIn),
                                width: 16,
                                height: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(BuildContext context, dynamic item) {
    // Try to get display name from descriptions (Name) or name (String)
    String displayName;
    try {
      final descriptions = item.descriptions as Name?;
      displayName = descriptions?.getNameByContext(context) ?? item.name ?? "";
    } catch (_) {
      try {
        displayName = item.name ?? "";
      } catch (_) {
        displayName = "";
      }
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.45),
      decoration: BoxDecoration(
        color: backgroundColor != null ? blue200 : blue100,
        borderRadius: BorderRadius.circular(radius*0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          PressScale(
            onTap: () => onRemove?.call(item),
            child: Icon(
              Icons.close,
              size: 20,
              color: blue800,
            ),
          ),
          SizedBox(width: edge * 0.3),
          Flexible(
            child: SubTitleText(
              text: displayName,
              fontSize: 11,
              color: mainBlueColor,
              align: TextAlign.start,
            ),
          ),

        ],
      ),
    );
  }
}
