import 'package:el_moasser_app/features/chat_bot/ui/widgets/chat_message_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';

import '../../../generated/assets.dart';
import '../../subjects/data/model/subject_list_response.dart';

class ChatContainerWidget extends StatelessWidget {
  const ChatContainerWidget({
    required this.subject,
    required this.scrollController,
    super.key,
  });
  final SubjectModel subject;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Container(

      width: width.w,
      height: height.h,
     //  padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(Assets.imagesChatBackground), fit: .cover),
      ),
      child: ChatMessageWidget(subject: subject,scrollController: scrollController,),
    );
  }
}
