import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/chat_message.dart';
import '../data/repo/chat_repo.dart';
import 'chat_states.dart';

import 'package:flutter_image_compress/flutter_image_compress.dart';
class ChatCubit extends Cubit<ChatStates> {
  final ChatRepo _repo;

  ChatCubit(this._repo) : super(ChatInitial());

  final List<ChatMessage> _messages = [];
  StreamSubscription<dynamic>? _streamSub;
  bool _hasNextQuiz = false;
  bool _isGreetingResponse = false;
  String? _lastQuizToken;
  String? _sessionId;

  List<ChatMessage> get messages => List.unmodifiable(_messages);

  /// Whether the user has actually had a conversation worth rating
  /// (i.e. at least one message was exchanged).
  bool get hasConversation => _messages.isNotEmpty;

  // ─── Conversation rating ──────────────────────────────────────────────────

  /// Submits the user's rating for the last conversation to `/chat/feedback`.
  ///
  /// [isGood] is `true` for "Good" (`rating: "up"`) and `false` for "Not good"
  /// (`rating: "down"`). The rating is scoped to the current session, so it
  /// covers the whole conversation the user is closing. Fire-and-forget:
  /// callers close the screen immediately without awaiting the network call.
  ///
  /// Returns `true` when the backend accepted the feedback.
  Future<bool> submitRating(bool isGood) async {
    if (_sessionId == null || _sessionId!.isEmpty) {
      debugPrint('submitRating: no session id — rating not sent');
      return false;
    }
    return _repo.rateConversation(
      isGood: isGood,
      sessionId: _sessionId,
    );
  }

  // ─── Per-message rating ───────────────────────────────────────────────────

  /// Rates a single assistant reply (long-press → 👍 / 👎).
  ///
  /// The badge is applied optimistically so the reaction appears instantly;
  /// tapping the rating a message already carries clears it. If the backend
  /// rejects the call the previous state is restored.
  ///
  /// Replies without a [ChatMessage.messageId] — those restored from history —
  /// can't be rated, so the call is a no-op.
  Future<bool> rateMessage(int index, MessageRating rating) async {
    if (index < 0 || index >= _messages.length) return false;

    final message = _messages[index];
    if (message.isUser) return false;

    // Without an id there is no way to address this single reply. Rating the
    // whole session instead would attribute the reaction to the entire
    // conversation, so the request is dropped rather than mis-scoped.
    final messageId = message.messageId;
    if (messageId == null || messageId.isEmpty) {
      debugPrint('rateMessage: no message id — rating not sent');
      return false;
    }

    // Tapping the current rating again removes it.
    final previous = message.rating;
    final isUnrating = previous == rating;

    _messages[index] = message.copyWith(
      rating: isUnrating ? null : rating,
      clearRating: isUnrating,
    );
    emit(ChatLoaded(List.from(_messages)));

    // Nothing to send to the backend when clearing — it only accepts up/down.
    if (isUnrating) return true;

    final ok = await _repo.rateConversation(
      isGood: rating == MessageRating.up,
      messageId: messageId,
    );

    if (!ok) {
      // Roll the badge back so the UI doesn't claim a rating that never landed.
      final current = _messages[index];
      _messages[index] = current.copyWith(
        rating: previous,
        clearRating: previous == null,
      );
      emit(ChatLoaded(List.from(_messages)));
    }

    return ok;
  }

  /// Stores the backend UUID for the assistant reply this response produced, so
  /// it can be rated individually.
  ///
  /// `metadata` usually arrives mid-stream, but may land after `done` (once
  /// `_finalise` has cleared the streaming flag), so we fall back to the most
  /// recent ratable reply rather than relying on `isStreaming` alone.
  void _attachMessageId(String messageId) {
    int? fallback;

    for (var i = _messages.length - 1; i >= 0; i--) {
      final m = _messages[i];
      if (m.isUser) break;

      // The trailing bubbles may be suggestions/sources cards, which aren't
      // rated on their own — only the text / graded reply is.
      final isReply = m.type == MessageType.text ||
          m.type == MessageType.gradedQuestion;
      if (!isReply) continue;

      if (m.isStreaming) {
        _messages[i] = m.copyWith(messageId: messageId);
        // Still streaming — the in-flight ChatStreaming emits keep the UI in
        // sync, no extra emit needed here.
        return;
      }
      fallback ??= i;
    }

    if (fallback != null) {
      _messages[fallback] = _messages[fallback].copyWith(messageId: messageId);
      // The stream already finished, so nothing else will rebuild the bubble —
      // emit so it becomes long-pressable right away.
      emit(ChatLoaded(List.from(_messages)));
    }
  }

  // ─── Text message (UNCHANGED) ─────────────────────────────────────────────

  /// Initialize a chat session. Call this when entering the chat screen.
  ///
  /// When [isNew] is `true` a fresh session is started. When `false`, the last
  /// session for this lesson is resumed and its previous history is restored
  /// into the message list so the user can see the earlier conversation.
  Future<void> initSession(String lessonId, {bool isNew = true}) async {
    // While resuming, show a shimmer placeholder until the history arrives.
    if (!isNew) {
      emit(ChatResumeLoading());
    }

    final result = await _repo.createSession(lessonId: lessonId, isNew: isNew);
    if (result == null) {
      // Resume failed — clear the shimmer so the empty chat head shows.
      if (!isNew) emit(ChatLoaded(List.from(_messages)));
      return;
    }

    _sessionId = result.sessionId;

    // Resuming an existing session: rebuild the on-screen conversation from the
    // returned history. A new session (or empty history) leaves the chat blank.
    if (!isNew) {
      if (result.history.isNotEmpty) {
        _messages
          ..clear()
          ..addAll(result.history.map(_historyToMessage));
      }
      // Always settle into ChatLoaded so the shimmer is replaced (with the
      // restored messages, or the empty chat head when there was no history).
      emit(ChatLoaded(List.from(_messages)));
    }
  }

  /// Maps a persisted [HistoryModel] entry into a displayable [ChatMessage].
  /// `role == 'user'` becomes a user bubble; anything else (assistant) becomes
  /// an AI bubble. The renderer already handles HTML / `<span class="math">`
  /// content inside [HistoryModel.content].
  ChatMessage _historyToMessage(HistoryModel h) {
    return ChatMessage(
      text: h.content,
      isUser: h.role == 'user',
      timestamp: DateTime.now(),
      // Carried over so a restored reply stays individually ratable and shows
      // any reaction the user already gave it.
      messageId: h.messageId,
      rating: h.feedback,
    );
  }

  /// Call this with the [lessonId] tied to the subject/lesson being studied.
  /// [query] is the text sent to the API; [displayText] is what shows in the
  /// chat bubble (e.g. a user-friendly label for a suggestion id).
  Future<void> sendMessage({required String query, required String lessonId, String? displayText, File? audio, File? image, String? action, String? quizToken, String? lastAnswer}) async {
    final trimmed = query.trim();
    final chatText = (displayText ?? query).trim();

    // Cancel any in-flight stream before starting a new one
    await _streamSub?.cancel();
    // Reset per-response flags
    _isGreetingResponse = false;
    // Detect greeting queries early so _finalise won't add default buttons
    if (_isGreetingQuery(trimmed)) {
      _isGreetingResponse = true;
    }

    // Ensure we have a session ID before sending
    if (_sessionId == null) {
      final result = await _repo.createSession(lessonId: lessonId);
      _sessionId = result?.sessionId;
    }

    MessageType msgType = MessageType.text;
    String? path;
    if (image != null) {
      msgType = MessageType.image;
      path = image.path;
    } else if (audio != null) {
      msgType = MessageType.voice;
      path = audio.path;
    }

    // Auto-fill quizToken for "next question" action (action: 'quiz')
    final effectiveQuizToken = quizToken ?? 
        ((action == 'quiz') ? _lastQuizToken : null);

    // Auto-compute lastAnswer from the last non-user message when an action
    // is provided (example/explain/quiz need it for context).
    final effectiveLastAnswer = lastAnswer ?? 
        ((action != null && action.isNotEmpty) ? _getLastAssistantText() : null);

    // 1. Append user message immediately (use chatText for display)
    _messages.add(ChatMessage(
      text: chatText,
      isUser: true,
      timestamp: DateTime.now(),
      type: msgType,
      mediaPath: path,
    ));

    // 2. Add an empty streaming AI bubble
    _messages.add(ChatMessage(
      text: '',
      isUser: false,
      timestamp: DateTime.now(),
      isStreaming: true,
    ));

    emit(ChatStreaming(List.from(_messages)));

    // 3. Subscribe to the SSE stream
    _streamSub = _repo
        .sendMessage(
        query: trimmed,
        lessonId: lessonId,
        sessionId: _sessionId,
        action:action ,
        imageBase64:await fileToBase64(image),
        audioBase64:await fileToBase64(audio),
        quizToken: effectiveQuizToken,
        lastAnswer: effectiveLastAnswer,
    )
        .listen(
      (event) {
        switch (event) {
          case ChatStreamContent():
            _appendToken(event.token);
          case ChatStreamStatus():
            _updateStatus(event.message);
          case ChatStreamGradedQuestion():
            _appendGradedQuestion(event.html, event.text);
          case ChatStreamSources():
            _appendSources(event);
          case ChatStreamSuggestions():
            _appendSuggestions(event);
          case ChatStreamQuiz():
            _appendQuiz(event);
          case ChatStreamQuizResult():
            _hasNextQuiz = event.next;
          case ChatStreamMetadata():
            _attachMessageId(event.messageId);
          case ChatStreamDone():
            _finalise();
          case ChatStreamError():
            _handleError(event.message);
        }
      },
      onError: (e) => _handleError(e.toString()),
    );
  }


  void _appendToken(String token) {
    if (_messages.isEmpty) return;
    final last = _messages.last;

    _messages[_messages.length - 1] = last.copyWith(
      text: last.text + token,
      // Real content is arriving — drop the transient progress text.
      statusMessage: '',
    );
    emit(ChatStreaming(List.from(_messages)));
  }

  /// Updates the transient progress text shown under the loading indicator
  /// while the assistant is still working (from `status` stream events).
  /// Whether before or mid-stream, the status is stored in `statusMessage`
  /// so the UI can show it appropriately below the text.
  void _updateStatus(String message) {
    if (_messages.isEmpty) return;
    final last = _messages.last;
    if (last.isUser) return;
    _messages[_messages.length - 1] = last.copyWith(statusMessage: message);
    emit(ChatStreaming(List.from(_messages)));
  }

  /// Appends a graded-question card into the current AI bubble. All graded
  /// questions in one response belong to the same message, so their [html] is
  /// concatenated into the streaming bubble's text (rendered together via
  /// HtmlLatexView) and their plain [text] is accumulated for the history.
  void _appendGradedQuestion(String html, String text) {
    if (_messages.isEmpty) return;
    final last = _messages.last;

    final existingHistory = List<HistoryModel>.of(last.history ?? const []);
    if (text.trim().isNotEmpty) {
      existingHistory.add(HistoryModel(role: 'assistant', content: text));
    }

    _messages[_messages.length - 1] = last.copyWith(
      // Concatenate onto whatever this bubble already holds so multiple
      // graded_question events render as one continuous card group.
      text: last.text + html,
      type: MessageType.gradedQuestion,
      history: existingHistory,
      // Clear any transient status flash when new graded content arrives
      statusMessage: '',
    );
    emit(ChatStreaming(List.from(_messages)));
  }

  /// Inserts a dedicated sources bubble. Sources arrive mid-stream while the
  /// AI bubble is still typing, so we insert the sources card *before* the
  /// trailing streaming bubble to keep the AI reply last.
  void _appendSources(ChatStreamSources event) {
    if (event.isEmpty) return;

    if (_messages.isNotEmpty && !_messages.last.isUser) {
      final last = _messages.last;
      _messages[_messages.length - 1] = last.copyWith(
        pages: event.pages,
        educationalElements: event.educationalElements,
      );

    } else {
      _messages.add(ChatMessage(
        text: '',
        isUser: false,
        timestamp: DateTime.now(),
        type: MessageType.sources,
        pages: event.pages,
        educationalElements: event.educationalElements,
      ));
    }
    emit(ChatStreaming(List.from(_messages)));
  }

  /// Appends a suggestions bubble with tappable follow-up questions. These
  /// arrive at the end of a response, so the bubble is added after the current
  /// AI reply as its own non-streaming message.
  void _appendSuggestions(ChatStreamSuggestions event) {
    if (event.isEmpty) {
      // Empty suggestions from API (e.g. greeting with is_greeting=true) —
      // mark the response so _finalise won't add default buttons.
      if (event.isGreeting) {
        _isGreetingResponse = true;
      }
      return;
    }
    _messages.add(ChatMessage(
      text: '',
      isUser: false,
      timestamp: DateTime.now(),
      type: MessageType.suggestions,
      suggestions: event.suggestions,
    ));
    emit(ChatStreaming(List.from(_messages)));
  }

  /// Default suggestions sent when the API doesn't provide any.
  /// [question] = label shown in chat (Arabic); [explanation] = id sent to the API.
  static const List<ChatSuggestion> _defaultSuggestions = [
    ChatSuggestion(question: 'مثال', explanation: 'example'),
    ChatSuggestion(question: 'شرح', explanation: 'explain'),
    ChatSuggestion(question: 'أسئلة', explanation: 'quiz'),
  ];

  void _finalise() {
    // Clear the streaming flag on any bubble still marked as streaming. A
    // trailing suggestions bubble may sit after the AI reply, so we can't
    // rely on the reply being the last message.
    for (var i = 0; i < _messages.length; i++) {
      if (_messages[i].isStreaming) {
        _messages[i] = _messages[i].copyWith(isStreaming: false);
      }
    }

    if (_hasNextQuiz) {
      // quiz_result with next=true: replace any existing suggestions with
      // a single "next question" button (overrides API options).
      _messages.removeWhere((m) => m.type == MessageType.suggestions);
      _messages.add(ChatMessage(
        text: '',
        isUser: false,
        timestamp: DateTime.now(),
        type: MessageType.suggestions,
        suggestions: [
          ChatSuggestion(
            question: 'السؤال التالي',
            explanation: 'quiz',
          ),
        ],
      ));
    } else if (!_isGreetingResponse) {
      // If no suggestions were provided by the API, add default ones.
      // Skip for greeting responses (is_greeting=true, empty options).
      final hasSuggestions = _messages.any((m) =>
          m.type == MessageType.suggestions && (m.suggestions?.isNotEmpty ?? false));
      if (!hasSuggestions) {
        _messages.add(ChatMessage(
          text: '',
          isUser: false,
          timestamp: DateTime.now(),
          type: MessageType.suggestions,
          suggestions: _defaultSuggestions,
          isDefault: true,
        ));
      }
    }

    emit(ChatLoaded(List.from(_messages)));
  }

  void _appendQuiz(ChatStreamQuiz event) {
    // Store the token so "next question" can reuse it.
    _lastQuizToken = event.token;
    // Reset next-question flag — it will be set again by the follow-up
    // quiz_result event once the user answers.
    _hasNextQuiz = false;
    _messages.add(ChatMessage(
      text: '',
      isUser: false,
      timestamp: DateTime.now(),
      type: MessageType.quiz,
      quizToken: event.token,
      quizFormat: event.format,
      quizTopic: event.topic,
      quizDifficulty: event.difficulty,
      quizHead: event.head,
      quizBody: event.body,
      quizAnswers: event.answers,
      quizExplanation: event.explanation,
      quizSourcePages: event.sourcePages,
    ));
    emit(ChatStreaming(List.from(_messages)));
  }

  void _handleError(String message) {
    if (_messages.isNotEmpty && !_messages.last.isUser) {
      _messages.removeLast(); // remove the empty AI bubble
    }
    emit(ChatError(message));
    // Restore the conversation so the user can retry
    emit(ChatLoaded(List.from(_messages)));
  }

  @override
  Future<void> close() {
    _streamSub?.cancel();
    return super.close();
  }

  /// Returns the text of the last non-user message (the last assistant reply)
  /// to use as `last_answer` for action requests (example/explain/quiz).
  String? _getLastAssistantText() {
    for (var i = _messages.length - 1; i >= 0; i--) {
      final m = _messages[i];
      if (!m.isUser && m.text.trim().isNotEmpty) {
        return m.text.trim();
      }
    }
    return null;
  }

  /// Detects if a query is a simple greeting (no real question).
  bool _isGreetingQuery(String query) {
    final normalized = query.trim().toLowerCase();
    const greetings = ['هاي', 'hi', 'hello', 'مرحبا', 'السلام عليكم', 'أهلا', 'أهلاً'];
    return greetings.contains(normalized);
  }

  Future<String?> fileToBase64(File? file) async {
    if (file == null) return null;

    const int maxSizeInBytes = 5 * 1024 * 1024;

    List<int> bytes = await file.readAsBytes();

    debugPrint(
      'Original image size: ${(bytes.length / 1024 / 1024).toStringAsFixed(2)} MB',
    );

    if (bytes.length <= maxSizeInBytes) {
      final base64 = base64Encode(bytes);

      debugPrint(
        'Base64 size: ${(base64.length / 1024 / 1024).toStringAsFixed(2)} MB',
      );

      return base64;
    }

    int quality = 90;
    XFile? compressed;

    while (quality >= 10) {
      compressed = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        '${file.parent.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
        quality: quality,
        format: CompressFormat.jpeg,
      );

      if (compressed == null) break;

      bytes = await compressed.readAsBytes();

      debugPrint(
        'Quality $quality -> ${(bytes.length / 1024 / 1024).toStringAsFixed(2)} MB',
      );

      if (bytes.length <= maxSizeInBytes) {
        final base64 = base64Encode(bytes);

        debugPrint(
          'Final Base64 size: ${(base64.length / 1024 / 1024).toStringAsFixed(2)} MB',
        );

        return base64;
      }

      quality -= 10;
    }

    if (compressed != null) {
      bytes = await compressed.readAsBytes();

      debugPrint(
        'Final compressed image: ${(bytes.length / 1024 / 1024).toStringAsFixed(2)} MB',
      );

      final base64 = base64Encode(bytes);

      debugPrint(
        'Final Base64 size: ${(base64.length / 1024 / 1024).toStringAsFixed(2)} MB',
      );

      return base64;
    }

    return null;
  }
}