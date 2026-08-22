import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/models/name_model.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../generated/assets.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'loader.dart';
import 'custom_check_box.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// A multi-select bottom sheet list that uses checkboxes.
/// Items must have `.id` (String?). Display name is resolved from
/// `.descriptions` (Name?) if available, otherwise falls back to `.name` (String?).
class BottomSheetMultiSelectListRecursive extends StatefulWidget {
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

  const BottomSheetMultiSelectListRecursive({
    required this.selectedValues,
    required this.list,
    required this.onConfirm,
    this.titleHint,
    this.loading = false,
    this.confirmButtonText,
    super.key,
  });

  @override
  State<BottomSheetMultiSelectListRecursive> createState() =>
      _BottomSheetMultiSelectListState();
}

class _BottomSheetMultiSelectListState
    extends State<BottomSheetMultiSelectListRecursive> {
  late List<String> _selectedIds;
  final Set<String> _expandedIds = {};

  @override
  void initState() {
    super.initState();
    _selectedIds = widget.selectedValues
        .map((e) => e.id as String?)
        .whereType<String>()
        .toList();
  }

  List<dynamic> _childrenOf(dynamic item) {
    try {
      return (item.children as List?) ?? const [];
    } catch (_) {
      return const [];
    }
  }

  /// Collects [item] and every descendant id (skipping nulls).
  List<String> _allIds(dynamic item) {
    final ids = <String>[];
    final id = item.id as String?;
    if (id != null) ids.add(id);
    for (final child in _childrenOf(item)) {
      ids.addAll(_allIds(child));
    }
    return ids;
  }

  /// Leaf nodes follow [_selectedIds] directly. Parents are derived from
  /// their leaves: fully selected only when all leaves are selected.
  bool _isSelected(dynamic item) {
    final children = _childrenOf(item);
    if (children.isEmpty) return _selectedIds.contains(item.id);
    return children.every(_isSelected);
  }

  /// True when some — but not all — descendant leaves are selected.
  bool _isIndeterminate(dynamic item) {
    final children = _childrenOf(item);
    if (children.isEmpty) return false;
    final anySelected = children.any((c) => _isSelected(c) || _isIndeterminate(c));
    return anySelected && !_isSelected(item);
  }

  void _toggleItem(dynamic item) {
    setState(() {
      final ids = _allIds(item);
      if (ids.isEmpty) return;
      // Select all if not already fully selected, otherwise clear the subtree.
      final shouldSelect = !_isSelected(item);
      if (shouldSelect) {
        for (final id in ids) {
          if (!_selectedIds.contains(id)) _selectedIds.add(id);
        }
      } else {
        _selectedIds.removeWhere(ids.contains);
      }
    });
  }

  void _toggleExpand(dynamic item) {
    setState(() {
      final id = item.id as String?;
      if (id == null) return;
      if (_expandedIds.contains(id)) {
        _expandedIds.remove(id);
      } else {
        _expandedIds.add(id);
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
                    return itemBtn(item);
                  },
                ),
              ),
            SizedBox(height: edge),
            GoButton(
              fun: () {
                // Gather only selected leaf nodes (actual lessons). Parents are
                // derived from their leaves, so they're never stored directly.
                final confirmedItems = <dynamic>[];
                void collect(List<dynamic> items) {
                  for (final item in items) {
                    final children = _childrenOf(item);
                    if (children.isEmpty) {
                      if (_selectedIds.contains(item.id)) confirmedItems.add(item);
                    } else {
                      collect(children);
                    }
                  }
                }
                collect(widget.list);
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
  Widget itemBtn(dynamic item) {
    final isSelected = _isSelected(item);
    final isIndeterminate = _isIndeterminate(item);
    final children = _childrenOf(item);
    final id = item.id as String?;
    final isExpanded = id != null && _expandedIds.contains(id);

    final row = PressScale(
      onTap: () => _toggleItem(item),
      child: Container(
        constraints: BoxConstraints(minHeight: 44.h),
        padding: EdgeInsets.only(
          left: edge * 0.5,
          right: edge * 0.5,
          top: 0.3 * edge,
          bottom: 0.3 * edge,
        ),
        margin: EdgeInsets.only(bottom: 0.5 * edge),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(
            color: (isSelected || isIndeterminate)
                ? mainBlueColor
                : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            if (children.isNotEmpty)
              ...[PressScale(
                behavior: HitTestBehavior.opaque,
                onTap: () => _toggleExpand(item),
                child: Padding(
                  padding: EdgeInsets.only(right: edge * 0.4),
                  child: Transform.rotate(
                    angle: isExpanded ? 3.14159 : 0,
                    child: SvgPicture.asset(
                      Assets.svgsDownArrow,
                      colorFilter:
                      ColorFilter.mode(blue700, BlendMode.srcIn),
                      width: 10,
                      height: 10,
                    ),
                  ),
                ),
              ),SizedBox(width: 8,)]
            else
              ...[SizedBox(width: (8+edge * 0.4)+19,)],
            CustomCheckBox(
              size: 20,
              isChecked: isSelected,
              isIndeterminate: isIndeterminate,
              onChanged: (_) => _toggleItem(item),
            ),
            SizedBox(width: edge * 0.5),
            Expanded(
              child: SubTitleText(
                text: _getItemDisplayName(item, context),
                color: blue700,
                align: TextAlign.start,
                fontSize: 13,
                maxLines: 2,
                textOverflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );

    return Column(
      children: [
        row,
        if (isExpanded && children.isNotEmpty)
          Stack(
            children: [
              PositionedDirectional(
                start: 6.w,
                top: 0,
                bottom: 0,
                child: Container(width: 1.5, color: blue300),
              ),
              Column(
                children: children.map((child) {
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      PositionedDirectional(
                        start: 6.w,
                        top: 22.h,
                        child: Container(width: 14.w, height: 1.5, color: blue300),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.only(start: 20.w),
                        child: itemBtn(child),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
      ],
    );
  }
}
