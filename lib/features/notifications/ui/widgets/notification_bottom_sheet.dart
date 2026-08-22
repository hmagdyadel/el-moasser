import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/widgets/profile_image_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/time_helper.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/safe_image_widget.dart';
import '../../../../generated/assets.dart';
import '../../data/models/notification_response.dart';
import '../../logic/notification_cubit.dart';
import '../../logic/notification_state.dart';

class NotificationBottomSheet extends StatelessWidget {
  final NotificationModel notification;

  const NotificationBottomSheet({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(right: edge, left: edge, bottom: edge),
      child: DraggableScrollableSheet(
        initialChildSize: 0.3,
        minChildSize: 0.3,
        maxChildSize: 0.7,
        expand: false,
        builder: (context, scrollController) {
          // ✅ Listen to state changes to update bottom sheet when notification is marked as viewed
          return BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              // ✅ Get the updated notification from cubit's cached list
              final cubit = context.read<NotificationCubit>();

              NotificationModel currentNotification = cubit.notifications.firstWhere(
                    (n) => n.id == notification.id,
                orElse: () => notification, // Fallback to original if not found
              );

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: edge * 0.2),
                          const DragHandle(),
                          SizedBox(height: edge * 0.6),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  //padding: EdgeInsets.all(edge * 0.2),
                                  decoration: BoxDecoration(
                                    // ✅ Updates based on current viewed status
                                    color: currentNotification.isViewed
                                        ? blue100
                                        : notificationsNew,
                                  ),
                                  width: 70,
                                  height: 70,
                                  // Same rule as the list card: the sender's
                                  // own picture, else the default avatar for
                                  // their gender, and the app icon only for
                                  // notifications with no sender.
                                  child: currentNotification.hasSender
                                      ? ClipOval(
                                          child: SizedBox(
                                            width: 50,
                                            height: 50,
                                            child: profileImageWidget(
                                              currentNotification.senderImage,
                                              isMale: currentNotification.isSenderMale,
                                            ),
                                          ),
                                        )
                                      : (currentNotification.iconPath != null
                                          ? SafeImageWidget(
                                              imageUrl: currentNotification.iconPath!,
                                              width: 24,
                                              height: 24,
                                              fit: BoxFit.fill,
                                              fallbackWidget: SvgPicture.asset(
                                                Assets.svgsNotificationLogo,
                                                width: 24,
                                                height: 24,
                                              ),
                                            )
                                          : SvgPicture.asset(
                                              Assets.svgsNotificationLogo,
                                              width: 24,
                                              height: 24,
                                            )),
                                ),
                              ),
                              SizedBox(width: edge * 0.6),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TitleText(
                                    text: currentNotification.getNotificationTitle(context),
                                    fontSize: 18,
                                    color: mainBlueColor,
                                    align: TextAlign.start,
                                  ),
                                  SubTitleText(
                                    text: TimeHelper.getTimeAgo(
                                      currentNotification.createdAt,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: edge * 0.6),
                          SubTitleText(
                            text: currentNotification.getNotificationBody(context),
                            align: TextAlign.start,
                            fontSize: 16,
                            color: blue800,
                          ),
                          // The server's sentence names neither the course nor
                          // the person it came from ("a student accepted your
                          // invitation"), so both are listed underneath it
                          // whenever the payload carries them.
                          ..._buildDetails(currentNotification),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  /// The course name and the person the notification is about, each shown only
  /// when the payload actually carries it.
  List<Widget> _buildDetails(NotificationModel notification) {
    final rows = <Widget>[];
    final courseName = notification.courseName;
    final senderName = notification.senderName;

    if (courseName != null) {
      rows.add(_detailRow("course_name".tr(), courseName));
    }
    if (senderName != null) {
      rows.add(_detailRow(notification.senderLabelKey.tr(), senderName));
    }
    if (rows.isEmpty) return const [];

    return [
      SizedBox(height: edge * 0.8),
      ...rows,
    ];
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: edge * 0.4),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: edge * 0.6,
          vertical: edge * 0.5,
        ),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SubTitleText(text: "$label: ", fontSize: 14, color: blue400),
            Expanded(
              child: SubTitleText(
                text: value,
                fontSize: 14,
                color: blue800,
                align: TextAlign.start,
              ),
            ),
          ],
        ),
      ),
    );
  }
}