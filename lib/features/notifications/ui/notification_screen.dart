import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/public_tab_bar.dart';
import '../data/models/notification_response.dart';
import '../logic/notification_cubit.dart';
import '../logic/notification_state.dart';
import 'widgets/empty_notifications.dart';
import 'widgets/notification_card_widget.dart';
import 'widgets/notification_shimmer_loading.dart';

class NotificationScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;
  final bool isCourse;
  final String? courseId;
  const NotificationScreen({super.key, this.onBackToHome, this.isCourse = false, this.courseId});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<NotificationModel> _allNotifications = [];
  List<NotificationModel> _newNotifications = [];
  List<NotificationModel> _readNotifications = [];

  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<NotificationCubit>().getNotifications(isCourse: widget.isCourse, courseId: widget.courseId);
  }

  void _filterNotifications(List<NotificationModel> notifications) {
    _allNotifications = notifications;
    _newNotifications = notifications.where((n) => !n.isViewed).toList();
    _readNotifications = notifications.where((n) => n.isViewed).toList();
  }

  Future<void> _onRefresh() async {
    await context.read<NotificationCubit>().getNotifications(isCourse: widget.isCourse, courseId: widget.courseId);
  }

  Widget _buildNotificationsList(List<NotificationModel> notifications) {
    if (notifications.isEmpty) {
      return  Center(child: EmptyNotifications(onBackToHome: widget.onBackToHome));
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: mainBlueColor,
      child: ListView.separated(
        itemCount: notifications.length,
        shrinkWrap: true,
        padding: EdgeInsets.only(left: edge, right: edge, bottom: edge * 2),
        physics: const AlwaysScrollableScrollPhysics(),
        itemBuilder: (context, index) =>
            NotificationCardWidget(notification: notifications[index]),
        separatorBuilder: (context, index) => SizedBox(height: edge * 0.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(
        title: "notifications".tr(),
        backGroundColor: whiteColor,
        backBt:UserUtilities().userDataForActiveAccount?.userType!=UserTypeEnum.parent.name ,
      ),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, state) {
          return state.whenOrNull(
            initial: () => const NotificationShimmerLoading(),
            loading: () => const NotificationShimmerLoading(),
            notificationsSuccess: (notifications) {
              _filterNotifications(notifications);

              return PublicTabBar(
                tabs: ["all".tr(), "the_new".tr(), "read".tr()],
                widgets: [
                  _buildNotificationsList(_allNotifications),
                  _buildNotificationsList(_newNotifications),
                  _buildNotificationsList(_readNotifications),
                ],
                initialIndex: _selectedTabIndex,
                onTabChanged: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              );
            },
            error: (message) =>  Center(child: EmptyNotifications(onBackToHome: widget.onBackToHome)),
          )?? Center(child: EmptyNotifications(onBackToHome: widget.onBackToHome));
        },
      ),
    );
  }
}
