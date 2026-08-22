import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';

class NotificationShimmerLoading extends StatelessWidget {
  const NotificationShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Skeleton TabBar
        _buildShimmerTabBar(),
        SizedBox(height: edge * 0.5),
        // Skeleton content
        Expanded(
          child: _buildShimmerList(),
        ),
      ],
    );
  }

  Widget _buildShimmerTabBar() {
    return Container(
      height: 58,
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Row(
        children: [
          _buildShimmerTab(),
          SizedBox(width: edge * 0.4),
          _buildShimmerTab(),
          SizedBox(width: edge * 0.4),
          _buildShimmerTab(),
        ],
      ),
    );
  }

  Widget _buildShimmerTab() {
    return ShimmerPlaceholder(
      height: 38,
      width: 80,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  Widget _buildShimmerList() {
    return ListView.separated(
      itemCount: 5,
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: edge),
      itemBuilder: (context, index) {
        return ShimmerPlaceholder(
          height: 100,
          width: width,
          borderRadius: BorderRadius.circular(radiusInner),
        );
      },
      separatorBuilder: (context, index) => SizedBox(height: edge * 0.5),
    );
  }
}