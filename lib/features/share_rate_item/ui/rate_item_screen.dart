import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/device_utilities.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../data/models/rate_item_request.dart';
import '../logic/share_rate_item_cubit.dart';
import '../logic/share_rate_item_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class RateItemScreen extends StatefulWidget {
  final LearningObjectModel? losModel;

  const RateItemScreen({super.key, this.losModel});

  @override
  State<RateItemScreen> createState() => _RateItemScreenState();
}

class _RateItemScreenState extends State<RateItemScreen> {
  int? _selectedIndex;
  bool _rateSent = false;
  final TextEditingController _commentController = TextEditingController();

  final List<String> _svgs = [
    Assets.svgsVeryBad,
    Assets.svgsLowEmoji,
    Assets.svgsFair,
    Assets.svgsGood,
    Assets.svgsHighEmoji,
  ];

  final List<String> _labels = ["very_bad", "bad", "fair", "good", "excellent"];

  void _onSend() {
    if (_selectedIndex == null) {
      context.showSuccessToast("select_rate_or_comment".tr());
      return;
    }

    final rating = (_selectedIndex! + 1).toString();
    final comment = _commentController.text.trim().isEmpty
        ? null
        : _commentController.text.trim();

    context.read<ShareRateItemCubit>().getNotificationsCount(
      widget.losModel?.id ?? '',
      RateItemRequest(rating: rating, comment: comment),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ShareRateItemCubit, ShareRateItemStates>(
      listener: (context, state) {
        state.whenOrNull(
          success: () => setState(() => _rateSent = true),
          error: (message) => context.showErrorToast(message),
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: TitleText(
            text: "rate_item".tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
          centerTitle: false,
          leadingWidth: DeviceUtilities().isTablet(context) ? 200 : 70,
          leading: Row(
            children: [
              SizedBox(width: edge),
              PressScale(
                onTap: () => context.pop(),
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: blue800.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_outlined,
                    color: mainBlueColor,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SubTitleText(
                text: "rate_item_title".tr(),
                color: blue800,
                fontSize: 12,
                align: TextAlign.start,
              ),
              SizedBox(height: 15),
              TitleText(
                text: "rate_item_degree".tr(),
                color: blue800,
                fontSize: 12,
              ),
              SizedBox(height: 10),

              /// 🔥 Rating UI
              OrientationBuilder(
                builder: (context, orientation) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      const itemCount = 5;
                      const spacing = 10.0;

                      /// 👇 Portrait
                      if (orientation == Orientation.portrait) {
                        final totalSpacing = spacing * (itemCount - 1);

                        final itemSize = ((constraints.maxWidth - totalSpacing) /
                            itemCount)
                            .clamp(60.0, 80.0);

                        final padding = itemSize * 0.2;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(itemCount, (index) {
                            final isSelected = _selectedIndex == index;
                            return _buildItem(
                                itemSize, padding, index, isSelected);
                          }),
                        );
                      }

                      /// 👇 Landscape
                      else {
                        // Use 5 per row with adaptive sizing
                        final totalSpacing = spacing * (itemCount - 1);
                        final itemSize = ((constraints.maxWidth - totalSpacing) /
                            itemCount)
                            .clamp(50.0, 80.0);

                        final padding = itemSize * 0.18;

                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(itemCount, (index) {
                              final isSelected = _selectedIndex == index;
                              return _buildItem(
                                  itemSize, padding, index, isSelected);
                            }),
                          ),
                        );
                      }
                    },
                  );
                },
              ),

              SizedBox(height: 15),

              InputText(
                title: "your_comment".tr(),
                hint: "your_comment_hint".tr(),
                maxLine: 4,
                controller: _commentController,
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(
            horizontal: edge * 1.3,
            vertical: edge * 1.5,
          ),
          child: BlocBuilder<ShareRateItemCubit, ShareRateItemStates>(
            builder: (context, state) {
              final isLoading = state is Loading;

              return GoButton(
                fun: (_rateSent || isLoading) ? null : _onSend,
                titleKey:
                _rateSent ? "rate_sent".tr() : "send_rate".tr(),
                btColor:
                _rateSent ? rateButtonSuccess : mainBlueColor,
                loading: isLoading,
                textColor:
                _rateSent ? mainGreenColor : whiteColor,
                icon: _rateSent
                    ? SvgPicture.asset(
                  Assets.svgsSuccessIcon,
                  width: 20,
                  height: 20,
                )
                    : null,
              );
            },
          ),
        ),
      ),
    );
  }

  /// 🔥 Item Widget
  Widget _buildItem(
      double itemSize, double padding, int index, bool isSelected) {
    return PressScale(
      onTap: () => setState(() => _selectedIndex = index),
      child: SizedBox(
        width: itemSize,
        child: Column(
          children: [
            Container(
              width: itemSize,
              height: itemSize,
              padding: EdgeInsets.all(padding),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? mainBlueColor : blue50,
              ),
              child: SvgPicture.asset(
                _svgs[index],
                width: itemSize * 0.5,
                height: itemSize * 0.5,
              ),
            ),
            SizedBox(height: edge * 0.3),
            SubTitleText(
              text: _labels[index].tr(),
              color: isSelected ? mainBlueColor : blue800,
              fontSize: 11,
              align: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}