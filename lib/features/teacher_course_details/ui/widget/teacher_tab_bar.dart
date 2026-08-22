import 'package:collection/collection.dart';
import 'package:el_moasser_app/core/constants/string_constants.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';

/// A tab-bar-only strip — no TabBarView, no Column wrapper.
/// Designed to live inside a SliverPersistentHeader so it stays
/// pinned while NestedScrollView collapses the rest of the header.
class TeacherTabBar extends StatelessWidget {
  final List<String> tabs;
  final TabController controller;
  final List<int>? badgeCounts;

  const TeacherTabBar({super.key, required this.tabs, required this.controller, this.badgeCounts});

  static const double height = 54 + 10; // tab bar + bottom spacing

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: whiteColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 54,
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
              tabs: tabs
                  .mapIndexed(
                    (tabIndex, tab) => Container(
                      padding: EdgeInsets.zero,
                      child: Row(
                        children: [
                          if (tabIndex == 0) SizedBox(width: edge),
                          AnimatedBuilder(
                            animation: controller,
                            builder: (context, _) {
                              final isActive = controller.index == tabIndex;
                              final count = _badgeCount(tabIndex);
                              return Container(
                                height: 38,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: isActive ? mainBlueColor : whiteColor,
                                  borderRadius: BorderRadius.circular(radius),
                                ),
                                child: Tab(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(tab),
                                      if (!isActive && count > 0) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            count > 99 ? '99+' : count.toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              height: 1.0,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          if (tabIndex == tabs.length - 1) SizedBox(width: edge),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  int _badgeCount(int index) {
    final counts = badgeCounts;
    if (counts == null || index >= counts.length) return 0;
    return counts[index];
  }
}

/// SliverPersistentHeaderDelegate that pins TeacherTabBar.
class TeacherTabBarDelegate extends SliverPersistentHeaderDelegate {
  final List<String> tabs;
  final TabController controller;
  final List<int>? badgeCounts;

  // topPadding removed entirely — delegate height must equal what the widget paints
  const TeacherTabBarDelegate({required this.tabs, required this.controller, this.badgeCounts});

  static const double _height = 54 + 10; // must match TeacherTabBar.height exactly

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return TeacherTabBar(tabs: tabs, controller: controller, badgeCounts: badgeCounts);
  }

  @override
  bool shouldRebuild(TeacherTabBarDelegate oldDelegate) =>
      oldDelegate.tabs != tabs ||
      oldDelegate.controller != controller ||
      oldDelegate.badgeCounts != badgeCounts;
}
