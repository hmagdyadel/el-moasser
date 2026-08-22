import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/time_helper.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/notification_response.dart';
import '../../logic/notification_cubit.dart';
import '../../logic/notification_state.dart';

class FriendRequestCardWidget extends StatefulWidget {
  final NotificationModel notification;

  const FriendRequestCardWidget({required this.notification, super.key});

  @override
  State<FriendRequestCardWidget> createState() => _FriendRequestCardWidgetState();
}

class _FriendRequestCardWidgetState extends State<FriendRequestCardWidget>
    with SingleTickerProviderStateMixin {
  Timer? _dismissTimer;
  bool _isRemoving = false;
  bool _timerStarted = false; // ✅ Track if timer has been started
  bool _isAcceptLoading = false; // ✅ Track accept loading state locally
  bool _isRejectLoading = false; // ✅ Track reject loading state locally
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _sizeAnimation;

  @override
  void initState() {
    super.initState();

    // ✅ Initialize animations
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _sizeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  void _startDismissTimer(String notificationId) {
    // ✅ Only start timer once
    if (_timerStarted) return;
    _timerStarted = true;

    // Cancel any existing timer
    _dismissTimer?.cancel();

    // Start 3-second countdown
    _dismissTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && !_isRemoving) {
        setState(() {
          _isRemoving = true;
        });

        // Start fade-out animation
        _animationController.forward().then((_) {
          // After animation completes, remove from cubit
          if (mounted) {
            context.read<NotificationCubit>().removeNotification(notificationId);
          }
        });
      }
    });
  }

  /// ✅ Handle accept button press — await backend, show error or success
  Future<void> _handleAccept(String notificationId) async {
    if (_isAcceptLoading || _isRejectLoading) return;

    setState(() => _isAcceptLoading = true);

    final cubit = context.read<NotificationCubit>();
    final isCourseInvite = widget.notification.isCourseInviteRequest || widget.notification.isCourseJoinRequest || widget.notification.isModeratorRequest;

    final errorMessage = isCourseInvite
        ? await cubit.acceptCourseInvite(notificationId)
        : await cubit.acceptFriendRequest(notificationId);

    if (!mounted) return;

    if (errorMessage != null) {
      // ✅ Show error to user
      context.showErrorToast(errorMessage);
      setState(() => _isAcceptLoading = false);
    }
    // On success, _isAcceptLoading stays true but doesn't matter
    // because the notification status changes to 'accepted'
    // and the BlocSelector rebuilds to show the success message
  }

  /// ✅ Handle reject button press — await backend, show error or success
  Future<void> _handleReject(String notificationId) async {
    if (_isAcceptLoading || _isRejectLoading) return;

    setState(() => _isRejectLoading = true);

    final cubit = context.read<NotificationCubit>();
    final isCourseInvite = widget.notification.isCourseInviteRequest || widget.notification.isCourseJoinRequest || widget.notification.isModeratorRequest;

    final errorMessage = isCourseInvite
        ? await cubit.rejectCourseInvite(notificationId)
        : await cubit.rejectFriendRequest(notificationId);

    if (!mounted) return;

    if (errorMessage != null) {
      // ✅ Show error to user
      context.showErrorToast(errorMessage);
      setState(() => _isRejectLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
        NotificationCubit,
        NotificationState,
        NotificationModel?
    >(
      selector: (state) {
        final cubit = context.read<NotificationCubit>();
        // ✅ Try to find the notification, return null if not found
        try {
          return cubit.notifications.firstWhere(
                (n) => n.id == widget.notification.id,
            orElse: () => widget.notification,
          );
        } catch (e) {
          return widget.notification;
        }
      },
      builder: (context, currentNotification) {
        // ✅ If notification was removed from cubit, return empty container
        if (currentNotification == null) {
          return const SizedBox.shrink();
        }

        final notif = currentNotification;

        final bool isPending = notif.isPending;
        final bool isAccepted = notif.isAccepted;
        final bool isRejected = notif.isRejected;

        // ✅ Start dismiss timer when state changes to accepted/rejected
        if ((isAccepted || isRejected) && !_isRemoving && !_timerStarted) {
          // Use addPostFrameCallback to avoid calling setState during build
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _startDismissTimer(notif.id);
            }
          });
        }

        Color backgroundColor;
        Color textColor;

        if (isAccepted) {
          backgroundColor = blue50;
          textColor = mainGreenColor;
        } else if (isRejected) {
          backgroundColor = blue50;
          textColor = mainRedColor;
        } else {
          backgroundColor = blue50;
          textColor = blue800;
        }

        // ✅ Wrap with animated widgets for smooth removal
        return SizeTransition(
          sizeFactor: _sizeAnimation,
         //todo: need to be handled
          //alignment: Alignment.topCenter,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              padding: EdgeInsets.all(edge * 0.6),
              margin: EdgeInsets.only(bottom: _isRemoving ? 0 : edge * 0.4),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(radiusInput),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          padding: EdgeInsets.all(edge * 0.45),
                          decoration: BoxDecoration(color: blue100),
                          width: 70,
                          height: 70,
                          child: Material(
                            shape: const CircleBorder(),
                            color: mainBlueColor,
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: ClipOval(
                                child: SizedBox(
                                  width: 40.w,
                                  height: 40.h,
                                  // The requester's own picture, falling back
                                  // to the gendered default — iconPath is the
                                  // notification type's image, not theirs.
                                  child: profileImageWidget(
                                    notif.senderImage,
                                    isMale: notif.isSenderMale,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: edge * 0.6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TitleText(
                                  text: notif.getNotificationTitle(context),
                                  fontSize: 16,
                                  color: blue800,
                                  align: TextAlign.start,
                                ),
                                SubTitleText(
                                  text: TimeHelper.getTimeAgo(notif.createdAt),
                                  fontSize: 12,
                                  color: blue800,
                                ),
                              ],
                            ),
                            SizedBox(height: edge * 0.3),
                            SubTitleText(
                              text: notif.getNotificationBody(context),
                              align: TextAlign.start,
                              fontSize: 14,
                              color: blue800,
                            ),
                            SizedBox(height: edge * 0.3),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // ✅ Bottom row: Action buttons (only show if pending)
                  if (isPending) ...[
                    SizedBox(height: edge * 0.4),
                    _buildActionButtons(context, notif),
                  ],

                  // ✅ Success message (show if accepted/rejected)
                  if (isAccepted) ...[
                    SizedBox(height: edge * 0.5),
                    _buildSuccessMessage(
                      context,
                      ((notif.isCourseInviteRequest || notif.isCourseJoinRequest || notif.isModeratorRequest)
                              ? "course_invite_accepted"
                              : "friend_request_accepted")
                          .tr(),
                      textColor,
                    ),
                  ],
                  if (isRejected) ...[
                    SizedBox(height: edge * 0.5),
                    _buildSuccessMessage(
                      context,
                      ((notif.isCourseInviteRequest || notif.isCourseJoinRequest || notif.isModeratorRequest)
                              ? "course_invite_rejected"
                              : "friend_request_rejected")
                          .tr(),
                      textColor,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButtons(BuildContext context, NotificationModel notif) {
    final bool isAnyLoading = _isAcceptLoading || _isRejectLoading;
    return Row(
      children: [
        // Accept button
        Expanded(
          child: GoButton(
            fun: isAnyLoading
                ? null
                : () => _handleAccept(notif.id),
            hi: 45,
            loading: _isAcceptLoading,

            titleKey: "accept".tr(),
          ),
        ),
        SizedBox(width: edge * 0.5),
        // Reject button
        Expanded(
          child: GoButton(
            fun: isAnyLoading
                ? null
                : () => _handleReject(notif.id),
            hi: 45,
            btColor: secondRedColor,
            textColor: mainRedColor,
            loading: _isRejectLoading,
            titleKey: "reject".tr(),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessMessage(
      BuildContext context,
      String message,
      Color color,
      ) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: edge * 0.4,
        horizontal: edge * 0.6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 16.sp, color: color),
          SizedBox(width: edge * 0.3),
          Expanded(
            child: SubTitleText(
              text: message,
              fontSize: 13,
              color: color,
              align: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}