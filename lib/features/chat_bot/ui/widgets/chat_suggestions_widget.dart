import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../data/models/chat_message.dart';
import '../../logic/chat_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Renders a "suggestions" message as centered blue cards with icons.
/// No title or divider — just the options centered in the middle.
class ChatSuggestionsWidget extends StatefulWidget {
  const ChatSuggestionsWidget({required this.message, required this.lessonId, super.key});

  final ChatMessage message;
  final String lessonId;

  @override
  State<ChatSuggestionsWidget> createState() => _ChatSourcesWidgetState();
}

class _ChatSourcesWidgetState extends State<ChatSuggestionsWidget> {
  bool get _hasSuggestions =>
      (widget.message.suggestions ?? const []).isNotEmpty;

  @override
  Widget build(BuildContext context) {
    if (!_hasSuggestions) return const SizedBox.shrink();

    final suggestions = widget.message.suggestions!;
    return Wrap(
      runSpacing: 12,  // Vertical spacing between rows

      spacing: edge/2,
      crossAxisAlignment: WrapCrossAlignment.center,
      //mainAxisAlignment: .center,
      children: suggestions.map((e) => _OptionCard(
        label: e.question,
        text: e.explanation,
        onTap: () {
          // Default action types: example | explain | quiz | quiz_answer
          // For these, send the type as `action` with empty `query`.
          // For everything else (real questions), send the question as `query`
          // with no `action`.
          const defaultActions = ['example', 'explain', 'quiz', 'quiz_answer'];
          final isDefaultAction = defaultActions.contains(e.explanation);
          context.read<ChatCubit>().sendMessage(
            action: isDefaultAction ? e.explanation : '',
            query: isDefaultAction ? '' : e.question,
            lessonId: widget.lessonId,
            displayText: e.question,
          );
        },
      )).toList(),
    );
  }
}

// ─── Option card (blue background, icon, centered) ─────────────────────────

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.label,
    required this.text,
    required this.onTap,
  });

  final String label;
  final String text;
  final VoidCallback onTap;

  String _labelFor(String text,label,) {

    switch (label) {
      case 'example':
        return "💡 $text";
      case 'explain':
        return "📖 $text";
      case 'quiz':
        return "📝 $text";
      case 'quiz_answer':
        return "💡$text";
      case 'question':
        return text;
      default:
        return text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(

        padding: EdgeInsets.symmetric(vertical: 8,horizontal: edge/2),
        decoration: BoxDecoration(
          color: secBlueColor,
          borderRadius: BorderRadius.circular(radiusInput),
          border: Border.all(color: mainBlueColor, width: 1),
        ),
        child: SubTitleText(
          text: _labelFor(label,text),
          color: blue800,
          fontSize: 12,
          align: TextAlign.start,
        ),
      ),
    );
  }
}



