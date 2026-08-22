import 'package:easy_localization/easy_localization.dart' as tr;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/storage_utilities.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/html_latex_view.dart';
import '../../../core/theming/widgets/language_switcher.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../logic/onboarding_cubit.dart';
import '../logic/onboarding_state.dart';
import 'widgets/animated_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<OnboardingCubit>();
    return Scaffold(
      body: Stack(
        children: const [
          _BackgroundImage(),
          _BottomAnimatedImage(),
          _MainContent(),
        ],
      ),
    );
  }
}

class _BackgroundImage extends StatelessWidget {
  const _BackgroundImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      height: 300.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imagesOnboardingBackground),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _BottomAnimatedImage extends StatelessWidget {
  const _BottomAnimatedImage();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) => previous != current,
      builder: (_, _) {
        return AnimatedPositioned(
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOut,
          bottom: cubit.currentIndex == 2 ? -20 : -300,
          left: 0,
          right: 0,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: SvgPicture.asset(Assets.svgsBottomOnboarding, width: width.w),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  final OnboardingCubit cubit;

  const _Header({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.all(edge),
        child: Row(
          children: [
            const LanguageSwitcher(),
            const Spacer(),
            if (cubit.currentIndex != cubit.onBoardingList.length - 1)
              GestureDetector(
                onTap: () {
                  StorageUtilities.setString("onBoarding", 'seen');
                  context.pushNamedAndRemoveUntil(
                    Routes.loginScreen,
                    predicate: false,
                  );
                },
                child: TitleText(
                  text: "skip".tr(context: context),
                  fontSize: 16,
                  color: mainBlueColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PageViewSection extends StatelessWidget {
  final OnboardingCubit cubit;
  final bool isLoading;

  const _PageViewSection({required this.cubit, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: cubit.pageController,
        itemCount: isLoading ? 3 : cubit.onBoardingList.length,
        onPageChanged: cubit.changeIndex,
        itemBuilder: (_, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: heightEdge),
                _ImageSection(
                  cubit: cubit,
                  index: index,
                  isLoading: isLoading,
                  isTablet: DeviceUtilities().isTablet(context),
                ),
                SizedBox(height: heightEdge),
                _DotsIndicator(cubit: cubit, isLoading: isLoading),
                SizedBox(height: heightEdge),
                _TitleSection(cubit: cubit, index: index, isLoading: isLoading),
                SizedBox(height: heightEdge / 2),
                _DescriptionSection(
                  cubit: cubit,
                  index: index,
                  isLoading: isLoading,
                ),
                //SizedBox(height: heightEdge),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ImageSection extends StatelessWidget {
  final OnboardingCubit cubit;
  final int index;
  final bool isLoading;
  final bool isTablet;

  const _ImageSection({
    required this.cubit,
    required this.index,
    required this.isLoading,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isTablet ? 350.w : 320.w,
      height: isTablet ? 300.w : 300.w,
      child: isLoading
          ? const SizedBox.shrink()
          : SvgPicture.network(
              cubit.onBoardingList[index].metadata?.imagePath ?? '',
              fit: BoxFit.fill,
            ),
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final OnboardingCubit cubit;
  final bool isLoading;

  const _DotsIndicator({required this.cubit, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final count = isLoading ? 3 : cubit.onBoardingList.length;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: CircleAvatar(
            radius: 5,
            backgroundColor: index == cubit.currentIndex
                ? mainBlueColor
                : blue50,
          ),
        ),
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  final OnboardingCubit cubit;
  final int index;
  final bool isLoading;

  const _TitleSection({
    required this.cubit,
    required this.index,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Skeleton.leaf(
            child: Container(
              height: 25,
              width: 200,
              decoration: BoxDecoration(
                color: blue100,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          )
        : SizedBox(
            height: 50,
            width: width.w,

            child: Center(
              child: HtmlLatexView(
                htmlText:
                cubit.onBoardingList[index].descriptions?.getNameByContext(
                  context,
                ) ??
                    "",
                isCentered: true,
                // htmlText: '''
                // <span style="font-size:18px;font-weight:700;color:#2f5f9e;text-align:center;">مرحباً بك في تطبيق<span style="color:#e53935;"> المعاصر 🎯 </span>التفاعلي</span>
                // ''',
              ),
            ),
          );
  }
}

class _DescriptionSection extends StatelessWidget {
  final OnboardingCubit cubit;
  final int index;
  final bool isLoading;

  const _DescriptionSection({
    required this.cubit,
    required this.index,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final bool isTablet = DeviceUtilities().isTablet(context);
    return isLoading
        ? Skeleton.leaf(
            child: Container(
              height: 18,
              width: 300,
              decoration: BoxDecoration(
                color: blue100,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          )
        : SizedBox(
            width: isTablet ? 230.w : width.w,
            child: SubTitleText(
              text:
                  cubit.onBoardingList[index].metadata?.description
                      ?.getNameByContext(context) ??
                  '',
              maxLines: 2,
              fontSize: 16,
            ),
          );
  }
}

class _MainContent extends StatelessWidget {
  const _MainContent();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();

    return Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: width.w,
        height: height.h,
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
          buildWhen: (previous, current) => previous != current,
          builder: (_, _) {
            final isLoading = cubit.onBoardingList.isEmpty;

            return Skeletonizer(
              enabled: isLoading,
              child: Column(
                children: [
                  SizedBox(height: context.getSafeAreaHeight(context)),
                  _Header(cubit: cubit),
                  _PageViewSection(cubit: cubit, isLoading: isLoading),
                  AnimatedButton(
                    bigSize: cubit.currentIndex == 2,
                    onTap: () => cubit.goToNextPage(context),
                  ),
                  SizedBox(height: heightEdge * 5),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
