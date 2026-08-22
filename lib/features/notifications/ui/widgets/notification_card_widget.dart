// CORRECTED notification_card_widget.dart
// Fix: Use consistent variable name throughout

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/widgets/profile_image_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
import 'friend_request_card_widget.dart';
import 'notification_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class NotificationCardWidget extends StatelessWidget {
  final NotificationModel notification;

  const NotificationCardWidget({required this.notification, super.key});

  @override
  Widget build(BuildContext context) {
    if (notification.isFriendRequest || notification.isCourseInviteRequest || notification.isCourseJoinRequest || notification.isModeratorRequest) {
      return FriendRequestCardWidget(notification: notification);
    }
    return BlocSelector<NotificationCubit, NotificationState, NotificationModel?>(
      selector: (state) {
        final cubit = context.read<NotificationCubit>();
        return cubit.notifications.firstWhere(
              (n) => n.id == notification.id,
          orElse: () => notification,
        );
      },
      builder: (context, currentNotification) {
        // ✅ Use single variable consistently
        final notif = currentNotification ?? notification;

        return PressScale(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (context) => NotificationBottomSheet(notification: notif),
            );

            if (!notif.isViewed) {
              context.read<NotificationCubit>().markAsViewed(notif.id);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            padding: EdgeInsets.all(edge * 0.6),
            decoration: BoxDecoration(
              color: notif.isViewed ? blue50 : secBlueColor,
              borderRadius: BorderRadius.circular(radiusInput),
              border: Border.all(
                color: notif.isViewed ? Colors.transparent : mainBlueColor,
                width: notif.isViewed ? 0 : 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Notification Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    padding: EdgeInsets.all(edge * 0.2),
                    decoration: BoxDecoration(
                      // ✅ Fixed: use notif instead of currentNotification
                      color: notif.isViewed ? blue100 : notificationsNew,
                    ),
                    width: 70,
                    height: 70,
                    // A notification from a person shows that person: their own
                    // picture, or the default avatar for their gender. iconPath
                    // is the type's image, not the sender's, so using it left
                    // the avatar missing whenever the sender had no picture.
                    // System notifications keep the app icon.
                    child: notif.hasSender
                        ? ClipOval(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: profileImageWidget(
                                notif.senderImage,
                                isMale: notif.isSenderMale,
                              ),
                            ),
                          )
                        : (notif.iconPath != null && notif.iconPath!.isNotEmpty
                            ? SafeImageWidget(
                                imageUrl: notif.iconPath!,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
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
                SizedBox(width: edge * 0.5),
                // Notification Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TitleText(
                              // ✅ Fixed: use notif instead of currentNotification
                              text: notif.getNotificationTitle(context),
                              fontSize: 16,
                              color: blue800,
                              align: TextAlign.start,
                            ),
                          ),
                          SubTitleText(
                            // ✅ Fixed: use notif instead of currentNotification
                            text: TimeHelper.getTimeAgo(notif.createdAt),
                          ),
                        ],
                      ),
                      SizedBox(height: edge * 0.4),
                      SubTitleText(
                        // ✅ Fixed: use notif instead of currentNotification
                        text: notif.getNotificationBody(context),
                        align: TextAlign.start,
                      ),
                      // The backend's own sentences name neither the course nor
                      // the person, so whatever the metadata carries is listed
                      // underneath. Bodies rendered from one of the app's
                      // templates already say both.
                      if (!notif.bodyNamesCourseAndSender) ..._buildMetaLine(notif),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// The course and the person a notification is about, as one muted line under
  /// the body. Each half is dropped when the payload doesn't carry it, and the
  /// whole line disappears when neither is known.
  List<Widget> _buildMetaLine(NotificationModel notif) {
    final parts = <String>[
      if (notif.courseName != null) '${"course_name".tr()}: ${notif.courseName}',
      if (notif.senderName != null) '${notif.senderLabelKey.tr()}: ${notif.senderName}',
    ];
    if (parts.isEmpty) return const [];

    return [
      SizedBox(height: edge * 0.3),
      SubTitleText(
        text: parts.join('  •  '),
        fontSize: 13,
        color: blue400,
        align: TextAlign.start,
      ),
    ];
  }
}

// ─── Replaced _NotifIcon with SafeImageWidget ───────────────────