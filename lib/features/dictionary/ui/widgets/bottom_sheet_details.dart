import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

void showBottomSheetDetails(
    BuildContext context,
    String? word,
    String? type,
    List<String>? mean,
    String? exampleText,
    String? exampleMeaning,
    final Function fun,
    String? imagePath,
    ) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Allow full height control
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    backgroundColor: Colors.white,
    builder: (_) {
      return DraggableScrollableSheet(
        initialChildSize: 0.5, // Start at 60% of screen height
        minChildSize: 0.4, // Minimum 40% of screen height
        maxChildSize: 0.9, // Maximum 90% of screen height
        expand: false,
        builder: (context, scrollController) {
          return Padding(
            padding: EdgeInsets.all(edge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar indicator
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                SizedBox(height: edge),

                // Header section - fixed at top
                Row(
                  children: [
                    TitleText(
                      text: word.toString(),
                      color: blue900,
                    ),
                    SizedBox(width: edge / 2),
                    SubTitleText(
                      text: type.toString(),
                    ),
                    Spacer(),
                    PressScale(
                      onTap: () => fun(),
                      child: Container(
                        decoration: BoxDecoration(
                            color: mainBlueColor,
                            borderRadius: BorderRadius.circular(radiusInner)),
                        child: Padding(
                          padding: EdgeInsets.all(edge / 1.5),
                          child: SvgPicture.asset(
                            Assets.svgsVolumeWhite,
                            height: 12,
                            width: 13,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: edge),

                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image section
                        if (imagePath != null && imagePath.isNotEmpty)
                          Center(
                            child: Image.network(
                              imagePath,
                              height: 170,
                              fit: BoxFit.fitWidth,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 200,
                                  color: Colors.grey[200],
                                  child: Center(
                                    child: Icon(
                                      Icons.image_not_supported,
                                      color: Colors.grey[400],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        SizedBox(height: edge),

                        // Meanings section
                        if (mean != null && mean.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: mean.asMap().entries.map((entry) {
                              int index = entry.key;
                              String meaning = entry.value;
                              return Padding(
                                padding: EdgeInsets.only(bottom: 4),
                                child: SubTitleText(
                                  text: index == mean.length - 1
                                      ? meaning // No comma for last item
                                      : '$meaning,',
                                  fontSize: 18,
                                  color: blue600,
                                  align: TextAlign.end,
                                ),
                              );
                            }).toList(),
                          ),

                        SizedBox(height: edge / 1.5),

                        // // Examples section
                        // if (exampleText != null || exampleMeaning != null) ...[
                        //   SubTitleText(
                        //     text: "Examples:",
                        //     fontSize: 16,
                        //     color: blue900,
                        //   ),
                        //   SizedBox(height: edge / 2),
                        //   Container(
                        //     width: double.infinity,
                        //     decoration: BoxDecoration(
                        //         color: blue50,
                        //         borderRadius: BorderRadius.circular(radiusInput / 2)),
                        //     child: Padding(
                        //       padding: EdgeInsets.all(edge / 1.2),
                        //       child: Column(
                        //         crossAxisAlignment: CrossAxisAlignment.start,
                        //         children: [
                        //           if (exampleText != null)
                        //             SubTitleText(
                        //               text: exampleText,
                        //               color: blue600,
                        //               fontSize: 14,
                        //               align: TextAlign.start,
                        //             ),
                        //           if (exampleText != null && exampleMeaning != null)
                        //             SizedBox(height: edge / 1.5),
                        //           if (exampleMeaning != null)
                        //             SubTitleText(
                        //               text: exampleMeaning,
                        //               color: blue600,
                        //               fontSize: 14,
                        //               align: TextAlign.start,
                        //             ),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        // ],

                        // Extra padding at bottom for better scrolling
                        SizedBox(height: edge * 2),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}