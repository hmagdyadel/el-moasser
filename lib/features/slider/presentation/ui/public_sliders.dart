import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';
import '../../../../core/constants/app_enums.dart';
import '../../domain/entities/slider_entity.dart';
import '../logic/slider_cubit.dart';
import '../logic/slider_status.dart';
import 'widgets/slider_card.dart';

class PublicSliders extends StatefulWidget {
  const PublicSliders({super.key});

  @override
  State<PublicSliders> createState() => _PublicSlidersState();
}

class _PublicSlidersState extends State<PublicSliders> {
  @override
  void initState() {
    context.read<SliderCubit>().getPublicSliders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SliderCubit, SliderStatus<List<SliderEntity>>>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, current) {
        return current.whenOrNull(
              success: (sliders) {
                return sliders.isEmpty
                    ? SizedBox.shrink()
                    : _buildCarousel(context, sliders);
              },
              loading: () => _buildLoadingShimmer(),
            ) ??
            SizedBox.shrink();
      },
    );
  }

  Widget _buildCarousel(BuildContext context, List<SliderEntity> sliders) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            UserUtilities().userDataForActiveAccount?.userType ==
                    UserTypeEnum.teacher.name
                ? aiColor.withValues(alpha: 0.25)
                : secBlueColor,
            whiteColor, // Bottom color
          ],
        ),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: CarouselSlider(
          options: CarouselOptions(
            height: DeviceUtilities().isTablet(context) ? 140.h : 115.h,
            autoPlay: true,
            aspectRatio: 1,
            viewportFraction: 0.93,
            animateToClosest: true,
          ),
          items: sliders.map<Widget>((offer) {
            return GestureDetector(
              onTap: () => _handleSliderTap(context, offer),
              child: SliderCard(
                title: offer.title ?? 'get_discount'.tr(),
                description: offer.subtitle ?? "discount_50_hint".tr(),
                discount: '${offer.offer}%',
                image: offer.image ?? '',
                color: offer.backGroundColor?.hexToColor(),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _handleSliderTap(BuildContext context, SliderEntity offer) async {
    final link = offer.link ?? "";
    if (offer.isExternal == 1) {
      try {
        await launchUrl(Uri.parse(link));
      } catch (e) {
        if (context.mounted) {
          context.showErrorToast("cant_open_link".tr());
        }
      }
    } else {
      if (offer.type == 'screen') {
        context.pushNamed(link);
      } else if (offer.type == 'link') {
        // An ad of this type carries its target in `link`; without
        // one the viewer would crash parsing an empty URL.
        if (link.isEmpty) {
          context.showErrorToast("cant_open_link".tr());
          return;
        }
        final learningObject = LearningObjectModel(
          id: offer.loId,
          name: offer.title,
          mediaFile: link,
          orientation: 1,
          typeName: 'html',
        );
       // final isRTL = context.locale.languageCode == 'ar';
        if ((offer.loId ?? '').isNotEmpty) {
          // Ads that name a learning object go through the shared
          // handler, so the visit is timed and points are claimed
          // the same way LosWidget does it.
          await openLearningObject(
            context: context,
            learningObject: learningObject,
           // isRTL: isRTL,
          );
        } else {
          // Nothing to claim points against — open the viewer
          // directly. The route unpacks a map; passing the model
          // bare threw "LearningObjectModel is not a subtype of
          // Map<String, dynamic>".
          context.pushNamed(
            Routes.urlViewerScreen,
            arguments: {
              'learningObject': learningObject,
              //'isRTL': isRTL,
            },
          );
        }
      } else {
        debugPrint("offer type is ${offer.type}");
      }
    }
  }

  Widget _buildLoadingShimmer() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: edge),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            UserUtilities().userDataForActiveAccount?.userType ==
                    UserTypeEnum.teacher.name
                ? aiColor.withValues(alpha: 0.25)
                : secBlueColor,
            whiteColor, // Bottom color
          ],
        ),
      ),
      child: ShimmerPlaceholder(
        height: DeviceUtilities().isTablet(context) ? 140.h : 115.h,
        width: width.w,
        borderRadius: BorderRadius.circular(radiusInner),
      ),
    );
  }
}