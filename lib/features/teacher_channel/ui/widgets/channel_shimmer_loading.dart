import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../data/model/channel_response.dart';
import 'shared_lo.dart';
import 'teacher_message.dart';

class ChannelShimmerLoading extends StatelessWidget {
  const ChannelShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(edge, edge * 0.8, edge, edge),
        itemCount: 5,
        separatorBuilder: (_, index) => SizedBox(height: edge * 1.2),
        itemBuilder: (_, index) {
          final dummyPost = MessageModel(
            id: 'dummy',
            channelId: 'channelIdDummy',
            text: 'هذا نص تجريبي لعرض شكل التحميل في تطبيق المعاصر لمادة الرياضيات',
            createdAt: '2024-03-20T10:00:00',
            totalReactionsCount: 10,
            totalSeenCount: 20,

            myReaction: 1,
          attachmentUrl: index % 2 == 0 ? 'link' : null,
          );

          if (index % 2 == 0) {
            return SharedLo(message: dummyPost,totalCourseCount: 100,);
          } else {
            return TeacherMessage(message: dummyPost,totalCourseCount: 100,);
          }
        },
      ),
    );
  }
}
