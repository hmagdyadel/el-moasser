import 'package:easy_localization/easy_localization.dart';
import '../../../../core/helpers/time_helper.dart';

enum StudentInteractionType { unread, solved, read, quiz }

/// Wraps the interactions endpoint's `value` object ({ interactionCount, items }).
class StudentInteractionsResponse {
  final int? interactionCount;
  final List<StudentInteractionModel> items;

  const StudentInteractionsResponse({this.interactionCount, this.items = const []});

  factory StudentInteractionsResponse.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List<dynamic>?) ?? const [];
    return StudentInteractionsResponse(
      interactionCount: json['interactionCount'] as int?,
      items: rawItems
          .map((e) => StudentInteractionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class StudentInteractionModel {
  final String homeworkName;
  final DateTime? interactedAt;
  final StudentInteractionType type;
  final int? quizScore;

  const StudentInteractionModel({
    required this.homeworkName,
    required this.interactedAt,
    required this.type,
    this.quizScore,
  });

  factory StudentInteractionModel.fromJson(Map<String, dynamic> json) {
    final typeStr = (json['type'] as String?) ?? '';
    final status = json['status'] as String?;
    final score = (json['scorePercentage'] as num?)?.toInt() ??
        (json['quiz_score'] as num?)?.toInt();

    StudentInteractionType type;
    if (status != null) {
      // New API shape: derive the state from the action status.
      // Received → unread, Opened → read, Submitted/Respond → solved
      // (a submitted quiz additionally shows its score).
      if (status == 'Received') {
        type = StudentInteractionType.unread;
      } else if (status == 'Opened') {
        type = StudentInteractionType.read;
      } else if (typeStr == 'quiz' && (status == 'Submitted' || score != null)) {
        type = StudentInteractionType.quiz;
      } else {
        type = StudentInteractionType.solved;
      }
    } else {
      // Old shape: type is the enum name directly.
      type = StudentInteractionType.values.firstWhere(
        (e) => e.name == typeStr,
        orElse: () => StudentInteractionType.solved,
      );
    }

    return StudentInteractionModel(
      homeworkName: (json['name'] as String?) ?? (json['homework_name'] as String?) ?? '',
      interactedAt: TimeHelper.stringToDateTime(
          (json['actionDate'] ?? json['interacted_at']) as String?),
      type: type,
      quizScore: score,
    );
  }

  String get formattedDate =>
      interactedAt != null ? DateFormat('dd/MM/yyyy').format(interactedAt!) : '';

  String get formattedTime =>
      interactedAt != null ? DateFormat('hh:mm a').format(interactedAt!) : '';
}
