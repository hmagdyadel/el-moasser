import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../generated/assets.dart';
import '../../../landing/ui/widgets/qr_code_dialog_box.dart';
import 'home_subject_card.dart';

import '../../../home/ui/student_home/widgets/general_analytics_banner.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';
import '../../../notifications/logic/notification_cubit.dart';
import '../../../reels/logic/reels_cubit.dart';
import '../../logic/scan_subject_cubit.dart';
import '../../logic/scan_subject_states.dart';
import '../../logic/subject_cubit.dart';
import '../../logic/subject_states.dart';

class SubjectGrid extends StatefulWidget {
  const SubjectGrid({super.key});

  @override
  State<SubjectGrid> createState() => _SubjectGridState();
}

class _SubjectGridState extends State<SubjectGrid> {
  @override
  void initState() {
    super.initState();
    context.read<SubjectCubit>().getHomeSubjectsList();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<SubjectCubit>();
    final bool isTablet = DeviceUtilities().isTablet(context);

    return BlocListener<ScanSubjectCubit, ScanSubjectStates>(
      listener: (context, scanState) {

        scanState.whenOrNull(
          success: (_) async {
            await Future.wait(<Future>[
              context.read<NotificationCubit>().getGeneralInformation(),
              context.read<ReelsCubit>().getReels(),
              context.read<SubjectCubit>().getHomeSubjectsList(),
            ]);
          },
        );
      },
      child: BlocConsumer<SubjectCubit, SubjectStates>(
        builder: (context, state) {
          return state.whenOrNull(
                loading: () {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: edge),
                    child: Column(
                      children: [
                        Skeletonizer(enabled: true,child: GeneralAnalyticsBanner()),
                        GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: width.w > 800
                                ? 5
                                : isTablet
                                ? 3
                                : 2,

                            childAspectRatio: width.w > 800 ? 0.80 : 0.82,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                          ),
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(vertical: edge * 0.5),
                          itemCount: cubit.subjectList?.length ?? 5,
                          shrinkWrap: true,

                          itemBuilder: (context, index) {
                            return BlocBuilder<SubjectCubit, SubjectStates>(
                              builder: (context, state) {
                                return ShimmerPlaceholder(
                                  borderRadius: BorderRadius.circular(radiusInput),
                                  height: 193.h,
                                  width: 171.w,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
                success: (response) => Padding(
                  padding:  EdgeInsets.symmetric(horizontal:edge ),
                  child: Column(
                    children: [
                      GeneralAnalyticsBanner(),
                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: width.w > 800
                              ? 4
                              : isTablet
                              ? 3
                              : 2,

                          childAspectRatio: width.w > 800 ? 0.85: 0.78,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        physics: NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: edge * 0.5),
                        itemCount: cubit.subjectList?.length ?? 5,
                        shrinkWrap: true,

                        itemBuilder: (context, index) {
                          var item = cubit.subjectList![index];

                          return HomeSubjectCard(
                            item: item,
                            onTap: () {
                              context.pushNamed(
                                Routes.subjectDetailsScreen,
                                arguments: item,
                              );
                            },
                          );
                        },
                      ),
                      SizedBox(height: edge),
                    ],
                  ),
                ),
              ) ??
              EmptyWidget(
                  iconUrl: Assets.svgsEmptySubjects,
                  title: "no_added_courses".tr(),
                  subtitle: "no_added_courses_hint".tr(),
                customButtonLabel: "subscribe".tr(),
                onCustomButtonTap: (){
                  if (UserUtilities().isAuthenticated) {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      isDismissible: false,
                      backgroundColor: Colors.transparent,
                      builder: (_) {
                        return Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          child: const QrCodeDialogBox(),
                        );
                      },
                    );
                  } else {
                    loginBottomSheet(context);
                  }
                },
              );
        },
        listener: (context, state) {
          state.whenOrNull(
            error: (error) {
              context.showErrorToast(error);
            },
          );
        },
      ),
    );
  }
}

Color hexToColor(String hexColor) {
  hexColor = hexColor.replaceAll('#', '');
  if (hexColor.length == 6) {
    hexColor = 'FF$hexColor'; // Add alpha if not present
  }
  return Color(int.parse(hexColor, radix: 16));
}
