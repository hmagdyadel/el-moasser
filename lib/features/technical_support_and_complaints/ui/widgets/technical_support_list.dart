import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/assets.dart';
import '../technical_support_and_complaints_screen.dart';
import 'technical_support_nested_title_widget.dart';

class TechnicalSupportList extends StatelessWidget {
  final List<FaqItem> items;
  final String searchQuery;
  final String Function(String) normalizeArabic;
  final VoidCallback onClearSearch;

  const TechnicalSupportList({
    super.key,
    required this.items,
    required this.searchQuery,
    required this.normalizeArabic,
    required this.onClearSearch,
  });

  // Builds a TextSpan that highlights matched segments in secOrangeColor
  TextSpan _buildHighlightedText(
    String text,
    String query,
    TextStyle defaultStyle,
  ) {
    if (query.trim().isEmpty) {
      return TextSpan(text: text, style: defaultStyle);
    }

    final normalizedQuery = normalizeArabic(query.toLowerCase());
    final normalizedText = normalizeArabic(text.toLowerCase());

    final spans = <TextSpan>[];
    int start = 0;

    while (start < text.length) {
      final matchIndex = normalizedText.indexOf(normalizedQuery, start);
      if (matchIndex == -1) {
        spans.add(TextSpan(text: text.substring(start), style: defaultStyle));
        break;
      }

      // Text before match
      if (matchIndex > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, matchIndex),
            style: defaultStyle,
          ),
        );
      }

      // Highlighted match
      spans.add(
        TextSpan(
          text: text.substring(matchIndex, matchIndex + normalizedQuery.length),
          style: defaultStyle.copyWith(
            color: mainOrangeColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

      start = matchIndex + normalizedQuery.length;
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(edge * 2),
        child: EmptyWidget(
          iconUrl: Assets.svgsNoSearchResult,
          title: "faqs_empty_search_title".tr(),
          subtitle: "faqs_empty_search_hint".tr(),
          customButtonLabel: "try_search_again".tr(),
          onCustomButtonTap: onClearSearch
        ),
      );
    }

    return Container(
      width: width.w,
      padding: EdgeInsets.all(edge),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          final item = items[index];

          return TechnicalSupportNestedTitleWidget(
            titleSpan: _buildHighlightedText(
              item.question,
              searchQuery,
              // match the same TextStyle SubTitleText uses in your app
              const TextStyle(fontSize: 14, color: Colors.black),
            ),
            subtitleSpan: _buildHighlightedText(
              item.answer,
              searchQuery,
              const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: edge * 0.5);
        },
      ),
    );
  }
}
