import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/subject_tree/logic/subject_tree_cubit.dart';
import 'package:el_moasser_app/features/subject_tree/ui/index_list_widget.dart';
import 'package:el_moasser_app/features/subjects/ui/widgets/subject_appbar.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/app_enums.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/draggable_bubble_widget.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../chat_bot/ui/widgets/animated_ai_icon.dart';
import '../../study_plan/ui/student_study_plan_card.dart';
import '../../subject_statistics/ui/subject_statistics_card.dart';
import '../data/model/subject_list_response.dart';
import 'widgets/free_subject_container.dart';
import '../../../core/theming/widgets/subscribers_avatars_widget.dart';
import '../../../core/theming/widgets/safe_image_widget.dart';
import '../../../core/mixins/coin_animation_mixin.dart';

class SubjectDetailsScreen extends StatefulWidget {
  const SubjectDetailsScreen({required this.subject, super.key});

  final SubjectModel subject;

  @override
  State<SubjectDetailsScreen> createState() => _SubjectDetailsScreenState();
}

class _SubjectDetailsScreenState extends State<SubjectDetailsScreen>
    with TickerProviderStateMixin, CoinAnimationMixin {
  late final cubit = context.read<SubjectTreeCubit>();
  final GlobalKey pointsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    cubit.getSubjectTree(widget.subject.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: subjectAppBarAppBar(context, widget.subject, pointKey: pointsKey),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  (widget.subject.colorCode ?? defaultColor).hexToColor(),
                  (widget.subject.colorCode ?? defaultColor)
                      .hexToColor()
                      .withValues(alpha: 0.6),
                  whiteColor,
                  whiteColor,
                  whiteColor,
                ],
              ),
            ),
            child: RefreshIndicator(
              onRefresh: () async {
                cubit.getSubjectTree(widget.subject.id!);
              },
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    Container(
                      height: 135,
                      width: width.w,
                      padding: EdgeInsets.symmetric(
                        horizontal: edge,
                        vertical: edge * 0.5,
                      ),

                      child: Directionality(
                          textDirection:  widget.subject.track?.lang == "ar"?TextDirection.rtl:.ltr,
                          child: Row(
                            crossAxisAlignment: .center,
                            mainAxisAlignment: .center,
                            children: [
                              SizedBox(
                                width: 100.w,
                                height: 100.h,
                                child: (widget.subject.iconPath?.isNotEmpty ?? false)
                                    ? SafeImageWidget(
                                  imageUrl: widget.subject.iconPath ?? '',
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.contain,
                                )
                                    : SvgPicture.asset(
                                  Assets.svgsDefaultIcon,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              SizedBox(width: edge / 2),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: .center,
                                  children: [
                                    TitleText(
                                      text: widget.subject.name ?? 'subject name',
                                      align: TextAlign.start,
                                      color: mainBlueColor,
                                    ),
                                    SizedBox(height: edge / 2),
                                    Row(
                                      children: [
                                        IntrinsicWidth(
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: edge * 0.6,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _accessColor(
                                                widget.subject.accessLevel ?? AccessLevelEnum.paid.value,
                                              ),
                                              borderRadius: BorderRadius.circular(
                                                40,
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                SubTitleText(
                                                  text: _accessText(
                                                    widget.subject.accessLevel ?? AccessLevelEnum.paid.value,
                                                  ),
                                                  fontSize: 16,
                                                  color: _textColor(
                                                    widget.subject.accessLevel ?? AccessLevelEnum.paid.value,
                                                  ),
                                                ),
                                                if (widget.subject.subscribers !=
                                                    null &&
                                                    widget
                                                        .subject
                                                        .subscribers!
                                                        .isNotEmpty) ...[
                                                  SizedBox(width: edge * 0.5),
                                                  SubscribersAvatarsWidget(
                                                    subscribers:
                                                    widget.subject.subscribers!,
                                                    availableWidth: 80,
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          if (widget.subject.accessLevel == AccessLevelEnum.paid.value)
                            FreeSubjectContainer(subject: widget.subject),
                          SizedBox(height: edge / 2),
                          Row(
                            children: [
                              StudyPlanCardUi(
                                subjectID: widget.subject.id!,
                                pointsKey: pointsKey,
                                coinAnimationMixin: this,
                              ),
                              SizedBox(width: edge / 2),
                              SubjectStatisticsCardUi(
                                subjectId: widget.subject.id!,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IndexListWidget(isRTL: widget.subject.track?.lang == "ar"),
                    //   GeneralEvaluationCard(),
                  ],
                ),
              ),
            ),
          ),
          if(widget.subject.aiChatId!=null)
          DraggableBubbleWidget(
              onTap: () => context.pushNamed(
                Routes.chatScreen,
                arguments: widget.subject,
              ),
              child: Container(
                width: 67,
                height: 67,
                decoration:  BoxDecoration(
                  borderRadius: BorderRadius.circular(radiusInput),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: .center,
                  mainAxisAlignment: .center,
                  children: [
                    const AnimatedAiIcon(width: 45),
                    TitleText(
                      text: "ask_al_moasser".tr(),
                      fontSize: 6,
                      color: blue800,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _accessColor(int level) {
    if (level == 1) return mainOrangeColor; // subscribed
    if (level == 2) return mainBlueColor; // free
    return blue800.withValues(alpha: 0.1);
  }

  Color _textColor(int level) {
    debugPrint(level.toString());
    if (level == 1) return whiteColor; // subscribed
    if (level == 2) return whiteColor; // free
    return blue800;
  }

  String _accessText(int level) {
    if (level == 1) return 'subscribed'.tr();
    if (level == 2) return 'free'.tr();
    return 'not_subscribe'.tr();
  }
}
