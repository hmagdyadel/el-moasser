import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import 'profile_image_widget.dart';
import 'subtitle_text.dart';

/// Credits whoever contributed an assignment or quiz, as a small avatar plus
/// name.
///
/// Renders nothing when the signed-in teacher owns the item — "created by me"
/// is noise on my own list — or when there is no name to credit.
///
/// With no profile image (the common case for teachers) the avatar falls back
/// to the father/mother illustration when [gender] says so, and to a neutral
/// silhouette when it doesn't. The API leaves gender null on most rows, so
/// guessing there would mislabel every unknown contributor as male.
class ContributorLabel extends StatelessWidget {
  const ContributorLabel({
    super.key,
    required this.isOwner,
    this.name,
    this.imageUrl,
    this.gender,
    this.size = 16,
    this.fontSize = 11,
  });

  final bool isOwner;
  final String? name;
  final String? imageUrl;
  final String? gender;
  final double size;
  final double fontSize;

  /// Null for anything that isn't explicitly male or female. The API leaves
  /// creatorGender/distributorGender null on most rows, and the old
  /// `!= 'female'` test resolved every one of those to male — so women without
  /// a profile picture were shown the father avatar. Unknown now stays unknown.
  bool? get _isMale => switch (gender?.trim().toLowerCase()) {
        'male' => true,
        'female' => false,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final label = name?.trim() ?? '';
    if (isOwner || label.isEmpty) return const SizedBox.shrink();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipOval(
          child: SizedBox(
            width: size,
            height: size,
            // Contributors here are always teachers, so the default avatar has
            // to be the teacher one rather than the student one.
            child: profileImageWidget(
              imageUrl?.trim() ?? '',
              isMale: _isMale,
              isTeacher: true,
            ),
          ),
        ),
        SizedBox(width: 4),
        Flexible(
          child: SubTitleText(
            text: label,
            fontSize: fontSize,
            color: aiColor,
            maxLines: 1,
            textOverflow: TextOverflow.ellipsis,
            align: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
