import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:flutter/material.dart';

import 'question_shimmer_card.dart';

class QuestionListShimmerLoading extends StatelessWidget {
  const QuestionListShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: 4,
            itemBuilder: (context, index) {
              return const QuestionShimmerCard();
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: edge / 2);
            },
          ),
        ),
      ],
    );
  }
}
