import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/home/ui/student_home/widgets/shimmer_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionShimmerCard extends StatelessWidget {
  const QuestionShimmerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(edge),
      width: width.w,
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: .circular(radiusInput)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerPlaceholder(width: 150, height: 16, borderRadius: BorderRadius.circular(4)),
                  SizedBox(height: 8,),
                  ShimmerPlaceholder(width: 80, height: 12, borderRadius: BorderRadius.circular(4)),
                ],
              ),
              Spacer(),
              ShimmerPlaceholder(width: 24, height: 24, borderRadius: BorderRadius.circular(12)),
            ],
          ),
          SizedBox(height: 12,),
          ShimmerPlaceholder(width: double.infinity, height: 12, borderRadius: BorderRadius.circular(4)),
          SizedBox(height: 6,),
          ShimmerPlaceholder(width: 200, height: 12, borderRadius: BorderRadius.circular(4)),
          SizedBox(height: 12,),
          
          LayoutBuilder(
            builder: (context, constraints) {
              final halfWidth = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List.generate(4, (index) {
                  return Container(
                    width: halfWidth,
                    padding: .all(8),
                    decoration: BoxDecoration(
                      color: blue100,
                      borderRadius: .circular(10),
                    ),
                    child: Row(
                      children: [
                        ShimmerPlaceholder(width: 25, height: 25, borderRadius: BorderRadius.circular(12.5)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ShimmerPlaceholder(width: double.infinity, height: 12, borderRadius: BorderRadius.circular(4)),
                        ),
                      ],
                    ),
                  );
                }),
              );
            },
          )
        ],
      ),
    );
  }
}
