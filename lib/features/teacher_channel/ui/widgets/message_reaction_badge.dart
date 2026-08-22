import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/audio_service.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../data/model/channel_response.dart';
import '../../logic/channel_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Reusable 👍 reaction badge shown on every channel message type (text, LO,
/// PDF, image) so reactions are consistent across all messages.
///
/// It keeps its own optimistic like state so a tap updates instantly. Wrap it
/// with a `ValueKey(message.id)` inside the message list so the state stays
/// bound to the correct message across rebuilds (pagination / silent refresh),
/// instead of jumping to whatever message lands at the same list position.
class MessageReactionBadge extends StatefulWidget {
  final MessageModel message;

  /// Only students can react. For teachers the badge is display-only (shows the
  /// count so they can see engagement) and tapping does nothing.
  final bool isStudent;

  const MessageReactionBadge({super.key, required this.message, this.isStudent = false});

  @override
  State<MessageReactionBadge> createState() => _MessageReactionBadgeState();
}

class _MessageReactionBadgeState extends State<MessageReactionBadge> {
  late int localLikes;
  late bool isLiked;

  @override
  void initState() {
    super.initState();
    localLikes = widget.message.totalReactionsCount ?? 0;
    isLiked = (widget.message.myReaction ?? 0) > 0;

    // Workaround for backend issue: if I have liked it, the total count should
    // be at least 1.
    if (isLiked && localLikes == 0) {
      localLikes = 1;
    }
  }

  void _onLike() {
    // Update UI immediately — no awaits, no delays.
    setState(() {
      if (isLiked) {
        localLikes = (localLikes > 0) ? localLikes - 1 : 0;
        isLiked = false;
      } else {
        localLikes++;
        isLiked = true;
      }
    });

    // Fire-and-forget: play sound only when liking (not un-liking).
    if (isLiked) {
      AudioService().playAudio(src: 'assets/sounds/like_test.wav', isAsset: true);
    }

    // Fire-and-forget: send API call in background.
    if (widget.message.channelId != null && widget.message.id != null) {
      context.read<ChannelCubit>().addMessageReaction(
            widget.message.channelId!,
            widget.message.id!,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PressScale(
      // Teachers can't react — the badge stays visible but non-interactive.
      onTap: widget.isStudent ? _onLike : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isLiked ? blue100 : whiteColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text("👍 $localLikes"),
      ),
    );
  }
}
