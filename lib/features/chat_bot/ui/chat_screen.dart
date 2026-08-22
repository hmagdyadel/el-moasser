import 'dart:async';
import 'dart:io';

import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/features/chat_bot/logic/chat_cubit.dart';
import 'package:el_moasser_app/features/chat_bot/logic/chat_states.dart';
import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'chat_container_widget.dart';
import 'guest_widget.dart';
import 'widgets/chat_appbar.dart';
import 'widgets/chat_feedback_sheet.dart';
import 'widgets/chat_image_picker_sheet.dart';
import 'widgets/chat_resume_sheet.dart';
import 'widgets/chat_voice_recorder_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({required this.subject, super.key});

  final SubjectModel subject;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  Timer? _recordHoldTimer;
  bool _showSubTitle = false;

  // ── Voice recorder state ─────────────────────────────────────────────────
  bool _voiceRecorderActive = false;
  bool _isRecording = false;

  // ── Pending scanned image, waiting for the user to add a caption & send ──
  File? _pendingImage;

  bool get _isAuthenticated => UserUtilities().isAuthenticated;

  // ─── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    // Ask the user whether to resume or start fresh, then init the session.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _startSession();
      }
    });
    _scrollController.addListener(() {
      const triggerOffset = 120;
      final shouldShow = _scrollController.offset > triggerOffset;
      if (shouldShow != _showSubTitle) {
        setState(() => _showSubTitle = shouldShow);
      }
    });
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _controller.dispose();
    _focusNode.dispose();
    _recordHoldTimer?.cancel();
    super.dispose();
  }

  // ─── Session start (resume vs new) ────────────────────────────────────────

  /// Asks the user whether to resume the last conversation or start a new one,
  /// then initializes the session accordingly. Guests have no server session,
  /// so the sheet is skipped for them.
  Future<void> _startSession() async {
    if (!_isAuthenticated) return;

    // Default to a new session if the sheet is somehow dismissed.
    final resume = await ChatResumeSheet.show(context) ?? false;
    if (!mounted) return;

    // resume == true  → continue last session (new: false, restores history)
    // resume == false → fresh session          (new: true)
    context.read<ChatCubit>().initSession(
          widget.subject.aiChatId!,
          isNew: !resume,
        );
  }

  // ─── Text send (UNCHANGED logic) ──────────────────────────────────────────

  void _send(BuildContext context) {
    final text = _controller.text.trim();
    final image = _pendingImage;
    // Nothing to send if there's neither text nor a pending image.
    if (text.isEmpty && image == null) return;
    context.read<ChatCubit>().sendMessage(
          query: text,
          image: image,
          lessonId: widget.subject.aiChatId!,
        );
    _controller.clear();
    setState(() => _pendingImage = null);
    _focusNode.unfocus();
  }

  // ─── Image picker ─────────────────────────────────────────────────────────

  void _openImagePicker(BuildContext context) async {
    _focusNode.unfocus();
    await ChatImagePickerSheet.show(
      context,
      onImageSelected: (File image) {
        // Hold the scanned image; the user adds a caption and presses send.
        setState(() => _pendingImage = image);
      },
    );
  }

  void _removePendingImage() {
    setState(() => _pendingImage = null);
  }

  // // ─── Voice recording ──────────────────────────────────────────────────────
  //
  // void _onMicLongPressStart(LongPressStartDetails _) {
  //   if (!_isAuthenticated) return;
  //
  //   _focusNode.unfocus();
  //
  //   setState(() {
  //     _isRecording = true;
  //   });
  // }
  //
  // void _onMicLongPressEnd(LongPressEndDetails _) {
  //   setState(() {
  //     _voiceRecorderActive = true;
  //     _isRecording = false;
  //   });
  // }

  void _onVoiceSend(File audioFile, int durationMs) {
    context.read<ChatCubit>().sendMessage(
          audio: audioFile,
          lessonId: widget.subject.aiChatId!,
      query: '',

        );
    setState(() {
      _voiceRecorderActive = false;
      _isRecording = false;
    });
  }

  void _onVoiceCancel() {
    setState(() {
      _voiceRecorderActive = false;
      _isRecording = false;
    });
  }

  // ─── Exit / feedback ──────────────────────────────────────────────────────

  /// Handles leaving the chat screen (back arrow or system back gesture).
  ///
  /// When there is an actual conversation, we invite the user to rate it via
  /// the feedback bottom sheet. Rating is optional: picking Good/Not-good fires
  /// the rating (fire-and-forget), and "Exit"/swipe/system back skips it — all
  /// of these leave the chat. The sheet's X button cancels the exit instead: it
  /// closes the sheet only and keeps the user in the conversation. With no
  /// conversation, we just leave immediately.
  Future<void> _handleExit() async {
    final cubit = context.read<ChatCubit>();

    // Nothing to rate — leave right away.
    if (!cubit.hasConversation) {
      if (mounted) context.pop();
      return;
    }

    final result = await ChatFeedbackSheet.show(context);

    // X button → dismiss the sheet only, stay in the chat.
    if (result == ChatFeedbackResult.cancel) return;

    // A rating is optional; only submit when the user actually picked one.
    if (result == ChatFeedbackResult.good || result == ChatFeedbackResult.notGood) {
      // Fire the rating without awaiting so closing stays instant.
      cubit.submitRating(result == ChatFeedbackResult.good);
    }

    if (mounted) context.pop();
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleExit();
      },
      child: Scaffold(
      extendBody: true,
      appBar: chatAppBarAppBar(
        context,
        widget.subject,
        _showSubTitle,
        onBack: _handleExit,
      ),
      resizeToAvoidBottomInset: false,
      body: _isAuthenticated
          ? ChatContainerWidget(
              subject: widget.subject,
              scrollController: _scrollController,
            )
          : GuestChatWidget(subject: widget.subject),
      // Switch bottomNav between normal input bar and voice recorder
      bottomNavigationBar: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          _buildInputBar(context),
          if (_voiceRecorderActive)
            ChatVoiceRecorderWidget(
              isRecording: _isRecording,
              onSend: _onVoiceSend,
              onCancel: _onVoiceCancel,
            ),
        ],
      ),
    ),
    );
  }

  // ─── Input bar ────────────────────────────────────────────────────────────

  Widget _buildInputBar(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocBuilder<ChatCubit, ChatStates>(
      builder: (context, state) {
        final isStreaming = state is ChatStreaming;
        final canInteract = _isAuthenticated && !isStreaming;
        final hasText = _controller.text.isNotEmpty;
        // Show the send (not mic) button when there's text or a pending image.
        final hasContent = hasText || _pendingImage != null;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(
              bottom: (edge * 2) + keyboardInset, top: edge / 2),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_pendingImage != null) _buildPendingImagePreview(),
              Container(
            width: double.infinity,
            //constraints: const BoxConstraints(minHeight: 200, maxHeight: 200),
            padding: EdgeInsets.only(
              left: edge,
              right: edge,
              top: edge * 0.5,
              bottom: edge * 0.5,

            ),
            decoration: const BoxDecoration(color: whiteColor),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Text input with tappable attachment icon ──
                  Expanded(
                    child: InputText(
                      hint: 'ask_al_moasser'.tr(),
                      disableColor: whiteColor,
                      controller: _controller,
                      focusNode: _focusNode,
                      textInputAction: TextInputAction.send,
                      maxLine: 1,
                      enable: canInteract,
                      onSubmit: (_) {
                        if (canInteract) _send(context);
                      },
                      onChanged: (_) => setState(() {}),
                      // Attachment icon: tapping opens the camera / gallery sheet
                      suffixIcon: PressScale(
                        behavior: HitTestBehavior.opaque,
                        onTap: canInteract
                            ? () => _openImagePicker(context)
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: SvgPicture.asset(
                            Assets.svgsAddImage,
                            colorFilter: canInteract
                                ? null
                                : const ColorFilter.mode(
                                    Colors.grey, BlendMode.srcIn),
                          ),
                        ),
                      ),
                    ),
                  ),
              
                  SizedBox(width: edge / 2),
              
                  // ── Send / Mic button ──
                  GestureDetector(
                    onTap: canInteract && hasContent
                        ? () => _send(context)
                        : null,
              
                    onLongPressStart: canInteract && !hasContent
                        ? (_) {
                      if (!_isAuthenticated) return;
              
                      _focusNode.unfocus();
              
                      setState(() {
                        _voiceRecorderActive = true;
                        _isRecording = true;
                      });
                    }
                        : null,
                    onLongPressEnd: canInteract && !hasContent
                        ? (_) {
                      if (!_voiceRecorderActive) return;
                      setState(() {
                        _isRecording = false;
                      });
                    }
                        : null,
                    onLongPressCancel: canInteract && !hasContent
                        ? () {
                      if (!_voiceRecorderActive) return;
                      setState(() {
                        _isRecording = false;
                      });
                    }
                        : null,
              
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 70,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radiusInput),
                        color: canInteract ? aiColor : aiSecColor,
                      ),
                      child: Center(
                        child: Opacity(
                          opacity: isStreaming ? 0.4 : 1.0,
                          child: SvgPicture.asset(
                            hasContent
                                ? Assets.svgsSendMessage
                                : Assets.svgsMic,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
            ],
          ),
        );
      },
    );
  }

  // ─── Pending scanned-image preview (above the input bar) ──────────────────

  Widget _buildPendingImagePreview() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.5),
      color: whiteColor,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(radiusInput),
              child: Image.file(
                _pendingImage!,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            PositionedDirectional(
              top: -6,
              end: -6,
              child: PressScale(
                onTap: _removePendingImage,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(2),
                  child: const Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
