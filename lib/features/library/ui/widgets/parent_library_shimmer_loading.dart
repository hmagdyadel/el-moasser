import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';

class ParentLibraryShimmerLoading extends StatelessWidget {
  const ParentLibraryShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = DeviceUtilities().isTablet(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;

        final double visibleCards = isTablet ? 3 : 2.15;
        const double spacing = 15;

        final double totalSpacing = spacing * (visibleCards - 1);

        final double cardWidth = (availableWidth - (edge * 2) - totalSpacing) / visibleCards;

        final double cardHeight = cardWidth / 0.7;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge * .5),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: edge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Search + Filter
                    Row(
                      children: [
                        Expanded(
                          child: ShimmerPlaceholder(height: 48, width: double.infinity, borderRadius: BorderRadius.circular(radiusInput)),
                        ),
                        SizedBox(width: edge * .4),
                        ShimmerPlaceholder(height: 48, width: 48, borderRadius: BorderRadius.circular(radiusInput)),
                      ],
                    ),

                    SizedBox(height: edge),

                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.only(bottom: edge),
                        itemCount: 4,
                        separatorBuilder: (_, _) => SizedBox(height: edge),
                        itemBuilder: (context, groupIndex) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Grade title
                              ShimmerPlaceholder(height: 18, width: 180, borderRadius: BorderRadius.circular(radius)),

                              SizedBox(height: edge * .5),

                              /// Horizontal subject cards
                              SizedBox(
                                height: cardHeight,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: 5,
                                  separatorBuilder: (_, _) => const SizedBox(width: 15),
                                  itemBuilder: (context, index) {
                                    return SubjectCardShimmer(width: cardWidth, height: cardHeight);
                                  },
                                ),
                              ),
                            ],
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
      },
    );
  }
}

class SubjectCardShimmer extends StatelessWidget {
  final double width;
  final double height;

  const SubjectCardShimmer({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.only(top: edge * 0.5),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput)),
      child: Column(
        children: [
          SizedBox(height: edge),

          Expanded(
            child: ShimmerPlaceholder(
              width: width * .65,
              height: double.infinity,
              borderRadius: BorderRadius.circular(12),
            ),
          ),

          SizedBox(height: edge),

          ShimmerPlaceholder(width: width, height: 4, borderRadius: BorderRadius.circular(2)),

          SizedBox(height: edge),

          ShimmerPlaceholder(width: width * .75, height: 20, borderRadius: BorderRadius.circular(8)),

          SizedBox(height: edge * .2),

          ShimmerPlaceholder(width: width * .55, height: 16, borderRadius: BorderRadius.circular(8)),
        ],
      ),
    );
  }
}
