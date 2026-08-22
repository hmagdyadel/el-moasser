import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:el_moasser_app/features/teacher_channel/data/model/channel_response.dart';
import 'package:el_moasser_app/features/teacher_channel/ui/widgets/shared_lo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../core/helpers/extensions.dart';

import '../logic/channel_cubit.dart';
import '../logic/channel_state.dart';
import 'widgets/channel_shimmer_loading.dart';
import 'widgets/input_controller.dart';
import 'widgets/message_reaction_badge.dart';
import 'widgets/shared_image.dart';
import 'widgets/shared_pdf.dart';
import 'widgets/teacher_message.dart';

class ChannelTab extends StatefulWidget {
  const ChannelTab({super.key, required this.totalCourseCount, required this.channel, this.isStudent = false});
  final int totalCourseCount;
  final ChannelModel channel;
  final bool isStudent;
  @override
  State<ChannelTab> createState() => _ChannelTabState();
}

class _ChannelTabState extends State<ChannelTab> {
  late final ChannelCubit cubit = context.read<ChannelCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getChannelMessages(channelId: widget.channel.id!);
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.metrics.pixels >= notification.metrics.maxScrollExtent * 0.9) {
      cubit.getChannelMessages(isLoadMore: true, channelId: widget.channel.id!);
    }
    return false; // allow the notification to continue bubbling
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocConsumer<ChannelCubit, ChannelStates>(
            listener: (context, state) {
              if (state is ErrorChannel && cubit.messages != null && cubit.messages!.isNotEmpty) {
                context.showErrorToast(state.message);
              }
            },
            buildWhen: (previous, current) {
              if (current is ErrorChannel && cubit.messages != null && cubit.messages!.isNotEmpty) {
                return false;
              }
              // Only rebuild when state type actually changes
              return previous.runtimeType != current.runtimeType ||
                  current is SuccessChannel;
            },
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const ChannelShimmerLoading(),
                error: (message) => Center(child: TitleText(text: message)),
                success: (data) => _buildMessageList(),
                loadingSendingMessage: () => _buildMessageList(),
                loaded: () => _buildMessageList(),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ),
        if (!widget.isStudent) InputController(channelId: widget.channel.id!),
      ],
    );
  }

  Widget _buildMessageList() {
    final messages = cubit.messages;
    if (messages?.isEmpty ?? true) {
      // Scrollable so the course screen's pull-to-refresh still works with no
      // posts — a bare EmptyWidget swallows the gesture.
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: EmptyWidget(
              iconUrl: Assets.svgsEmptySubjects,
              title: "no_posts_yet".tr(),
              subtitle: widget.isStudent ? "no_posts_yet_hint".tr() : "no_posts_yet_hint_teacher".tr(),
            ),
          ),
        ),
      );
    }
    return NotificationListener<ScrollNotification>(
      onNotification: _onScrollNotification,
      child: ListView.separated(
        primary: true,
        // Keeps the list pullable even when the posts don't fill the tab.
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(edge, edge * 0.8, edge, edge),
        itemCount: (messages?.length ?? 0) + (cubit.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, index) => SizedBox(height: edge * 1.2),
        itemBuilder: (_, index) {
          if (index == messages!.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Loader(color: aiColor),
              ),
            );
          }
          final message = messages[index];

          final Widget content = switch ((message.learningObject, message.attachmentUrl)) {
            (final _?, _) => SharedLo(message: message, totalCourseCount: widget.totalCourseCount, isStudent: widget.isStudent),

            (_, final url?) when url.toLowerCase().endsWith('.pdf') => SharedPDF(message: message, totalCourseCount: widget.totalCourseCount, isStudent: widget.isStudent),

            (_, final url?) when url.toLowerCase().endsWith('.webp') || url.toLowerCase().endsWith('.png') || url.toLowerCase().endsWith('.jpg') || url.toLowerCase().endsWith('.jpeg') => SharedLImage(message: message, totalCourseCount: widget.totalCourseCount, isStudent: widget.isStudent),

            _ => TeacherMessage(message: message, totalCourseCount: widget.totalCourseCount, isStudent: widget.isStudent),
          };

          // Attach the reaction badge to every message type in one place so it
          // shows consistently. Keying by message id keeps each badge's state
          // bound to its own message across list rebuilds (pagination / silent
          // refresh) instead of jumping between messages.
          return Stack(
            clipBehavior: Clip.none,
            children: [
              content,
              Positioned(
                bottom: -15,
                left: 20,
                child: MessageReactionBadge(
                  key: ValueKey('reaction_${message.id}'),
                  message: message,
                  isStudent: widget.isStudent,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
