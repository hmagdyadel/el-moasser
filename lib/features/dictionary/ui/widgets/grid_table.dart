import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/dictionary_response.dart';

class GridTableWidget extends StatelessWidget {
  const GridTableWidget({required this.dictionaryDataModel, super.key});

  final DictionaryDataModel dictionaryDataModel;

  @override
  Widget build(BuildContext context) {
    final items = dictionaryDataModel.gridDataList ?? [];
    debugPrint('🟡 GridTable [${dictionaryDataModel.sectionName}] items: ${items.length}');

    return Container(
      margin: EdgeInsets.all(edge),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: edge * 0.5,
              vertical: edge * 0.2,
            ),
            decoration: BoxDecoration(
              color: mainBlueColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radiusInner),
                topRight: Radius.circular(radiusInner),
              ),
            ),
            child: SubTitleText(
              text: dictionaryDataModel.sectionName ?? "",
              fontSize: 16,
              color: whiteColor,
            ),
          ),

          // Grid
          Container(
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(radiusInner),
                bottomRight: Radius.circular(radiusInner),
              ),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(edge * 0.5),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.6,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final word = item.firstWord;
                final translations =
                    word?.translations
                        ?.map((t) => t.translation ?? "")
                        .where((t) => t.isNotEmpty)
                        .join(" - ") ??
                    "";

                return Container(
                  padding: EdgeInsets.all(edge * 0.5),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(radiusInner),
                    border: Border.all(color: blue200),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(
                        text: word?.name ?? "",
                        fontSize: 16,
                        color: blue800,
                        align: TextAlign.center,
                      ),
                      if (translations.isNotEmpty) ...[
                        SizedBox(height: edge / 4),
                        SubTitleText(
                          text: translations,
                          fontSize: 13,
                          color: blue600,
                          align: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
