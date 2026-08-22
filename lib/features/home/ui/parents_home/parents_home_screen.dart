
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/persons/logic/persons_cubit.dart';
import 'package:el_moasser_app/features/persons/logic/persons_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/user_utilities.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../notifications/logic/notification_cubit.dart';
import '../../../persons/ui/children/home_children_list.dart';
import '../../../persons/ui/children/widgets/add_new_child_choices.dart';
import '../../../reels/logic/reels_cubit.dart';
import '../../../reels/ui/reels_list.dart';
import '../../../slider/presentation/logic/slider_cubit.dart';
import '../../../slider/presentation/ui/public_sliders.dart';
import 'widgets/parents_home_header.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ParentsHomeScreen extends StatefulWidget {
  const ParentsHomeScreen({super.key});

  @override
  State<ParentsHomeScreen> createState() => _ParentsHomeScreenState();
}

class _ParentsHomeScreenState extends State<ParentsHomeScreen>  {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      backgroundColor: whiteColor,
      color: mainBlueColor,
      onRefresh: () async {
        final futures = <Future>[
          context.read<ReelsCubit>().getReels(),
          context.read<SliderCubit>().getPublicSliders(),
          context.read<PersonsCubit>().getLinkedUsers(),
          if (UserUtilities().isAuthenticated)
            context.read<NotificationCubit>().getGeneralInformation(),
        ];
        await Future.wait(futures);
      },
      child: Column(
        children: [
          parentsHomeHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  PublicSliders(),
                  ReelsList(),
                  SizedBox(height: edge * 0.8),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: edge),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TitleText(text: "children".tr(), color: blue800, fontSize: 20),
                        BlocBuilder<PersonsCubit, PersonsState>(
                          builder: (context, state) {
                            final hasChildren = context.read<PersonsCubit>().linkedUserList?.isNotEmpty ?? false;
                            if (!hasChildren) {
                              return const SizedBox.shrink();
                            }
                            return PressScale(
                              onTap: () {
                                if (context.mounted) {
                                  showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      isDismissible: false,
                                      builder: (context) => AddNewChildChoices()
                                  );
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.all(edge * 0.4),
                                decoration: BoxDecoration(color: secBlueColor, borderRadius: BorderRadius.circular(radiusInput)),
                                child: Row(
                                  children: [
                                    TitleText(text: "add_child".tr(), color: mainBlueColor, fontSize: 14),
                                    SizedBox(width: edge * 0.1),
                                    Icon(Icons.add, color: mainBlueColor, fontWeight: FontWeight.w500),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: edge * 0.5),
                  HomeChildrenList(),
               //   HtmlLatexView(htmlText: htmlForTest,)


                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
