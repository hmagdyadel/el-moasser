import 'package:cached_network_image/cached_network_image.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SliderCard extends StatelessWidget {
  final String title;
  final String description;
  final String discount;
  final String image;
  final Color? color;

  const SliderCard({
    super.key,
    required this.title,
    required this.description,
    required this.discount,
    required this.image,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: edge * 0.25),
      decoration: BoxDecoration(
        color: color ?? mainBlueColor,
        borderRadius: BorderRadius.circular(radiusInner),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: EdgeInsets.only(top: edge),
            child: _iconWidget(image, context),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // Fill the card and start from the top so the title sits at the
              // same height on every slide. Centering a shrink-wrapped column
              // pushed the title down whenever the subtitle was one line.
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Matches the icon's top padding, so both line up.
                SizedBox(height: edge),
                // The carousel's height is a fixed .h value, so on a short-lived
                // landscape frame (returning from a rotated viewer) the text no
                // longer fits. Flexible lets it clip instead of overflowing.
                Flexible(
                  child: TitleText(
                    text: title,
                    color: whiteColor,
                    fontSize: width.w > 500 ? 24 : 20,
                    align: TextAlign.start,
                  ),
                ),
                SizedBox(height: edge * 0.5),
                Flexible(
                  child: SubTitleText(
                    text: description,
                    color: whiteColor,
                    fontSize: width.w > 500 ? 20 : 16,
                    maxLines: 2,
                    align: TextAlign.start,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconWidget(String? image, BuildContext context) {
    final isSvg = (image ?? '').toLowerCase().endsWith('.svg');

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomRight: Radius.circular(radiusInner),
      ),
      child: isSvg
          ? SvgPicture.network(
              image ?? '',
              width: width.w > 500 ? 160 : 100,
              height: width.w > 500 ? 160 : 100,
              fit: BoxFit.fill,
            )
          : CachedNetworkImage(
              imageUrl: image ?? '',
              width: width.w > 500 ? 160 : 100,
              height: width.w > 500 ? 160 : 100,
              fit: BoxFit.fill,
              errorWidget: (context, url, error) => SizedBox.shrink(),
            ),
    );
  }
}