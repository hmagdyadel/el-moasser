import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_enums.dart';
import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/index_nested_widget.dart';
import '../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../home/ui/student_home/widgets/shimmer_placeholder.dart';
import '../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../data/models/subject_tree_response.dart';
import '../logic/subject_tree_cubit.dart';
import '../logic/subject_tree_states.dart';

class IndexListWidget extends StatelessWidget {
  final bool isRTL;
  final bool showProgress;
  final bool showHead;

  const IndexListWidget({super.key, required this.isRTL, this.showProgress = false, this.showHead = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .only(left: edge, right: edge, top: edge, bottom: edge * 0.5),
      child: BlocBuilder<SubjectTreeCubit, SubjectTreeStates>(
        builder: (context, state) {
          return state.whenOrNull(
                loading: () {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: edge * 0.5),
                            child: ShimmerPlaceholder(height: 30.h, width: 130.w, borderRadius: BorderRadius.circular(8)),
                          ),
                        ],
                      ),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 5,
                        // number of shimmer items
                        itemBuilder: (context, index) {
                          return ShimmerPlaceholder(height: 70.h, width: double.infinity, borderRadius: BorderRadius.circular(12));
                        },
                        separatorBuilder: (context, index) => SizedBox(height: 0.5 * edge),
                      ),
                    ],
                  );
                },
                success: (response) {
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if ((response.isNotEmpty ?? false) && showHead)
                          ...[TitleText(text: "subject_index".tr(), fontSize: 20, color: blue800), SizedBox(height: 0.5 * edge, width: width.w)],
                        Directionality(
                          textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
                          child: ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: response?.length ?? 0,
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              var item = response![index] as SubjectsTreeData;
                              final parts = item.name?.split('__*__') ?? [];
                               String title;
                               String subtitle;

                              if (parts.length <= 1) {
                                title = parts.isNotEmpty ? parts.first : '';
                              } else {
                                title = parts.sublist(0, parts.length - 1).join(' - ');
                              }
                              subtitle = parts.last;
                              if(title==subtitle)
                                {
                                  subtitle=title.split(":").last;
                                  title=title.split(":").first;

                                }
                              return (item.hasLearningObjects??false)?
                                  GestureDetector(
                                    onTap: (){
                                      if (item.accessLevel != AccessLevelEnum.paid.value) {
                                        context.pushNamed(
                                          Routes.lessonContentScreen,
                                          arguments: {
                                            'lesson': item,
                                            'isFromProgress': showProgress,
                                            'isRTL': isRTL
                                          },
                                        );
                                      } else {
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
                                      }
                                     // openLearningObject(context: context, learningObject: item.learningObjects!.first);
                                    },
                                    child: Container(
                                      width: width.w,
                                      padding: .all(edge),
                                      decoration: BoxDecoration(
                                          color: mainBlueColor,
                                          borderRadius: .circular(radiusInput)
                                      ),
                                      child: Row(
                                        children: [
                                          SvgPicture.network(item.learningObjects?.first.type?.icon??'',width: 50,height: 50,),
                                          SizedBox(width: 8,),
                                          Expanded(child: SubTitleText(text: item.name??"",color: whiteColor,align: .start,)),
                                          Transform.rotate(
                                            angle: isRTL ? 0:3.14 ,
                                            child: SvgPicture.asset(
                                              Assets.svgsGoArrow,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ):
                                IndexNestedWidget(
                                  title: title,
                                  subtitle: subtitle,
                                  showProgress: showProgress,
                                  maxDegree: item.totalMaxDegree ?? 0,
                                  studentDegree: item.totalUserDegree ?? 0,
                                  lessons: item.children?.toList() ?? [],
                                  isFree: item.accessLevel != AccessLevelEnum.paid.value,
                                  isRTL: isRTL,
                                  isCompleted: item.isCompleted ?? false);
                            },
                            separatorBuilder: (context, index) {
                              return SizedBox(height: 0.1 * edge);
                            },
                          ),
                        ),
                        SizedBox(height: edge*4,)
                      ],
                    ),
                  );
                },
              ) ??
              SizedBox.shrink();
        },
      ),
    );
  }
}
