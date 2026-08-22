import 'dart:async';
import 'package:el_moasser_app/core/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as tr;

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/html_latex_view.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import '../../data/models/chat_message.dart';
import '../../logic/chat_cubit.dart';
import '../../logic/chat_states.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../generated/assets.dart';
import 'chat_head_widget.dart';
import 'chat_history_shimmer.dart';
import 'chat_message_feedback_bar.dart';
import 'chat_fullscreen_image.dart';
import 'chat_image_bubble.dart';
import 'chat_sources_widget.dart';
import 'chat_suggestions_widget.dart';
import 'chat_quiz_widget.dart';
import 'chat_voice_bubble.dart';

bool _isArabicText(String text) {
  final match = RegExp(r'[\u0600-\u06FFa-zA-Z]+').firstMatch(text);
  final firstWord = match?.group(0) ?? '';
  if (firstWord.isEmpty) return false;
  return RegExp(r'^[\u0600-\u06FF]').hasMatch(firstWord);
}

class ChatMessageWidget extends StatefulWidget {
  const ChatMessageWidget({
    required this.subject,
    required this.scrollController,
    super.key,
  });

  final SubjectModel subject;
  final ScrollController scrollController;

  @override
  State<ChatMessageWidget> createState() => _ChatMessageWidgetState();
}

class _ChatMessageWidgetState extends State<ChatMessageWidget> {
  ScrollController get _scrollController => widget.scrollController;
  double _prevBottomInset = 0;

  void _scrollToBottom({bool animate = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        if (animate) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        } else {
          _scrollController
              .jumpTo(_scrollController.position.maxScrollExtent);
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    if (bottomInset > 0 && bottomInset > _prevBottomInset) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
          );
        }
      });
    }
    _prevBottomInset = bottomInset;

    return BlocConsumer<ChatCubit, ChatStates>(
      listener: (context, state) {
        if (state is ChatStreaming || state is ChatMediaUploading) {
          _scrollToBottom(animate: false);
        } else if (state is ChatLoaded) {
          _scrollToBottom(animate: true);
        }
      },
      builder: (context, state) {
        // Resuming a previous session — show a chat-shaped shimmer until the
        // history is fetched and ChatLoaded is emitted.
        if (state is ChatResumeLoading) {
          return SingleChildScrollView(
            controller: _scrollController,
            physics: const NeverScrollableScrollPhysics(),
            child: const ChatHistoryShimmer(),
          );
        }

        final messages = switch (state) {
          ChatLoaded() => state.messages,
          ChatStreaming() => state.messages,
          ChatMediaUploading() => state.messages,
          _ => <ChatMessage>[],
        };

        if (messages.isEmpty) {
          return Container(
            width: width.w,
            padding:
                EdgeInsets.symmetric(horizontal: edge, vertical: edge / 2),
            child: ChatHeadWidget(subject: widget.subject),
          );
        }

        return SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              Container(
                width: width.w,
                padding: EdgeInsets.symmetric(
                    horizontal: edge, vertical: edge / 2),
                child: ChatHeadWidget(subject: widget.subject),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(
                  left: edge,
                  right: edge,
                  top: edge,
                  bottom: edge + 110 + bottomInset,
                ),
                itemCount: messages.length,
                itemBuilder: (context, index) => _MessageBubble(
                  message: messages[index],
                  index: index,
                  subject: widget.subject,
                  onType: () => _scrollToBottom(animate: false),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Single bubble ────────────────────────────────────────────────────────────

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.index,
    required this.subject,
    this.onType,
  });

  final ChatMessage message;

  /// Position in the cubit's message list — identifies which reply to rate.
  final int index;
  final SubjectModel subject;
  final VoidCallback? onType;

  /// Whether this bubble is an assistant reply the user can rate: any finished
  /// text / graded-question reply.
  ///
  /// Deliberately *not* gated on [ChatMessage.messageId]: the id arrives on a
  /// separate `metadata` stream event, so gating on it would hide the pills on
  /// a reply whose id simply hasn't landed yet. The cubit drops the request
  /// when there's no id to send.
  bool get _isRatable =>
      !message.isUser &&
      !message.isStreaming &&
      (message.type == MessageType.text ||
          message.type == MessageType.gradedQuestion);

  @override
  Widget build(BuildContext context) {
    // Sources & suggestions cards span the full width — no avatar, no side alignment.
    if (message.type == MessageType.sources ||
        message.type == MessageType.suggestions) {
      return Padding(
        padding: EdgeInsets.only(bottom: edge * 0.75),
        child: _buildBubbleContent(context),
      );
    }

    Widget bubble = _buildBubbleContent(context);

    // Feedback pills sit under the finished reply, in their own column slot so
    // they never overlap the bubble's text.
    if (_isRatable) {
      bubble = Column(
        crossAxisAlignment: message.isUser
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          bubble,
          SizedBox(height: edge * 0.4),
          ChatMessageFeedbackBar(
            rating: message.rating,
            onRate: (picked) =>
                context.read<ChatCubit>().rateMessage(index, picked),
          ),
        ],
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: edge * 0.75),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(child: bubble),
          if (!message.isUser) ...[_AiAvatar()],
        ],
      ),
    );
  }

  Widget _buildBubbleContent(BuildContext context) {
    // ── Sources — chips + expandable pages / learning objects. ──
    if (message.type == MessageType.sources) {
      return ChatSourcesWidget(message: message,);
    }

    // ── Suggestions — tappable follow-up question buttons. ──
    if (message.type == MessageType.suggestions) {
      return ChatSuggestionsWidget(message: message, lessonId: subject.aiChatId!, );
    }

    // ── Graded question — HTML card renders its own styling/background. ──
    if (message.type == MessageType.gradedQuestion) {
      final hasStatus = message.statusMessage != null &&
          message.statusMessage!.trim().isNotEmpty;

      Widget gradedContent = ClipRRect(
        borderRadius: BorderRadius.circular(radiusInput),
        child: HtmlLatexView(htmlText: message.text),
      );

      // Show status flash below the graded question while streaming
      if (hasStatus && message.isStreaming) {
        gradedContent = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gradedContent,
            SizedBox(height: edge * 0.4),
            _StatusFlash(message: message.statusMessage!),
          ],
        );
      }

      return gradedContent;
    }

    // ── Quiz — interactive question with answers ──
    if (message.type == MessageType.quiz) {
      return ChatQuizWidget(
        message: message,
        lessonId: subject.aiChatId!,
      );
    }

    // ── Image bubble (no text wrapper — image IS the bubble) ──
    if (message.type == MessageType.image) {
      final imageBubble = ChatImageBubble(
        message: message,
        onTap: () {
          if (message.mediaPath != null) {
            ChatFullscreenImage.show(context, message.mediaPath!);
          }
        },
      );

      // No caption → image is the whole bubble.
      if (message.text.trim().isEmpty) return imageBubble;

      // Image + caption: stack the caption below the image.
      return Column(
        crossAxisAlignment:
            message.isUser ? CrossAxisAlignment.start : CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          imageBubble,
          SizedBox(height: edge * 0.4),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: edge * 0.9,
              vertical: edge * 0.6,
            ),
            decoration: BoxDecoration(
              color: message.isUser
                  ? fadedBlackColor
                  : Colors.white.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: _MessageText(
              text: message.text,
              isUser: message.isUser,
              isStreaming: false,
            ),
          ),
        ],
      );
    }

    // ── Voice / Text bubbles share the same container style ──
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: message.type == MessageType.voice ? edge * 0.6 : edge * 0.9,
        vertical: edge * 0.6,
      ),
      decoration: BoxDecoration(
        color: message.isUser
            ? fadedBlackColor
            : Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(radiusInput),
      ),

      child: _buildBubbleInner(context),
    );
  }

  Widget _buildBubbleInner(BuildContext context) {
    switch (message.type) {
      case MessageType.image:
      case MessageType.gradedQuestion:
      case MessageType.sources:
      case MessageType.suggestions:
        // Handled above — this branch is unreachable
        return const SizedBox.shrink();

      case MessageType.voice:
        return ChatVoiceBubble(message: message);

      case MessageType.quiz:
        return const SizedBox.shrink();

      case MessageType.text:
        // Detect if the text contains HTML tags (like <span class="math">)
        // mixed with plain Arabic text — render with HtmlLatexView.
        final hasHtml = RegExp(r'<[a-zA-Z/]').hasMatch(message.text);

        Widget textWidget;
        final hasStatus = message.statusMessage != null &&
            message.statusMessage!.trim().isNotEmpty;

        if (message.isStreaming && message.text.isEmpty) {
          textWidget = _LoadingWithStatus(status: message.statusMessage);
        } else if (hasHtml) {
          // HTML content (e.g. <span class="math">) → use HtmlLatexView
          // Use Key to force widget recreation when streaming ends.
          textWidget = ClipRRect(
            key: ValueKey('html_${message.isStreaming}'),
            borderRadius: BorderRadius.circular(radiusInput),
            child: HtmlLatexView(htmlText: message.text),
          );
        } else {
          textWidget = _TypewriterText(
            text: message.text,
            isUser: message.isUser,
            isStreaming: message.isStreaming,
            onType: onType,
          );
        }

        // Mid-stream status flash: show status on a new line below text
        if (hasStatus && message.isStreaming && message.text.isNotEmpty) {
          textWidget = Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              textWidget,
              SizedBox(height: edge * 0.4),
              _StatusFlash(message: message.statusMessage!),
            ],
          );
        }

        final hasSources = (message.pages?.isNotEmpty ?? false) ||
            (message.educationalElements?.isNotEmpty ?? false);

        if (!hasSources || message.isStreaming) return textWidget;

        final isArabic = _isArabicText(message.text);

        return Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (message.text.isNotEmpty || message.isStreaming) ...[
                textWidget,
                SizedBox(height: edge * 0.75),
              ],
              Divider(color: blue100,),
              TitleText(
                text: 'learn_more_about'.tr(),
                color: blue800,
                fontSize: 13,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 0.5),
              ChatSourcesWidget(message: message,),
            ],
          ),
        );
    }
  }
}

// ─── Typewriter text animation ────────────────────────────────────────────────

class _TypewriterText extends StatefulWidget {
  const _TypewriterText({
    required this.text,
    required this.isUser,
    required this.isStreaming,
    this.onType,
  });

  final String text;
  final bool isUser;
  final bool isStreaming;
  final VoidCallback? onType;

  @override
  State<_TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<_TypewriterText> {
  String _displayedText = '';
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.isUser || !widget.isStreaming) {
      _displayedText = widget.text;
      _currentIndex = widget.text.length;
    } else {
      _startTyping();
    }
  }

  @override
  void didUpdateWidget(covariant _TypewriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isUser) {
      _displayedText = widget.text;
      _currentIndex = widget.text.length;
      _cancelTimer();
      return;
    }

    if (widget.text != oldWidget.text ||
        (oldWidget.isStreaming && !widget.isStreaming)) {
      if (_timer == null && _currentIndex < widget.text.length) {
        _startTyping();
      }
    }
  }

  void _startTyping() {
    _cancelTimer();
    _timer = Timer.periodic(const Duration(milliseconds: 0), (timer) {
      if (!mounted) {
        _cancelTimer();
        return;
      }
      if (_currentIndex < widget.text.length) {
        setState(() {
          final gap = widget.text.length - _currentIndex;
          if (gap > 100) {
            _currentIndex += 3;
          } else if (gap > 40) {
            _currentIndex += 2;
          } else {
            _currentIndex += 1;
          }
          if (_currentIndex > widget.text.length) {
            _currentIndex = widget.text.length;
          }
          _displayedText = widget.text.substring(0, _currentIndex);
        });
        widget.onType?.call();
      } else {
        if (!widget.isStreaming) _cancelTimer();
      }
    });
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _MessageText(
      text: _displayedText,
      isUser: widget.isUser,
      isStreaming:
          widget.isStreaming || _currentIndex < widget.text.length,
    );
  }
}

// ─── AI Avatar ────────────────────────────────────────────────────────────────

class _AiAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      height: 32,
      child: Center(
        child: SvgPicture.asset(Assets.svgsAIMessageIcon, width: 50),
      ),
    );
  }
}

// ─── Markdown-aware text ──────────────────────────────────────────────────────

class _MessageText extends StatelessWidget {
  const _MessageText({
    required this.text,
    required this.isUser,
    required this.isStreaming,
  });

  final String text;
  final bool isUser;
  final bool isStreaming;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRichText(context),
        if (isStreaming)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child:
                _CursorBlink(color: isUser ? Colors.white70 : mainBlueColor),
          ),
      ],
    );
  }

  Widget _buildRichText(BuildContext context) {
    final baseColor = blue800;
    final spans = <InlineSpan>[];
    final lines = text.split('\n');
    final isArabic = _isArabicText(text);

    for (int li = 0; li < lines.length; li++) {
      if (li > 0) spans.add(const TextSpan(text: '\n'));
      _parseLine(lines[li], baseColor, spans);
    }

    return RichText(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      text: TextSpan(
        style: TextStyle(
          fontSize: 14.sp,
          color: baseColor,
          height: 1.6,
          fontFamily: fontName,
        ),
        children: spans,
      ),
    );
  }

  void _parseLine(String line, Color baseColor, List<InlineSpan> out) {
    final boldRegex = RegExp(r'\*\*(.+?)\*\*');
    int cursor = 0;
    for (final match in boldRegex.allMatches(line)) {
      if (match.start > cursor) {
        out.add(TextSpan(text: line.substring(cursor, match.start)));
      }
      out.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ));
      cursor = match.end;
    }
    if (cursor < line.length) {
      out.add(TextSpan(text: line.substring(cursor)));
    }
  }
}

// ─── Loading indicator + optional status text ────────────────────────────────

class _LoadingWithStatus extends StatelessWidget {
  const _LoadingWithStatus({this.status});

  final String? status;

  @override
  Widget build(BuildContext context) {
    final hasStatus = status != null && status!.trim().isNotEmpty;
    if (!hasStatus) return const _TypingIndicator();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _TypingIndicator(),
        SizedBox(height: edge * 0.4),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            status!,
            key: ValueKey(status),
            textDirection:
                _isArabicText(status!) ? TextDirection.rtl : TextDirection.ltr,
            style: TextStyle(
              fontSize: 12.sp,
              color: blue800.withValues(alpha: 0.7),
              height: 1.4,
              fontFamily: fontName,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Typing indicator (three dots) ───────────────────────────────────────────

class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final delay = i / 3;
            final t = (_controller.value - delay).clamp(0.0, 1.0);
            final opacity =
                (t < 0.5 ? t * 2 : (1 - t) * 2).clamp(0.3, 1.0);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: mainBlueColor.withValues(alpha: opacity),
                shape: BoxShape.circle,
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─── Blinking cursor while streaming ─────────────────────────────────────────

class _CursorBlink extends StatefulWidget {
  const _CursorBlink({required this.color});

  final Color color;

  @override
  State<_CursorBlink> createState() => _CursorBlinkState();
}

class _StatusFlash extends StatefulWidget {
  const _StatusFlash({required this.message});

  final String message;

  @override
  State<_StatusFlash> createState() => _StatusFlashState();
}

class _StatusFlashState extends State<_StatusFlash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacityAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    // Sweeps from fully visible → dimly visible → fully visible
    _opacityAnim = Tween<double>(begin: 1.0, end: 0.35).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut,
    ));

    // Gentle vertical slide (2 px up/down) to draw the eye
    _slideAnim = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -0.015),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, _) {
        return SlideTransition(
          position: _slideAnim,
          child: Opacity(
            opacity: _opacityAnim.value,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: edge * 0.5,
                vertical: edge * 0.2,
              ),
              decoration: BoxDecoration(
                color: mainBlueColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(radiusInput * 0.5),
              ),
              child: Text(
                widget.message,
                textDirection: _isArabicText(widget.message)
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: mainBlueColor,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                  fontFamily: fontName,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CursorBlinkState extends State<_CursorBlink>
    with SingleTickerProviderStateMixin {
  late AnimationController ctrl;

  @override
  void initState() {
    super.initState();
    ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: ctrl,
      child: Container(
        width: 2,
        height: 14,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(1),
        ),
      ),
    );
  }
}
