# Chatbot ("Zaki" AI Tutor) — Complete Technical Documentation

> Feature root: `lib/features/chat_bot/`
> Reviewed against branch `teacher-sprint`, 2026-07-12.
> Goal: a developer with zero prior context can understand, maintain, debug, and extend this feature from this document alone.

---

## 1. Feature Overview

### Purpose
A **per-subject AI tutor** ("Zaki"). A student opens a subject, launches the chat, and asks questions by **text**, **scanned image (document scanner)**, or **voice**. The assistant answers over a **Server-Sent Events (SSE) stream**, rendered token-by-token with a typewriter effect. Answers can embed **graded-question cards** (HTML/LaTeX).

### Main responsibilities
- Collect multimodal user input (text / image / voice) and send it with conversation history.
- Stream the AI reply and render it incrementally.
- Render special payloads (graded questions) as HTML.
- Gate the feature behind authentication (guests see a login teaser).

### High-level architecture
```mermaid
flowchart LR
    UI[ChatScreen + widgets] -->|sendMessage| Cubit[ChatCubit]
    Cubit -->|Stream ChatStreamEvent| Repo[ChatRepo]
    Repo -->|HTTP POST SSE| API[(chatbot.api.gps.com.eg)]
    API -.->|data: lines| Repo
    Repo -.->|events| Cubit
    Cubit -.->|ChatStates| UI
```
- **Pattern:** Cubit (BLoC) + Repository. **Networking is raw `http`** (not the app's Retrofit/Dio `ApiService`) because SSE streaming is required.
- **State:** plain sealed classes (not freezed).
- **Memory:** conversation lives **in-memory in the cubit only**.

---

## 2. Project Structure

```
lib/features/chat_bot/
├── data/
│   ├── models/
│   │   └── chat_message.dart          # ChatMessage + HistoryModel + MessageType enum
│   └── repo/
│       └── chat_repo.dart             # Raw HTTP SSE client + ChatStreamEvent sealed types
├── logic/
│   ├── chat_cubit.dart                # Orchestration, in-memory list, base64/compression
│   └── chat_states.dart               # ChatInitial/Streaming/Loaded/Error/EmptyInput/MediaUploading
└── ui/
    ├── chat_screen.dart               # Scaffold, input bar, mic/send, pending-image preview  ← ENTRY
    ├── chat_container_widget.dart      # Background image + hosts message list
    ├── guest_widget.dart               # Unauthenticated teaser + login CTA
    └── widgets/
        ├── chat_message_widget.dart        # Bubble list, typewriter, typing dots, cursor
        ├── chat_head_widget.dart           # Subject header + greeting
        ├── chat_appbar.dart                # App bar (title/subtitle on scroll)
        ├── chat_voice_recorder_widget.dart # record → preview (waveform + scrub) → send
        ├── chat_image_picker_sheet.dart    # cunning_document_scanner wrapper
        ├── chat_image_bubble.dart          # Image message bubble
        ├── chat_voice_bubble.dart          # Voice message bubble
        ├── chat_fullscreen_image.dart      # Tap-to-zoom image viewer
        └── animated_ai_icon.dart           # Animated AI mascot
```

### Important files
| File | Responsibility |
|---|---|
| `chat_screen.dart` | **Entry point.** Owns text controller, focus, scroll controller, pending image, voice-recorder toggles; builds the input bar and switches auth vs guest body. |
| `chat_cubit.dart` | Builds history, appends user + blank AI bubbles, subscribes to the SSE stream, maps events to states, does image base64/compression. |
| `chat_repo.dart` | Opens the raw HTTP POST, parses `data:` SSE lines into `ChatStreamEvent`s. Defines the sealed event hierarchy. |
| `chat_message.dart` | `ChatMessage` (bubble model) + `HistoryModel` (role/content sent to API). |
| `chat_message_widget.dart` | All rendering: bubble layout, typewriter animation, HTML graded-questions, markdown-lite, typing indicator. |

### Entry point
`ChatScreen(subject: SubjectModel)`, created by the router with a fresh `ChatCubit`.

---

## 3. Navigation

### Enter / exit
- **Enter:** from `subject_details_screen.dart` / `t_subject_details_screen.dart`, only when `subject.aiChatId != null`:
  ```dart
  context.pushNamed(Routes.chatScreen, arguments: widget.subject); // arg = SubjectModel
  ```
- **Exit:** standard back/pop. No result payload is returned. (Guests can tap login → `NavigationService.handleLogout()`.)

### Routes involved
| Route constant | Value | Arg | Builder (`app_router.dart:372`) |
|---|---|---|---|
| `Routes.chatScreen` | `/chatScreen` | `SubjectModel` | `BlocProvider(create: getIt<ChatCubit>(), child: ChatScreen(subject))` |

### Navigation flow
```mermaid
flowchart TD
    A[Subject details screen] -->|aiChatId != null → tap AI button| B[pushNamed chatScreen<br/>arg: SubjectModel]
    B --> C{isAuthenticated?}
    C -->|No| G[GuestChatWidget<br/>login teaser]
    G -->|tap login| H[NavigationService.handleLogout]
    C -->|Yes| D[ChatScreen body<br/>ChatContainerWidget]
    D -->|back| A
```

---

## 4. Screen Documentation

This feature is a **single screen** (`ChatScreen`) composed of several widgets. There are no secondary routes.

### 4.1 ChatScreen (`chat_screen.dart`)
- **Purpose:** the whole chat surface — header, message list, input bar, voice recorder, image preview.
- **UI components:** `chatAppBarAppBar` (title + subtitle-on-scroll), body = `ChatContainerWidget` (auth) or `GuestChatWidget` (guest), `bottomNavigationBar` = input bar stacked with the voice recorder.
- **Business logic:**
  - `_send()` — reads text + pending image, calls `ChatCubit.sendMessage`, clears input.
  - `_openImagePicker()` — launches native document scanner, stores result as `_pendingImage`.
  - Long-press on the mic → `_voiceRecorderActive`/`_isRecording`; `_onVoiceSend`/`_onVoiceCancel`.
  - `WakelockPlus.enable()` in `initState`, disabled in `dispose`.
  - Scroll listener toggles `_showSubTitle` past 120px.
- **Interactions:** none outward (self-contained screen).
- **Related:** `ChatCubit` (via `context.read`), `UserUtilities` (auth check + token).

### 4.2 ChatContainerWidget / ChatMessageWidget
- **Purpose:** render the conversation over a background image.
- **UI:** `SingleChildScrollView` → `ChatHeadWidget` (subject card + greeting) + `ListView.builder` of `_MessageBubble`.
- **Business logic:** `BlocConsumer<ChatCubit>` auto-scrolls to bottom on new tokens/messages; per-bubble typewriter animation (`Timer` 50 ms); graded questions via `HtmlLatexView`; `_MessageText` parses `**bold**` and detects Arabic for text direction.
- **Note:** `ChatMessageWidget` receives the parent's `ScrollController` and (bug) disposes it (see §10).

### 4.3 ChatVoiceRecorderWidget
- **Purpose:** record + preview + send a voice note.
- **UI:** recording row (timer, blinking dot, pulsing mic) → preview row (delete, play/pause, mini-waveform + scrub slider, send).
- **Logic:** `record` (AAC/m4a to temp dir) + `just_audio` for preview; mic permission via `permission_handler`; discards recordings < 1 s.

### 4.4 GuestChatWidget
- **Purpose:** upsell + login for unauthenticated users. Lists feature bullets, shows the AI icon, and a login button.

---

## 5. Architecture & Data Flow

- **State management:** `ChatCubit extends Cubit<ChatStates>` holding `List<ChatMessage> _messages` and a `StreamSubscription`.
- **Repository pattern:** `ChatRepo` isolates transport; returns `Stream<ChatStreamEvent>`.
- **Dependency Injection** (`dependency_injection.dart`):
  ```dart
  getIt.registerLazySingleton<ChatRepo>(() => ChatRepo());
  getIt.registerFactory<ChatCubit>(() => ChatCubit(getIt()));
  ```
  `ChatCubit` is a **factory** → new (empty) history per navigation.
- **API communication:** raw `http.Client().send()` streaming; SSE line parsing.
- **Local storage:** **none.** No persistence of messages.

### Layered data flow
```mermaid
flowchart TD
    subgraph UI
      S[ChatScreen] --> W[ChatMessageWidget]
    end
    subgraph Logic
      C[ChatCubit<br/>_messages, _streamSub]
    end
    subgraph Data
      R[ChatRepo]
      M[ChatMessage / HistoryModel]
    end
    S -->|sendMessage| C
    C -->|listen| R
    R -->|ChatStreamEvent| C
    C -->|emit ChatStates| W
    C --- M
```

---

## 6. API Documentation

### 6.1 Ask (SSE streaming)
| Field | Value |
|---|---|
| **Endpoint** | `POST https://chatbot.api.gps.com.eg/ask-stream-with-history` (hardcoded in `chat_repo.dart`) |
| **Headers** | `content-type: application/json`, `app-id: eg.com.gps.app`, `x-api-key: <hardcoded>`, `Authorization: <UserUtilities().serverToken>` |
| **Request body** | `{ "query": String, "lesson_id": subject.aiChatId, "use_hybrid": true, "history": [{role, content}], "image_base64"?: String, "audio_base64"?: String }` |
| **Response** | `text/event-stream`. Lines beginning `data: ` carry JSON: `{"type":"content","content":"…"}`, `{"type":"graded_question","html":"…","text":"…"}`, `{"type":"done"}` |
| **Error handling** | Non-200 → `ChatStreamError('HTTP <code>')`; malformed `data:` lines silently skipped; transport exceptions → `ChatStreamError(e)`. Cubit `_handleError` removes the blank AI bubble and restores the list. |
| **Called from** | `ChatRepo.sendMessage` ← `ChatCubit.sendMessage` ← `ChatScreen._send` / `_onVoiceSend`. |
| **UI depends on** | `ChatMessageWidget` (renders streamed tokens + graded HTML). |

> This is the **only** endpoint. It does **not** go through `ApiService`/Retrofit or `ApiConstants`.

---

## 7. Models

```mermaid
classDiagram
    class ChatMessage {
      +String text
      +bool isUser
      +DateTime timestamp
      +bool isStreaming
      +MessageType type
      +String? mediaPath
      +int? voiceDurationMs
      +List~HistoryModel~? history
      +copyWith()
    }
    class HistoryModel {
      +String role  // user | assistant
      +String content
      +toJson()
    }
    class MessageType {
      <<enum>>
      text
      image
      voice
      gradedQuestion
    }
    ChatMessage --> MessageType
    ChatMessage "1" --> "*" HistoryModel : optional
```

- **`ChatMessage`** — one bubble. `isStreaming` marks the live AI bubble; `type` selects the renderer; `mediaPath` points to a local image/audio file; `history` accumulates graded-question text for context.
- **`HistoryModel`** — `{role, content}` serialized into the request's `history` array so the AI has conversation memory.
- **`ChatStreamEvent`** (in `chat_repo.dart`) — sealed: `ChatStreamContent(token)`, `ChatStreamGradedQuestion(html, text)`, `ChatStreamDone`, `ChatStreamError(message)`.

---

## 8. State Management

### States (`chat_states.dart`)
| State | Meaning |
|---|---|
| `ChatInitial` | No messages yet. |
| `ChatStreaming(messages)` | AI reply in progress (last bubble is the live one). |
| `ChatLoaded(messages)` | Conversation settled. |
| `ChatError(message)` | Transient error (immediately followed by `ChatLoaded`). |
| `ChatEmptyInput` | **Declared but unused.** |
| `ChatMediaUploading(messages)` | **Declared but unused** (legacy of the abandoned upload API). |

### Transitions
```mermaid
stateDiagram-v2
    [*] --> ChatInitial
    ChatInitial --> ChatStreaming: sendMessage()
    ChatLoaded --> ChatStreaming: sendMessage()
    ChatStreaming --> ChatStreaming: content/graded_question token
    ChatStreaming --> ChatLoaded: done (_finalise)
    ChatStreaming --> ChatError: stream/HTTP error
    ChatError --> ChatLoaded: restore conversation
```

### Data flow between layers
`ChatScreen` (event) → `ChatCubit.sendMessage` (mutate `_messages`, emit) → `ChatRepo` (stream) → cubit maps events → emit → `BlocConsumer` rebuilds `ChatMessageWidget`.

---

## 9. Sequence Diagrams

### 9.1 Open the feature
```mermaid
sequenceDiagram
    participant U as User
    participant SD as SubjectDetailsScreen
    participant R as AppRouter
    participant CS as ChatScreen
    U->>SD: tap AI/chat button
    SD->>R: pushNamed(chatScreen, subject)
    R->>CS: BlocProvider(ChatCubit) + ChatScreen(subject)
    CS->>CS: WakelockPlus.enable()
    CS-->>U: header + empty state (or GuestChatWidget)
```

### 9.2 Send a text/image/voice message
```mermaid
sequenceDiagram
    participant U as User
    participant CS as ChatScreen
    participant C as ChatCubit
    participant R as ChatRepo
    participant API as Chatbot API
    U->>CS: type/scan/record + Send
    CS->>C: sendMessage(query, lessonId, image?, audio?)
    C->>C: append user bubble + blank AI bubble
    C-->>CS: emit ChatStreaming
    C->>C: fileToBase64(image/audio)
    C->>R: sendMessage(query, history, media)
    R->>API: POST ask-stream-with-history (SSE)
    loop each data: line
        API-->>R: {type: content|graded_question}
        R-->>C: ChatStreamEvent
        C->>C: _appendToken / _appendGradedQuestion
        C-->>CS: emit ChatStreaming (typewriter)
    end
    API-->>R: {type: done}
    R-->>C: ChatStreamDone
    C-->>CS: emit ChatLoaded
```

### 9.3 Failure handling
```mermaid
sequenceDiagram
    participant C as ChatCubit
    participant R as ChatRepo
    participant API as Chatbot API
    R->>API: POST (SSE)
    API-->>R: HTTP 500 / socket error
    R-->>C: ChatStreamError(message)
    C->>C: remove blank AI bubble
    C-->>C: emit ChatError → emit ChatLoaded
    Note over C: UI shows conversation restored;<br/>no user-facing toast (see §10)
```

---

## 10. Weaknesses & Technical Debt

| # | Issue | Type | Location | Why it exists |
|---|---|---|---|---|
| 1 | Hardcoded base URL + `x-api-key` + `app-id` | Security | `chat_repo.dart`, `string_constants.dart` | Shipped as constants; never externalized. |
| 2 | No conversation persistence | Scalability/UX | `chat_cubit.dart` (factory, in-memory `_messages`) | Cubit is a factory; leaving the screen drops history. |
| 3 | No "stop generation" control | UX | `chat_cubit.dart` / `chat_screen.dart` | `_streamSub.cancel()` never exposed to UI. |
| 4 | Errors are effectively silent | Potential bug/UX | `_handleError` + `BlocConsumer` | Emits `ChatError` then instantly `ChatLoaded`; listener shows no toast. |
| 5 | ScrollController ownership | Potential bug | `ChatMessageWidget.dispose()` disposes controller created in `ChatScreen` | Child disposes a parent-owned controller. |
| 6 | Base64 + image compression on UI isolate; temp files not cleaned | Performance | `fileToBase64` in `chat_cubit.dart` | Synchronous encode/compress; compressed files left on disk. |
| 7 | Dead code / unused states | Maintainability | commented upload methods (`chat_repo.dart`), `ChatEmptyInput`, `ChatMediaUploading`, commented mic handlers | Leftovers from an abandoned multipart-upload design. |
| 8 | Markdown-lite only (`**bold**`) | Maintainability | `_MessageText._parseLine` | Hand-rolled parser; lists/code/headings unstyled. |
| 9 | Typewriter re-runs during streaming | Performance | `_TypewriterText` | Timer restarts on each token; can jank on fast streams. |

---

## 11. Improvement Plan

| # (from §10) | Recommended solution | Benefits | Complexity | Priority |
|---|---|---|---|---|
| 1 | Move secrets to build-time env / secure config; add token refresh | Security, rotation | Low | **High** |
| 4 | Surface stream errors via toast + inline "retry" on the failed message | Trust, debuggability | Low | **High** |
| 5 | Dispose the controller in the widget that creates it (`ChatScreen`) | Prevents crash on rebuild | Low | **High** |
| 3 | Add a stop button bound to `_streamSub.cancel()` and finalize partial text | Control, UX | Low-Med | Medium |
| 2 | Persist threads (local DB or reuse a backend thread id) | History survives navigation | Medium | Medium |
| 6 | Run base64/compression in an isolate (`compute`); delete temp files after send | Smoother UI, less disk | Medium | Medium |
| 8 | Adopt a markdown widget (or extend `HtmlLatexView`) for AI text | Consistent rendering | Medium | Low |
| 7 | Delete dead code and unused states | Readability | Low | Low |
| 9 | Debounce/coalesce typewriter updates | Smoothness | Low | Low |

---

## 12. Dependencies

**Internal modules / shared code**
- `core/helpers/user_utilities.dart` — auth flag + `serverToken`.
- `core/services/navigation_service.dart` — guest login.
- `core/theming/widgets/html_latex_view.dart` — graded-question rendering.
- `core/theming/widgets/input_text.dart`, `go_button.dart`, `subtitle_text.dart`, `title_text.dart`.
- `core/constants/string_constants.dart` (`appIdForChat`, `xApiKeyForChat`), `dimensions_constants.dart`, `color_manager.dart`.
- `features/subjects/.../subject_list_response.dart` (`SubjectModel`, `aiChatId`).

**External packages**
- `flutter_bloc`, `http`, `flutter_image_compress`, `record`, `just_audio`, `permission_handler`, `path_provider`, `cunning_document_scanner`, `wakelock_plus`, `flutter_svg`, `easy_localization`, `flutter_screenutil`.

---

## 13. Complete Feature Flow

```mermaid
flowchart TD
    U[User] -->|open from subject details| CS[ChatScreen]
    CS -->|guest| GW[GuestChatWidget] -->|login| LOGOUT[NavigationService.handleLogout]
    CS -->|authenticated input:<br/>text / scan / voice| SEND{_send / _onVoiceSend}
    SEND --> C[ChatCubit.sendMessage]
    C --> B64[fileToBase64<br/>compress image]
    C -->|append user + blank AI bubble| STm[emit ChatStreaming]
    B64 --> R[ChatRepo.sendMessage]
    R -->|POST SSE| API[(chatbot.api.gps.com.eg)]
    API -.->|content| C1[_appendToken]
    API -.->|graded_question| C2[_appendGradedQuestion → HtmlLatexView]
    API -.->|done| FIN[_finalise → ChatLoaded]
    API -.->|error| ERR[_handleError → ChatError → ChatLoaded]
    C1 --> W[ChatMessageWidget<br/>typewriter render]
    C2 --> W
    FIN --> W
    W --> U
```

---

## 14. Developer Notes

- **`lesson_id` = `subject.aiChatId`.** If `aiChatId` is null the chat entry point is hidden; don't assume it's always present downstream.
- **Cubit is a factory** → each screen open starts a fresh conversation. Any "continue chat" feature needs persistence.
- **Raw SSE, on purpose.** Don't "standardize" `ChatRepo` onto Retrofit/Dio — the streaming line-by-line parse is required. `client.close()` must run on every exit path.
- **Blank AI bubble contract.** `sendMessage` always appends an empty `isStreaming` AI bubble; `_appendToken`/graded/`_handleError` all assume `_messages.last` is that bubble. Keep that invariant when editing.
- **Graded questions are concatenated HTML** into one bubble (`type = gradedQuestion`) so multiple `graded_question` events render as one card group.
- **Edge cases:** empty `query` with only an image is valid; recordings < 1 s are discarded silently; images > 5 MB are compressed by lowering JPEG quality in steps.
- **Common pitfalls:** (a) disposing the shared `ScrollController` in the child; (b) expecting an error toast (there isn't one); (c) forgetting `WakelockPlus.disable()` if you add new exit paths; (d) leaked compressed temp files.
- **RTL/LTR** is auto-detected per message from the first word — mixed-language replies may mis-align.
```
