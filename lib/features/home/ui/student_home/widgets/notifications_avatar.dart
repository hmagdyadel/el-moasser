import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import '../../../../../core/constants/app_enums.dart';
import '../../../../notifications/logic/notification_cubit.dart';
import '../../../../notifications/logic/notification_state.dart';

class NotificationsAvatar extends StatelessWidget {
  const NotificationsAvatar({super.key});

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () async {
        if (UserUtilities().isAuthenticated) {
          await context.pushNamed(Routes.notificationScreen);

          if (context.mounted) {
            context.read<NotificationCubit>().getGeneralInformation();
          }
        }
        else {
          loginBottomSheet(context);
        }
      },
      child: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          final int unreadCount = context.read<NotificationCubit>().notificationCount;

          return Container(
            margin: EdgeInsets.symmetric(horizontal: edge * 0.25),
            padding: EdgeInsets.all(10),
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: blue900.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(radius * 2),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Notification icon
                Center(
                  child: SvgPicture.asset(
                    Assets.svgsNotificationIcon,
                    height: 30,
                    width: 30,
                    colorFilter:  UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name
                        ?  ColorFilter.mode(mainBlueColor, BlendMode.srcIn)
                        : null,
                  ),
                ),

                // Badge - only show if count > 0
                if (unreadCount > 0)
                  PositionedDirectional(
                    top: -9,
                    start: -9,
                    child: Container(
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 22,
                        minHeight: 22,
                      ),
                      child: TitleText(
                        text: unreadCount > 99 ? '99+' : unreadCount.toString(),
                        align: TextAlign.center,
                        fontSize: unreadCount < 10 ? 15 : 11,
                        color: whiteColor,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}