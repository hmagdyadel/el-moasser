import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/share_and_rate_bottom_sheet.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../../lesson_contents/logic/lesson_contents_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


class DictionaryAppBar extends StatefulWidget implements PreferredSizeWidget {
  const DictionaryAppBar({
    super.key,
    this.losModel,
  });

  final LearningObjectModel? losModel;

  @override
  State<DictionaryAppBar> createState() => _DictionaryAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
class _DictionaryAppBarState extends State<DictionaryAppBar> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.losModel?.isBookmarked ?? false;
  }

  Future<void> _toggleBookmark() async {
    final previous = _isBookmarked;

    setState(() => _isBookmarked = !_isBookmarked); // optimistic update

    final success = await context.read<LessonContentsCubit>().bookmarkItem(
      widget.losModel?.id ?? '',
    );

    if (!success && mounted) {
      setState(() => _isBookmarked = previous); // rollback
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 70,
      backgroundColor: whiteColor,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TitleText(text:"dictionary".tr(), color: mainBlueColor, fontSize: 20),
          SubTitleText(text: widget.losModel?.name??"", color: blue800, fontSize: 16),
        ],
      ),
      leadingWidth: width.w > 700 ? 150 : 70,
      leading: Row(
        children: [
          SizedBox(width: edge),
          PressScale(
            onTap: () => context.pop(true),
            child: Container(
              width: 40.w,
              height: 40.h,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: blue50,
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
      actions: [
        PressScale(
          onTap: _toggleBookmark,
          child: SvgPicture.asset(
            Assets.svgsBookmarkS,
            colorFilter: ColorFilter.mode(
              _isBookmarked ? mainOrangeColor : blue200,
              BlendMode.srcIn,
            ),
          ),
        ),
        SizedBox(width: edge / 2),
        PressScale(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => ShareAndRateBottomSheet(
                losModel: widget.losModel,
              ),
            );
          },
          child: Icon(Icons.more_vert_sharp, color: blue400),
        ),
        SizedBox(width: edge / 2),
      ],
    );
  }
}




// AppBar dictionaryAppBar(
//   BuildContext context,
//   String title,
//   String subTitle,
//   LearningObjectModel? losModel,
// ) {
//   return AppBar(
//     toolbarHeight: 70,
//     backgroundColor: whiteColor,
//     elevation: 0,
//     title: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         TitleText(text: title, color: mainBlueColor, fontSize: 20),
//         SubTitleText(text: subTitle, color: blue800, fontSize: 16),
//       ],
//     ),
//     leadingWidth: width.w > 700 ? 150 : 70,
//     leading: Row(
//       children: [
//         SizedBox(width: edge),
//         PressScale(
//           onTap: () => context.pop(),
//           child: Container(
//             width: 40.w,
//             height: 40.h,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
//             child: Icon(
//               Icons.arrow_back_ios_new_outlined,
//               color: mainBlueColor,
//               size: 20,
//             ),
//           ),
//         ),
//       ],
//     ),
//     actions: [
//       PressScale(
//         onTap: _toggleBookmark,
//         child: SvgPicture.asset(
//           Assets.svgsBookmarkS,
//           colorFilter: ColorFilter.mode(
//             _isBookmarked ? mainOrangeColor : blue200,
//             BlendMode.srcIn,
//           ),
//         ),
//       ),
//       SizedBox(width: edge / 2),
//       PressScale(
//         onTap: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             backgroundColor: Colors.transparent,
//             builder: (context) =>
//                 ShareAndRateBottomSheet(losModel: losModel),
//           );
//         },
//         child: Icon(Icons.more_vert_sharp, color: blue400),
//       ),
//       SizedBox(width: edge / 2),
//     ],
//   );
// }
