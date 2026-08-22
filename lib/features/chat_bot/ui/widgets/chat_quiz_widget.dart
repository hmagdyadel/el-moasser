import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/html_latex_view.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../data/models/chat_message.dart';
import '../../logic/chat_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ChatQuizWidget extends StatelessWidget {
  const ChatQuizWidget({required this.message, required this.lessonId, super.key});

  final ChatMessage message;
  final String lessonId;

  @override
  Widget build(BuildContext context) {
    final head = message.quizHead ?? '';
    final body = message.quizBody ?? '';
    final answers = message.quizAnswers ?? const [];
    final token = message.quizToken ?? '';
    return Row(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(radiusInput),
              border: Border.all(color: blue200),
            ),
            margin: .only(top: edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Question head
                if (head.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.all(edge / 2),
                    child: SubTitleText(text: head, color: blackColor, fontSize: 13, align: TextAlign.start),
                  ),

                // Question body (HTML/LaTeX)
                if (body.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: edge / 2),
                    child: HtmlLatexView(htmlText: body),
                  ),

                SizedBox(height: edge * 0.6),

                // Answers
                ...answers.map(
                  (answer) => _QuizAnswerButton(
                    answer: answer,
                    quizToken: token,
                    lessonId: lessonId,
                    onAnswered: () {
                      // Show explanation after answering
                      //_showExplanationDialog(context, explanation, sourcePages);
                    },
                  ),
                ),

                SizedBox(height: edge * 0.4),
              ],
            ),
          ),
        ),
        SizedBox(width: edge),
      ],
    );
  }
}

class _QuizAnswerButton extends StatelessWidget {
  const _QuizAnswerButton({
    required this.answer,
    required this.quizToken,
    required this.lessonId,
    required this.onAnswered,
  });

  final QuizAnswer answer;
  final String quizToken;
  final String lessonId;
  final VoidCallback onAnswered;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: () {
        // Send answer to API with quiz_answer action
        context.read<ChatCubit>().sendMessage(
          query: answer.body,
          lessonId: lessonId,
          displayText: answer.body,
          action: 'quiz_answer',
          quizToken: quizToken,
        );
        onAnswered();
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.3),
        padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.7),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput * 0.8),
          border: Border.all(color: blue300),
        ),
        child: Row(
          children: [
            Icon(Icons.radio_button_unchecked, color: blue600, size: 20),
            SizedBox(width: edge * 0.5),
            Expanded(
              child: SubTitleText(text: answer.body, color: blackColor, fontSize: 14, align: TextAlign.start),
            ),
          ],
        ),
      ),
    );
  }
}
