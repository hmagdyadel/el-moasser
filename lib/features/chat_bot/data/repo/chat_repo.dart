import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../../../../core/constants/api_keys.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../models/chat_message.dart';

// ===================== CHAT REPO =====================

class ChatRepo {
  static const String _baseUrl = 'https://chatbot.api.gps.com.eg/ask-stream-with-history';
  static const String _sessionUrl = 'https://chatbot.api.gps.com.eg/chat/session';
  static const String _feedbackUrl = 'https://chatbot.api.gps.com.eg/chat/feedback';

  /// Stub endpoint —replace with the real media upload URL when available.
  //static const String _mediaUploadUrl = 'https://chatbot.api.gps.com.eg/upload-media';

  /// Create or resume a chat session.
  ///
  /// When [isNew] is `true` a fresh session is started (empty history). When
  /// `false`, the backend resumes the user's last session for this lesson and
  /// returns its previous [ChatSessionResult.history] so the conversation can
  /// be restored on screen.
  ///
  /// Returns `null` on failure.
  Future<ChatSessionResult?> createSession({
    required String lessonId,
    bool isNew = true,
  }) async {
    final request = http.Request('POST', Uri.parse(_sessionUrl));
    final token = UserUtilities().serverToken ?? "empty Token";
    request.headers['content-type'] = 'application/json';
    request.headers['app-id'] = appIdForChat;
    request.headers['x-api-key'] = ApiKeys.chat;
    request.headers['Authorization'] = token;

    final data = jsonEncode({
      'new': isNew,
      'lesson_id': lessonId,
    });
    debugPrint("sent date ${data.toString()}");
    request.body = data;

    try {
      final client = http.Client();
      final response = await client.send(request);

      debugPrint('CreateSession: ${response.statusCode}');
      if (response.statusCode != 200) {
        client.close();

        return null;
      }

      final body = await response.stream.bytesToString();
      client.close();
      debugPrint('CreateSession: $body');

      try {
        final json = jsonDecode(body) as Map<String, dynamic>;
        return ChatSessionResult.fromJson(json);
      } catch (_) {
        return null;
      }
    } catch (e) {
      debugPrint('ChatRepo.createSession error: $e');
      return null;
    }
  }


  // ─── Conversation rating ──────────────────────────────────────────────────

  /// Submits the user's rating to `POST /chat/feedback`.
  ///
  /// [isGood] is `true` when the user tapped "Good" (sent as `"up"`) and
  /// `false` for "Not good" (sent as `"down"`).
  ///
  /// The backend accepts the rating scoped either to a whole conversation
  /// ([sessionId]) or to a single assistant reply ([messageId]). Exactly one is
  /// sent: [messageId] wins when provided, otherwise [sessionId] is used — this
  /// is the case for the feedback sheet shown when the user closes the chat.
  ///
  /// Returns `true` on success (HTTP 2xx), `false` otherwise.
  Future<bool> rateConversation({
    required bool isGood,
    String? sessionId,
    String? messageId,
  }) async {
    final hasMessage = messageId != null && messageId.isNotEmpty;
    final hasSession = sessionId != null && sessionId.isNotEmpty;

    // Without a target the backend has nothing to attach the rating to.
    if (!hasMessage && !hasSession) {
      debugPrint('rateConversation: no messageId/sessionId — skipped');
      return false;
    }

    final request = http.Request('POST', Uri.parse(_feedbackUrl));
    final token = UserUtilities().serverToken ?? 'empty Token';
    request.headers['content-type'] = 'application/json';
    request.headers['app-id'] = appIdForChat;
    request.headers['x-api-key'] = ApiKeys.chat;
    request.headers['Authorization'] = token;

    final data = {
      if (hasMessage) 'message_id': messageId else 'session_id': sessionId,
      'rating': isGood ? 'up' : 'down',
    };
    request.body = jsonEncode(data);
    debugPrint('rateConversation sent: $data');

    try {
      final client = http.Client();
      final response = await client.send(request);
      final body = await response.stream.bytesToString();
      client.close();
      debugPrint('rateConversation: ${response.statusCode} → $body');
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      debugPrint('ChatRepo.rateConversation error: $e');
      return false;
    }
  }

  // ─── Text / SSE (UNCHANGED) ───────────────────────────────────────────────

  Stream<ChatStreamEvent> sendMessage({required String query, required String lessonId, String? audioBase64, String? imageBase64, String? sessionId, String? action, String? quizToken, String? lastAnswer}) async* {
    final request = http.Request('POST', Uri.parse(_baseUrl));
    final token=UserUtilities().serverToken ?? "empty Token";
    request.headers['content-type'] = 'application/json';
    request.headers['app-id'] = appIdForChat;
    request.headers['x-api-key'] = ApiKeys.chat;
    request.headers['Authorization'] = token;
    var data={
      'query': query,
      'lesson_id': lessonId,
      'action': action,
      'use_hybrid': true,
      if (sessionId != null && sessionId.isNotEmpty) 'session_id': sessionId,
    };
    if(audioBase64!=null){
      data['audio_base64']=audioBase64;
    }
    if(imageBase64!=null){
      data['image_base64']=imageBase64;
    }
    if(quizToken!=null && quizToken.isNotEmpty){
      data['quiz_token']=quizToken;
      log("quiz_token ${data['quiz_token']}");
    }
    if(lastAnswer!=null && lastAnswer.isNotEmpty){
      data['last_answer']=lastAnswer;
    }
    // log("header is ${request.headers.toString()}");
     log("data is ${data.toString()}");
    request.body = jsonEncode(data);

    try {
      final client = http.Client();
      final response = await client.send(request);
      debugPrint('ChatStreamEvent: ${response.statusCode}');
      if (response.statusCode != 200) {
        yield ChatStreamError('HTTP ${response.statusCode}');
        client.close();
        return;
      }
      else{
        debugPrint('ChatStreamEvent: ${response.toString()}');
      }

      final stream = response.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter());

      await for (final line in stream) {
        debugPrint('line is : $line');
        if (line.startsWith('data: ')) {
          final raw = line.substring(6).trim();

          if (raw.isEmpty) continue;

          try {
            final json = jsonDecode(raw) as Map<String, dynamic>;
            final type = json['type'] as String?;
            if (type == 'content') {
              yield ChatStreamContent(json['content'] ?? '');

            } else if (type == 'status') {
              yield ChatStreamStatus(
                stage: json['stage'] as String? ?? '',
                message: json['message'] as String? ?? '',
              );

            } else if (type == 'graded_question') {
              yield ChatStreamGradedQuestion(
                html: json['html'] as String? ?? '',
                text: json['text'] as String? ?? '',
              );

            } else if (type == 'suggestions') {
              yield ChatStreamSuggestions.fromJson(json);

            } else if (type == 'sources') {
              yield ChatStreamSources.fromJson(json);

            } else if (type == 'metadata') {
              // Carries the assistant message's UUID, needed to rate this
              // single reply via POST /chat/feedback. The key isn't pinned
              // down across backend versions, so accept the known spellings.
              final messageId = (json['message_id'] ??
                  json['messageId'] ??
                  json['id']) as String?;
              if (messageId != null && messageId.isNotEmpty) {
                debugPrint('metadata message_id: $messageId');
                yield ChatStreamMetadata(messageId: messageId);
              } else {
                debugPrint('metadata without message id: $json');
              }
              continue;

            } else if (type == 'grading') {
              // Grading summary event — silently ignored, individual
              // graded_question events are already handled above.
              continue;

            } else if (type == 'options') {
              // Map "options" type (with {id, label}) to suggestions
              final raw = json['options'] as List? ?? const [];
              final items = <ChatSuggestion>[];
              for (final e in raw) {
                if (e is Map<String, dynamic>) {
                  items.add(ChatSuggestion(
                    question: e['label'] as String? ?? '',
                    explanation: e['id'] as String? ?? '',
                  ));
                }
              }
              final isGreeting = json['is_greeting'] as bool? ?? false;
              yield ChatStreamSuggestions(suggestions: items, isGreeting: isGreeting);

            } else if (type == 'quiz') {
              yield ChatStreamQuiz.fromJson(json);

            } else if (type == 'quiz_result') {
              yield ChatStreamQuizResult.fromJson(json);

            } else if (type == 'done') {
              yield const ChatStreamDone();
              break;
            }
          } catch (_) {
            // Skip malformed lines
          }
        }
      }

      client.close();
    } catch (e) {
      yield ChatStreamError(e.toString());
    }
  }

  // // ─── Image upload ─────────────────────────────────────────────────────────
  //
  // /// Upload an image file as multipart/form-data.
  // /// Returns true on HTTP 2xx, false otherwise.
  // /// NOTE: Replace [_mediaUploadUrl] with the real endpoint and adjust field
  // /// names once the backend is ready. The UI works independently of this call.
  // Future<bool> sendImage({required File imageFile, required String lessonId,}) async {
  //   try {
  //     final request = http.MultipartRequest('POST', Uri.parse(_baseUrl));
  //     request.headers.addAll(_authHeaders);
  //     request.fields['lesson_id'] = lessonId;
  //     request.fields['type'] = 'image';
  //
  //     final ext = p.extension(imageFile.path).toLowerCase().replaceAll('.', '');
  //     final mime = ext == 'png' ? 'png' : 'jpeg';
  //
  //     request.files.add(await http.MultipartFile.fromPath(
  //       'file',
  //       imageFile.path,
  //       filename: p.basename(imageFile.path),
  //       contentType: MediaType('image', mime),
  //     ));
  //
  //     final response = await request.send();
  //     return response.statusCode >= 200 && response.statusCode < 300;
  //   } catch (e) {
  //     debugPrint('ChatRepo.sendImage error: $e');
  //     return false;
  //   }
  // }
  //
  // // ─── Voice upload ─────────────────────────────────────────────────────────
  //
  // /// Upload a voice recording as multipart/form-data.
  // /// Returns true on HTTP 2xx, false otherwise.
  // Future<bool> sendVoice({required File audioFile, required String lessonId,}) async {
  //   try {
  //     final request =
  //         http.MultipartRequest('POST', Uri.parse(_baseUrl));
  //     request.headers.addAll(_authHeaders);
  //     request.fields['lesson_id'] = lessonId;
  //     request.fields['type'] = 'voice';
  //
  //     request.files.add(await http.MultipartFile.fromPath(
  //       'file',
  //       audioFile.path,
  //       filename: p.basename(audioFile.path),
  //       contentType: MediaType('audio', 'aac'),
  //     ));
  //
  //     final response = await request.send();
  //     debugPrint('ChatRepo.sendVoice → ${response.statusCode}');
  //     return response.statusCode >= 200 && response.statusCode < 300;
  //   } catch (e) {
  //     debugPrint('ChatRepo.sendVoice error: $e');
  //     return false;
  //   }
  // }
}

// ─── Session result ───────────────────────────────────────────────────────────

/// The result of creating/resuming a session: the [sessionId] used for all
/// subsequent messages, plus the previous conversation [history] (empty for a
/// brand new session, populated when resuming an existing one).
class ChatSessionResult {
  final String? sessionId;
  final List<HistoryModel> history;

  const ChatSessionResult({required this.sessionId, required this.history});

  factory ChatSessionResult.fromJson(Map<String, dynamic> json) {
    final rawHistory = json['history'] as List? ?? const [];
    final history = <HistoryModel>[];
    for (final e in rawHistory) {
      if (e is Map<String, dynamic>) {
        // `feedback` holds any rating the user already gave this message in an
        // earlier session, so the reaction can be restored on screen.
        final feedback = e['feedback'] as String?;
        history.add(HistoryModel(
          role: e['role'] as String? ?? '',
          content: e['content'] as String? ?? '',
          messageId: e['message_id'] as String?,
          feedback: switch (feedback) {
            'up' => MessageRating.up,
            'down' => MessageRating.down,
            _ => null,
          },
        ));
      }
    }
    return ChatSessionResult(
      sessionId: json['session_id'] as String?,
      history: history,
    );
  }
}

// ─── Stream event types ───────────────────────────────────────────────────────

sealed class ChatStreamEvent {
  const ChatStreamEvent();
}

class ChatStreamContent extends ChatStreamEvent {
  final String token;
  const ChatStreamContent(this.token);
}

/// A transient progress update shown while the assistant is still working
/// (e.g. understanding the question, searching the book). [stage] is a machine
/// key; [message] is the human-readable text displayed under the loading dots.
class ChatStreamStatus extends ChatStreamEvent {
  final String stage;
  final String message;
  const ChatStreamStatus({required this.stage, required this.message});
}

/// A fully-formed graded-question card delivered as a single event.
/// [html] holds the ready-to-render markup shown via HtmlLatexView; [text]
/// is a plain-text fallback used for history.
class ChatStreamGradedQuestion extends ChatStreamEvent {
  final String html;
  final String text;
  const ChatStreamGradedQuestion({required this.html, required this.text});
}

/// A "sources" event referencing where the answer came from: pages inside the
/// book ([pages]) and related learning objects ([educationalElements]).
class ChatStreamSources extends ChatStreamEvent {
  final List<int> pages;
  final List<LearningObjectModel> educationalElements;

  const ChatStreamSources({
    required this.pages,
    required this.educationalElements,
  });

  factory ChatStreamSources.fromJson(Map<String, dynamic> json) {
    final rawPages = json['pages'] as List? ?? const [];
    final pages = <int>[];
    for (final p in rawPages) {
      if (p is int) {
        pages.add(p);
      } else if (p is Map<String, dynamic>) {
        final n = p['page_number'];
        if (n is int) pages.add(n);
      }
    }

    final elements = <LearningObjectModel>[];
    for (final e in (json['educational_elements'] as List? ?? const [])) {
      if (e is Map<String, dynamic>) {
        try {
          if (e.containsKey('deeplink')) {
            final deeplink = e['deeplink'];
            if (deeplink is Map<String, dynamic>) {
              elements.add(LearningObjectModel.fromJson(deeplink));
            }
          } else {
            elements.add(LearningObjectModel.fromJson(e));
          }
        } catch (error) {
          debugPrint('Error parsing educational element: $error');
        }
      }
    }

    return ChatStreamSources(
      pages: pages,
      educationalElements: elements,
    );
  }

  bool get isEmpty => pages.isEmpty && educationalElements.isEmpty;
}

/// A single follow-up question the user can tap to send. [question] is the
/// text sent to the chat; [explanation] describes why it's relevant.
class ChatSuggestion {
  final String question;
  final String explanation;

  const ChatSuggestion({required this.question, required this.explanation});

  factory ChatSuggestion.fromJson(Map<String, dynamic> json) => ChatSuggestion(
        question: json['question'] as String? ?? '',
        explanation: json['explanation'] as String? ?? '',
      );
}

/// A set of tappable follow-up question suggestions delivered as one event.
class ChatStreamSuggestions extends ChatStreamEvent {
  final List<ChatSuggestion> suggestions;
  final bool isGreeting;

  const ChatStreamSuggestions({required this.suggestions, this.isGreeting = false});

  factory ChatStreamSuggestions.fromJson(Map<String, dynamic> json) {
    final raw = json['suggestions'] as List? ?? const [];
    final items = <ChatSuggestion>[];
    for (final e in raw) {
      if (e is Map<String, dynamic>) {
        items.add(ChatSuggestion.fromJson(e));
      }
    }
    return ChatStreamSuggestions(suggestions: items);
  }

  bool get isEmpty => suggestions.isEmpty;
}

class ChatStreamQuiz extends ChatStreamEvent {
  final String format;
  final String topic;
  final String difficulty;
  final String head;
  final String body;
  final List<QuizAnswer> answers;
  final String explanation;
  final List<String> sourcePages;
  final String token;

  const ChatStreamQuiz({
    required this.format,
    required this.topic,
    required this.difficulty,
    required this.head,
    required this.body,
    required this.answers,
    required this.explanation,
    required this.sourcePages,
    required this.token,
  });

  factory ChatStreamQuiz.fromJson(Map<String, dynamic> json) {
    final rawAnswers = json['answers'] as List? ?? const [];
    final answers = <QuizAnswer>[];
    for (final e in rawAnswers) {
      if (e is Map<String, dynamic>) {
        answers.add(QuizAnswer.fromJson(e));
      }
    }
    final rawPages = json['source_pages'] as List? ?? const [];
    final sourcePages = <String>[];
    for (final e in rawPages) {
      if (e is String) sourcePages.add(e);
    }

    return ChatStreamQuiz(
      format: json['format'] as String? ?? '',
      topic: json['topic'] as String? ?? '',
      difficulty: json['difficulty'] as String? ?? '',
      head: json['head'] as String? ?? '',
      body: json['body'] as String? ?? '',
      answers: answers,
      explanation: json['explanation'] as String? ?? '',
      sourcePages: sourcePages,
      token: json['token'] as String? ?? '',
    );
  }
}

class ChatStreamQuizResult extends ChatStreamEvent {
  final bool next;

  const ChatStreamQuizResult({required this.next});

  factory ChatStreamQuizResult.fromJson(Map<String, dynamic> json) {
    return ChatStreamQuizResult(
      next: json['next'] as bool? ?? false,
    );
  }
}

/// Carries the backend's UUID for the assistant reply currently streaming, so
/// the user can rate that specific message later (`POST /chat/feedback` with
/// `message_id`).
class ChatStreamMetadata extends ChatStreamEvent {
  final String messageId;
  const ChatStreamMetadata({required this.messageId});
}

class ChatStreamDone extends ChatStreamEvent {
  const ChatStreamDone();
}

class ChatStreamError extends ChatStreamEvent {
  final String message;
  const ChatStreamError(this.message);
}