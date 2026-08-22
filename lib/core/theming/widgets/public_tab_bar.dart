import 'package:collection/collection.dart';
import 'package:el_moasser_app/core/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';

class PublicTabBar extends StatefulWidget {
  final List<String> tabs;
  final List<Widget> widgets;
  final Function(int index)? onTabChanged;
  final int initialIndex;

  /// Optional external controller — when provided, PublicTabBar will NOT
  /// create its own controller.  The caller is responsible for disposal.
  final TabController? controller;

  /// Optional per-tab badge counts.  A value > 0 renders a small red dot
  /// with a count on that tab.  Length must equal [tabs.length] when provided.
  final List<int>? badgeCounts;
  final Widget? trailingWidget;

  /// Skeletonizes the header row — the tab labels and [trailingWidget] — while
  /// the screen's data loads, so it shimmers along with the tab content instead
  /// of sitting there fully rendered above a loading list. Opt-in: screens that
  /// don't pass it keep the header painted as before.
  final bool isLoading;

  const PublicTabBar({
    super.key,
    required this.tabs,
    required this.widgets,
    this.onTabChanged,
    this.initialIndex = 0,
    this.controller,
    this.badgeCounts,
    this.trailingWidget,
    this.isLoading = false,
  });

  @override
  State<PublicTabBar> createState() => _PublicTabBarState();
}

class _PublicTabBarState extends State<PublicTabBar>
    with TickerProviderStateMixin {
  TabController? _ownedController;

  TabController get _effectiveController =>
      widget.controller ?? _ownedController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _ownedController = TabController(
        animationDuration: Duration.zero,
        length: widget.tabs.length,
        vsync: this,
        initialIndex: widget.initialIndex,
      );
      _ownedController!.addListener(_onTabChange);
    } else {
      widget.controller!.addListener(_onTabChange);
    }
  }

  void _onTabChange() {
    final controller = _effectiveController;
    if (controller.indexIsChanging ||
        controller.index != controller.previousIndex) {
      setState(() {});
      widget.onTabChanged?.call(controller.index);
    }
  }

  @override
  void didUpdateWidget(PublicTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // If the caller swapped in a different external controller, re-wire listener.
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_onTabChange);
      widget.controller?.addListener(_onTabChange);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _ownedController!.removeListener(_onTabChange);
      _ownedController!.dispose();
    } else {
      widget.controller!.removeListener(_onTabChange);
    }
    super.dispose();
  }

  // bool get _hasAnyBadge =>
  //     widget.badgeCounts?.any((count) => count > 0) ?? false;

  @override
  Widget build(BuildContext context) {
    final controller = _effectiveController;

    return DefaultTabController(
      length: widget.tabs.length,
      child: Column(
        children: [
          SizedBox(
            height: 54,
            child: Skeletonizer(
              enabled: widget.isLoading,
              // Same shimmer the tab content uses, so header and list read as
              // one loading state.
              effect: const ShimmerEffect(baseColor: blue50, highlightColor: blue100),
              child: Stack(
              children: [
                Positioned.fill(
                  child: TabBar(
                    controller: controller,
                    isScrollable: true,
                    labelColor: whiteColor,
                    unselectedLabelColor: blue800,
                    overlayColor: WidgetStateProperty.all(whiteColor),
                    indicatorColor: whiteColor,
                    dividerHeight: 0.5,
                    dividerColor: blue200,
                    indicatorWeight: 3,
                    onTap: (_) => setState(() {}),
                    padding: EdgeInsets.zero,
                    labelPadding: EdgeInsets.zero,
                    tabAlignment: TabAlignment.start,
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: whiteColor,
                      fontFamily: fontName,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: fontName,
                    ),
                    tabs: widget.tabs
                        .mapIndexed(
                          (tabIndex, tab) => Container(
                            padding: EdgeInsets.symmetric(horizontal: 0),
                            child: Row(
                              children: [
                                if (tabIndex == 0) SizedBox(width: edge),
                                Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      height: 38,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      decoration: BoxDecoration(
                                        color: controller.index == tabIndex
                                            ? (mainBlueColor)
                                            : whiteColor,
                                        borderRadius: BorderRadius.circular(
                                          radius,
                                        ),
                                      ),
                                      child: Tab(text: tab),
                                    ),
                                    // ── Badge dot ────────────────────────────
                                    if (_badgeCount(tabIndex) > 0)
                                      PositionedDirectional(
                                        top: 0,
                                        end: 0,
                                        child: Container(
                                          constraints: const BoxConstraints(
                                            minWidth: 18,
                                            minHeight: 18,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          padding: const EdgeInsets.all(2),
                                          child: Text(
                                            _badgeCount(tabIndex) > 99
                                                ? '99+'
                                                : _badgeCount(
                                                    tabIndex,
                                                  ).toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                if (tabIndex == widget.tabs.length - 1)
                                  SizedBox(width: edge),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                if (widget.trailingWidget != null)
                  PositionedDirectional(
                    end: 0,
                    top: 0,
                    bottom: 0,
                    // Skeletonizer can't turn a picture-painting widget (the
                    // filter SVG) into a bone on its own, so it dropped out of
                    // the header entirely. Marking it a leaf paints it through
                    // the shimmer instead of skipping it.
                    child: Center(
                      child: Skeleton.leaf(
                        enabled: widget.isLoading,
                        child: widget.trailingWidget!,
                      ),
                    ),
                  ),
              ],
            ),
            ),
          ),
          SizedBox(height: edge * 0.5),
          Expanded(
            child: TabBarView(controller: controller, children: widget.widgets),
          ),
        ],
      ),
    );
  }

  int _badgeCount(int index) {
    final counts = widget.badgeCounts;
    if (counts == null || index >= counts.length) return 0;
    return counts[index];
  }
}
