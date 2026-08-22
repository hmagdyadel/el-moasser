import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';

class LibraryShimmerLoading extends StatelessWidget {
  const LibraryShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final double cardWidth = (width - edge * 2 - 15) / 2;
    final double cardHeight = cardWidth / 0.85;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Fake TabBar — matches PublicTabBar height and padding
        SizedBox(
          height: 58,
          child: Row(
            children: [
              SizedBox(width: edge),
              ShimmerPlaceholder(
                height: 38,
                width: 100,
                borderRadius: BorderRadius.circular(radius),
              ),
              SizedBox(width: edge * 0.4),
              ShimmerPlaceholder(
                height: 38,
                width: 110,
                borderRadius: BorderRadius.circular(radius),
              ),
              SizedBox(width: edge * 0.4),
              ShimmerPlaceholder(
                height: 38,
                width: 90,
                borderRadius: BorderRadius.circular(radius),
              ),
            ],
          ),
        ),

        // Divider line — matches PublicTabBar dividerColor
        Container(height: 0.5, color: Colors.grey.shade300),

        SizedBox(height: edge * 0.5),

        // Content area with same horizontal padding as tabs
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search bar + filter button
                Row(
                  children: [
                    Expanded(
                      child: ShimmerPlaceholder(
                        height: 48,
                        width: double.infinity,
                        borderRadius: BorderRadius.circular(radiusInput),
                      ),
                    ),
                    SizedBox(width: edge * 0.4),
                    ShimmerPlaceholder(
                      height: 48,
                      width: 48,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                  ],
                ),
                SizedBox(height: edge),

                // Grade label
                ShimmerPlaceholder(
                  height: 18,
                  width: 180,
                  borderRadius: BorderRadius.circular(radius),
                ),
                SizedBox(height: edge * 0.5),

                // Horizontal cards row
                SizedBox(
                  height: cardHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    separatorBuilder: (_, _) => SizedBox(width: 15),
                    itemBuilder: (context, index) {
                      return ShimmerPlaceholder(
                        height: double.infinity,
                        width: cardWidth,
                        borderRadius: BorderRadius.circular(radiusInput),
                      );
                    },
                  ),
                ),

                SizedBox(height: edge),

                // Second label
                ShimmerPlaceholder(
                  height: 18,
                  width: 140,
                  borderRadius: BorderRadius.circular(radius),
                ),
                SizedBox(height: edge * 0.5),

                // Second horizontal cards row
                SizedBox(
                  height: cardHeight,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    separatorBuilder: (_, _) => SizedBox(width: 15),
                    itemBuilder: (context, index) {
                      return ShimmerPlaceholder(
                        height: double.infinity,
                        width: cardWidth,
                        borderRadius: BorderRadius.circular(radiusInput),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}