import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../managers/color_manager.dart';
import 'go_button.dart';
import 'loader.dart';
import 'custom_check_box.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// A multi-select bottom sheet list that uses checkboxes.
/// Items must have `.id` (String?). Display name is resolved from
/// `.descriptions` (Name?) if available, otherwise falls back to `.name` (String?).
class BottomSheetMultiSelectList extends StatefulWidget {
  /// Currently selected items (used to pre-check items when opening).
  final List<dynamic> selectedValues;

  /// The full list of items to display.
  final List<dynamic> list;

  /// Title displayed at the top of the bottom sheet.
  final String? titleHint;

  /// Whether to show a loading state.
  final bool loading;

  /// Callback when user confirms the selection.
  final Function(List<dynamic>) onConfirm;

  /// Text for the confirm button.
  final String? confirmButtonText;

  const BottomSheetMultiSelectList({
    required this.selectedValues,
    required this.list,
    required this.onConfirm,
    this.titleHint,
    this.loading = false,
    this.confirmButtonText,
    super.key,
  });

  @override
  State<BottomSheetMultiSelectList> createState() =>
      _BottomSheetMultiSelectListState();
}

class _BottomSheetMultiSelectListState
    extends State<BottomSheetMultiSelectList> {
  late List<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _selectedIds = widget.selectedValues
        .map((e) => e.id as String?)
        .whereType<String>()
        .toList();
  }

  bool _isSelected(dynamic item) {
    return _selectedIds.contains(item.id);
  }

  void _toggleItem(dynamic item) {
    setState(() {
      final id = item.id as String?;
      if (id == null) return;
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  String _getItemDisplayName(dynamic item, BuildContext context) {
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
              text: widget.titleHint ?? "",
              fontSize: 18,
              color: mainBlueColor,
            ),
            if (widget.loading)
              SizedBox(
                  height: 100.h, child: Loader(color: mainBlueColor)),
            SizedBox(height: edge),
            if (!widget.loading)
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: 0.50 * height.h,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: widget.list.length,
                  itemBuilder: (context, index) {
                    final item = widget.list[index];
                    final isSelected = _isSelected(item);

                    return PressScale(
                      onTap: () => _toggleItem(item),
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
                            CustomCheckBox(
                              isChecked: isSelected,
                              onChanged: (_) => _toggleItem(item),
                            ),
                            SizedBox(width: edge * 0.5),
                            Expanded(
                              child: SubTitleText(
                                text: _getItemDisplayName(item, context),
                                color: blue700,
                                align: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            SizedBox(height: edge),
            GoButton(
              fun: () {
                // Build the confirmed list from the full list
                final confirmedItems = widget.list
                    .where((item) => _selectedIds.contains(item.id))
                    .toList();
                widget.onConfirm(confirmedItems);
                context.pop();
              },
              titleKey: widget.confirmButtonText ?? "confirm".tr(),
            ),
            SizedBox(height: edge),
          ],
        ),
      ),
    );
  }
}
