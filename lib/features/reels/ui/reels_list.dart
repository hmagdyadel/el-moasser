import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/reels/logic/reels_cubit.dart';
import 'package:el_moasser_app/features/reels/logic/reels_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ReelsList extends StatefulWidget {
  const ReelsList({super.key});

  @override
  State<ReelsList> createState() => _ReelsListState();
}

class _ReelsListState extends State<ReelsList> {
  late final reelsCubit = context.read<ReelsCubit>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    reelsCubit.getReels();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      reelsCubit.loadMoreReels();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReelsCubit, ReelsStatus>(
      builder: (context, state) {
        final isLoading = state is ReelsLoading;
        final isEmpty = state is ReelsEmpty;
        final isLoadingMore = state is ReelsLoadingMore;
        final reels = reelsCubit.reels;

        return isEmpty?SizedBox.shrink():
          Container(
          margin: EdgeInsets.all(edge / 2),
          height: (DeviceUtilities().isTablet(context)?40.w: 65.w) + (edge / 2),
          width: width.w,
          child: isLoading
              ? Skeletonizer(
                  enabled: true,
                  effect: ShimmerEffect(
                    baseColor: Colors.grey[300]!,
                    highlightColor: Colors.grey[100]!,
                    duration: const Duration(milliseconds: 1000),
                  ),
                  child: ListView.builder(
                    itemCount: 3,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return Container(
                        width: DeviceUtilities().isTablet(context)?40.w: 65.w,
                        height: DeviceUtilities().isTablet(context)?40.w: 65.w,
                        margin: EdgeInsets.all(edge / 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: blue300, width: 2),
                          color: whiteColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ClipOval(
                            child: Skeleton.replace(
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.grey[300],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              : ListView.builder(
                  controller: _scrollController,
                  itemCount: reels.length + (isLoadingMore || reelsCubit.hasMore ? 1 : 0),
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    // Loading indicator at the end
                    if (index >= reels.length) {
                      return Container(
                        width: 65.w,
                        height: 65.w,
                        margin: EdgeInsets.all(edge / 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: whiteColor,
                        ),
                        child: Center(
                          child: SizedBox(
                            width: 24.w,
                            height: 24.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: mainBlueColor,
                            ),
                          ),
                        ),
                      );
                    }

                    final reel = reels[index];
                    final bool isUnread = reel.isViewed != true;

                    return PressScale(
                      onTap: () {
                        context
                            .pushNamed(Routes.reelDetails, arguments: index)
                            .then((value) {
                              reelsCubit.reorderReels();
                            });
                      },
                      child: Container(
                        width: DeviceUtilities().isTablet(context) ? 40.w : 65.w,
                        height: DeviceUtilities().isTablet(context) ? 40.w : 65.w,
                        margin: EdgeInsets.all(edge / 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isUnread ? mainBlueColor : Colors.grey,
                            width: 2,
                          ),
                          color: whiteColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: ClipOval(
                            child: SizedBox.expand(
                              child: Image.network(
                                reel.thumbnailUrl!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
