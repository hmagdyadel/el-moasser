import '../data/models/chat_message.dart';

sealed class ChatStates {}

/// No messages yet
class ChatInitial extends ChatStates {}

/// Resuming a previous session: the history is being fetched from the backend.
/// The UI shows a shimmer placeholder of message bubbles until it arrives.
class ChatResumeLoading extends ChatStates {}

/// User sent a message and AI is streaming its reply
class ChatStreaming extends ChatStates {
  /// The full list of messages (last one is the AI streaming bubble)
  final List<ChatMessage> messages;
  ChatStreaming(this.messages);
}

/// All messages settled (no active stream)
class ChatLoaded extends ChatStates {
  final List<ChatMessage> messages;
  ChatLoaded(this.messages);
}

/// User tried to send empty text
class ChatEmptyInput extends ChatStates {}

/// Network / parse error
class ChatError extends ChatStates {
  final String message;
  ChatError(this.message);
}

/// Media file (image/voice) is being uploaded to the server
class ChatMediaUploading extends ChatStates {
  final List<ChatMessage> messages;
  ChatMediaUploading(this.messages);
}