import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../repo/chat_repo.dart';

enum MessageType { text, image, voice, gradedQuestion, sources, suggestions, quiz }

/// The user's rating of a single assistant reply, sent to `/chat/feedback` as
/// `"up"` / `"down"`. A message with no rating yet holds `null`.
enum MessageRating {
  up,
  down;

  /// Wire value expected by the backend's `rating` field.
  String get apiValue => this == MessageRating.up ? 'up' : 'down';
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isStreaming;
  final MessageType type;
  final String? mediaPath;
  final int? voiceDurationMs;
  List<HistoryModel>? history;

  /// Backend UUID of this assistant reply, delivered by the `metadata` stream
  /// event. Required to rate this specific message; `null` for user bubbles and
  /// for replies restored from history (which the backend didn't re-identify).
  final String? messageId;

  /// The rating the user gave this reply via long-press, or `null` if unrated.
  /// Drives the reaction badge shown on the bubble.
  final MessageRating? rating;

  /// Transient progress text shown under the loading indicator while the
  /// assistant is still working (populated from `status` stream events).
  final String? statusMessage;

  /// Populated only for [MessageType.sources] bubbles.
  final List<int>? pages;
  final List<LearningObjectModel>? educationalElements;

  /// Populated only for [MessageType.suggestions] bubbles.
  final List<ChatSuggestion>? suggestions;

  /// Whether these are default fallback suggestions, not from the API.
  final bool isDefault;

  /// Populated only for [MessageType.quiz] bubbles.
  final String? quizToken;
  final String? quizFormat;
  final String? quizTopic;
  final String? quizDifficulty;
  final String? quizHead;
  final String? quizBody;
  final List<QuizAnswer>? quizAnswers;
  final String? quizExplanation;
  final List<String>? quizSourcePages;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.history,
    this.messageId,
    this.rating,
    this.isStreaming = false,
    this.type = MessageType.text,
    this.mediaPath,
    this.voiceDurationMs,
    this.pages,
    this.educationalElements,
    this.suggestions,
    this.statusMessage,
    this.isDefault = false,
    this.quizToken,
    this.quizFormat,
    this.quizTopic,
    this.quizDifficulty,
    this.quizHead,
    this.quizBody,
    this.quizAnswers,
    this.quizExplanation,
    this.quizSourcePages,
  });

  ChatMessage copyWith({
    String? text,
    bool? isUser,
    DateTime? timestamp,
    bool? isStreaming,
    List<HistoryModel>? history,
    String? messageId,
    MessageRating? rating,
    /// Passing `rating: null` cannot clear an existing value (the `??` fallback
    /// keeps it), so un-rating a message goes through this flag instead.
    bool clearRating = false,
    MessageType? type,
    String? mediaPath,
    int? voiceDurationMs,
    List<int>? pages,
    List<LearningObjectModel>? educationalElements,
    List<ChatSuggestion>? suggestions,
    String? statusMessage,
    bool? isDefault,
    String? quizToken,
    String? quizFormat,
    String? quizTopic,
    String? quizDifficulty,
    String? quizHead,
    String? quizBody,
    List<QuizAnswer>? quizAnswers,
    String? quizExplanation,
    List<String>? quizSourcePages,
  }) {
    return ChatMessage(
      text: text ?? this.text,
      isUser: isUser ?? this.isUser,
      timestamp: timestamp ?? this.timestamp,
      isStreaming: isStreaming ?? this.isStreaming,
      history: history ?? this.history,
      messageId: messageId ?? this.messageId,
      rating: clearRating ? null : (rating ?? this.rating),
      type: type ?? this.type,
      mediaPath: mediaPath ?? this.mediaPath,
      voiceDurationMs: voiceDurationMs ?? this.voiceDurationMs,
      pages: pages ?? this.pages,
      educationalElements: educationalElements ?? this.educationalElements,
      suggestions: suggestions ?? this.suggestions,
      statusMessage: statusMessage ?? this.statusMessage,
      isDefault: isDefault ?? this.isDefault,
      quizToken: quizToken ?? this.quizToken,
      quizFormat: quizFormat ?? this.quizFormat,
      quizTopic: quizTopic ?? this.quizTopic,
      quizDifficulty: quizDifficulty ?? this.quizDifficulty,
      quizHead: quizHead ?? this.quizHead,
      quizBody: quizBody ?? this.quizBody,
      quizAnswers: quizAnswers ?? this.quizAnswers,
      quizExplanation: quizExplanation ?? this.quizExplanation,
      quizSourcePages: quizSourcePages ?? this.quizSourcePages,
    );
  }
}

// ===================== QUIZ ANSWER MODEL =====================

class QuizAnswer {
  final String body;
  final bool isCorrect;
  final int sortOrder;

  const QuizAnswer({
    required this.body,
    required this.isCorrect,
    required this.sortOrder,
  });

  factory QuizAnswer.fromJson(Map<String, dynamic> json) => QuizAnswer(
        body: json['body'] as String? ?? '',
        isCorrect: json['isCorrect'] as bool? ?? false,
        sortOrder: json['sortOrder'] as int? ?? 0,
      );
}

// ===================== HISTORY MODEL =====================

class HistoryModel {
  final String role;
  final String content;

  /// Backend UUID of this message, returned when a session is resumed. Lets a
  /// reply from an earlier conversation be rated individually.
  final String? messageId;

  /// Rating already stored for this message (`"up"` / `"down"`), so a reply the
  /// user rated in a previous session shows its reaction again on resume.
  final MessageRating? feedback;

  HistoryModel({
    required this.role,
    required this.content,
    this.messageId,
    this.feedback,
  });

  /// Only role/content go back to the API — this is the conversation context
  /// sent with a new question, not a round-trip of the stored record.
  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'content': content,
    };
  }

  HistoryModel copyWith({
    String? role,
    String? content,
    String? messageId,
    MessageRating? feedback,
  }) {
    return HistoryModel(
      role: role ?? this.role,
      content: content ?? this.content,
      messageId: messageId ?? this.messageId,
      feedback: feedback ?? this.feedback,
    );
  }
}
