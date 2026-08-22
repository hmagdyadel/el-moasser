# Technical Documentation — Chatbot, Video Player & Reels

> Hand-over documentation for the **Chatbot (AI "Zaki")**, **Interactive Video Player**, and **Reels** features of the El-Moasser app.
> Audience: a new developer with no prior context who must understand, maintain, and extend these features.
> Last reviewed against branch `teacher-sprint`, 2026-07-12.

---

## 0. Shared conventions (read first)

| Concern | How this project does it |
|---|---|
| State management | `flutter_bloc` **Cubit**. Some states are plain sealed classes (`chat`), some are `freezed` unions (`reels`, `video_player`). |
| Networking | Two styles: **Retrofit + Dio** (`ApiService`, endpoints in `api_constants.dart`) wrapped by `safeApiCall` → `ApiResult<T>`. The chatbot is the **exception** — it talks raw `http` for SSE streaming. |
| DI | `get_it` (`lib/core/di/dependency_injection.dart`). `registerFactory` = new per use; `registerLazySingleton` = one shared instance. |
| Routing | Named routes in `lib/core/routing/routes.dart`, built in `lib/core/routing/app_router.dart` (`onGenerateRoute`). Arguments passed via `context.pushNamed(route, arguments: …)`. |
| Localization | `easy_localization` — `"key".tr()`, RTL/LTR aware (`context.locale.languageCode == 'ar'`). |
| Sizing/theme | `flutter_screenutil` (`.w/.h/.sp`), constants in `dimensions_constants.dart`, colors in `color_manager.dart`. |

---

## 1. Chatbot ("Zaki" AI tutor)

### 1.1 What it does
A per-subject AI chat assistant. The student picks a subject, opens the chat, and asks questions by **text, scanned image (document scanner), or voice**. The assistant replies via a **Server-Sent Events (SSE) stream** that is rendered token-by-token with a typewriter effect. Replies can include **graded-question cards** rendered as HTML/LaTeX.

### 1.2 File map
```
lib/features/chat_bot/
├── data/
│   ├── models/chat_message.dart      # ChatMessage + HistoryModel
│   └── repo/chat_repo.dart           # Raw HTTP SSE client + stream event types
├── logic/
│   ├── chat_cubit.dart               # Orchestration, in-memory message list, base64
│   └── chat_states.dart              # ChatInitial/Streaming/Loaded/Error/…
└── ui/
    ├── chat_screen.dart              # Scaffold, input bar, mic/send, image preview
    ├── chat_container_widget.dart    # Background + message list host
    ├── guest_widget.dart             # Shown to unauthenticated users
    └── widgets/
        ├── chat_message_widget.dart      # Bubble list, typewriter, typing dots
        ├── chat_head_widget.dart         # Subject header + greeting
        ├── chat_voice_recorder_widget.dart  # record → preview → send
        ├── chat_image_picker_sheet.dart     # cunning_document_scanner wrapper
        ├── chat_image_bubble.dart / chat_voice_bubble.dart / chat_fullscreen_image.dart
        └── animated_ai_icon.dart
```

### 1.3 Navigation & wiring
- **Route:** `Routes.chatScreen` (`"/chatScreen"`).
- **Entry points:** `subject_details_screen.dart` and `t_subject_details_screen.dart`, shown only when `subject.aiChatId != null`:
  ```dart
  context.pushNamed(Routes.chatScreen, arguments: widget.subject); // arg = SubjectModel
  ```
- **Route builder** (`app_router.dart:372`) creates a **new** `ChatCubit` per navigation:
  ```dart
  BlocProvider(create: (_) => getIt<ChatCubit>(), child: ChatScreen(subject: subject))
  ```
- **DI** (`dependency_injection.dart:414`): `ChatRepo` = lazySingleton, `ChatCubit` = **factory**.
- The subject's `aiChatId` becomes the API `lesson_id`.

### 1.4 Data flow (text/image/voice send)
1. `ChatScreen._send` (or `_onVoiceSend`) → `ChatCubit.sendMessage(query, lessonId, image?, audio?)`.
2. Cubit builds `history` from prior non-empty messages, appends the user's `ChatMessage`, then a **blank AI bubble** with `isStreaming: true`, and emits `ChatStreaming`.
3. Images/audio are converted to base64 (`fileToBase64`, images compressed to < 5 MB via `flutter_image_compress`).
4. `ChatRepo.sendMessage` opens a raw `http.Request('POST', …/ask-stream-with-history)` and yields a `Stream<ChatStreamEvent>` parsed from `data: …` SSE lines.
5. Cubit maps events: `content` → `_appendToken` (append + emit `ChatStreaming`), `graded_question` → `_appendGradedQuestion` (concatenate HTML, mark `gradedQuestion`), `done` → `_finalise` (emit `ChatLoaded`), errors → `_handleError` (removes blank bubble, emits `ChatError` then `ChatLoaded`).

### 1.5 API contract
- **Endpoint (hardcoded):** `POST https://chatbot.api.gps.com.eg/ask-stream-with-history`
- **Headers:** `content-type: application/json`, `app-id: eg.com.gps.app`, `x-api-key: <hardcoded>`, `Authorization: <UserUtilities().serverToken>`.
- **Body:** `{ query, lesson_id, use_hybrid: true, history: [{role, content}], image_base64?, audio_base64? }`.
- **SSE response lines:** `data: {"type":"content","content":"…"}` | `{"type":"graded_question","html":"…","text":"…"}` | `{"type":"done"}`. Malformed lines are silently skipped.

### 1.6 State & models
- **States** (`chat_states.dart`): `ChatInitial`, `ChatStreaming(messages)`, `ChatLoaded(messages)`, `ChatError(message)`, plus **two currently-unused** states: `ChatEmptyInput`, `ChatMediaUploading`.
- **`ChatMessage`**: `text, isUser, timestamp, isStreaming, type {text|image|voice|gradedQuestion}, mediaPath, voiceDurationMs, history`.
- **`HistoryModel`**: `{role, content}` — conversation memory sent with each request.

### 1.7 UI notes
- **Input bar:** text field + attach icon (opens native document scanner via `cunning_document_scanner`, camera+gallery) + a combined **Send/Mic** button. Empty text + no image → button is a mic (long-press to record); otherwise it's Send.
- **Voice recorder** (`chat_voice_recorder_widget.dart`): `record` package records AAC/m4a to temp dir, previews with a mini-waveform + `just_audio` scrub, requires ≥ 1 s. Requests mic permission.
- **Rendering** (`chat_message_widget.dart`): user bubbles left, AI right (with avatar). AI text uses a **typewriter Timer (50 ms)**; a lightweight custom parser only handles `**bold**` and Arabic direction detection. Graded questions render via `HtmlLatexView`. Includes a 3-dot typing indicator and blinking cursor.
- **Guest mode:** unauthenticated users get `GuestChatWidget` (feature teaser + login button); `WakelockPlus` keeps the screen awake while chatting.

### 1.8 Known issues / weak points
1. **Secrets in source.** Base URL, `x-api-key`, and `app-id` are hardcoded in `chat_repo.dart` / `string_constants.dart`. Should move to build-time env / secure config.
2. **No conversation persistence.** `ChatCubit` is a factory and keeps `_messages` in memory only — leaving the screen loses history. No local cache or server-side thread id reused.
3. **No "stop generation".** An in-flight SSE stream can't be cancelled from the UI; only a new send cancels the previous subscription.
4. **Errors are nearly silent.** `_handleError` emits `ChatError` then immediately `ChatLoaded`, and the UI's `BlocConsumer` doesn't surface a toast — the user just sees the blank bubble vanish.
5. **ScrollController ownership bug.** `ChatScreen` creates `_scrollController` and passes it down, but `ChatMessageWidget.dispose()` calls `_scrollController.dispose()` on it. The child disposes a controller it doesn't own — fragile if the tree ever rebuilds with the controller reused.
6. **Main-isolate base64/compression.** `fileToBase64` reads + encodes + compresses on the UI isolate; large images can jank. Compressed temp files are never cleaned up.
7. **Dead code.** Commented-out media-upload methods in `chat_repo.dart`, commented mic long-press handlers in `chat_screen.dart`, and two unused states.
8. **Limited markdown.** Plain-text replies only render `**bold**`; lists/code/headings aren't styled (graded-question HTML is the exception).

### 1.9 Suggested improvements
- Externalize secrets; add token refresh handling for `Authorization`.
- Persist threads (local DB or backend thread id) and add a cancel/stop button (expose `_streamSub.cancel()`).
- Surface stream errors with a retry affordance; keep the failed user message for resend.
- Fix controller ownership (dispose in the widget that creates it).
- Move base64/compression to an isolate (`compute`) and delete temp files after send.
- Replace the hand-rolled markdown parser with a proper markdown widget for consistency with `HtmlLatexView`.

---

## 2. Interactive Video Player

### 2.1 What it does
Plays HLS lesson videos with **interactive, timestamp-gated questions**, chapters, multi-language audio tracks, a **voice-only** mode, an optional **Lottie intro/watermark**, bookmarking, and share/rate. Built on **`better_player_plus`** (ExoPlayer/AVPlayer). It is the app's primary learning-object player and is separate from the Reels player.

### 2.2 File map
```
lib/features/video_player/
├── data/models/change_arguments.dart      # Mutable UI/player snapshot (ChangeArguments)
├── logic/
│   ├── video_player_cubit.dart            # ~870 lines: player lifecycle, questions, seek, audio
│   └── video_player_states.dart           # freezed: initial/loading/ready/error
└── ui/
    ├── video_player_screen_better_player.dart  # Scaffold, fullscreen, fetch questions, state→UI
    ├── overlay_widget.dart                 # ~760 lines: custom controls, chapters, intro, sheets
    └── widgets/
        ├── questions_video_widget.dart     # Interactive question cards (required/branching)
        ├── seek_bar.dart                   # Custom progress bar w/ chapter markers
        ├── voice_only_widget.dart          # Audio waveform view
        └── blur_container.dart             # Frosted-glass control chrome
```

### 2.3 Navigation & wiring
- **Route:** `Routes.videoPlayerScreen` (`"/videoPlayerScreen"`), arg = `LearningObjectModel`.
- **Entry point:** `openLearningObject()` (`core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart`) routes here when `typeName.contains('video')`.
- **Route builder** (`app_router.dart:292`): `BlocProvider(create: (_) => getIt<VideoPlayerCubit>(), child: VideoPlayerWithBetterPlayerPlus(video: args))`. `VideoPlayerCubit` = **factory**.
- **Cross-feature dependency:** the screen calls `context.read<QuizCubit>().getVideoData(id)` — **`QuizCubit` must already be provided** above this route.
- **On exit:** pops `{'addPoints': true, 'isBookmarked': …}`; `openLearningObject` then claims points and records usage (students only).

### 2.4 Startup flow
1. `initState` → `_enterFullScreen()` (immersive + landscape) → `getQuestion()`.
2. `getQuestion` → `quizCubit.getVideoData(video.id)` → `VideoDataResponse { questionGroupList, videoMetadata }`, stored on the cubit.
3. `cubit.initializeVideo(video, questionGroups)`:
   - Chooses URL: `voiceOnly ? audioStreamUrl : streamingUrl` (fallback `mediaFile`).
   - Reads quality from `AppSettings.getVideoQuality()` (adds `resolution: <n>p` header unless `auto`).
   - Sets headers `x-service-key` / `x-api-key` (**hardcoded** in `string_constants.dart`).
   - Builds `BetterPlayerDataSource` (HLS), disables built-in controls (custom `OverlayWidget` used instead), attaches an event listener.
   - Handles a **once-only Lottie intro** when `videoMetadata.watermarkPath` ends in `.json`.

### 2.5 Interactive-question engine (the core complexity)
- **Model:** `QuestionGroupModel { stopAt, backTo, required, branchingQuestion, questions[] }` (from `getVideoData`, **not** from `LearningObjectModel`).
- **Trigger:** on each `progress` event, if `position.inSeconds >= groups[_currentIndexStops].stopAt`, `pauseForQuestion` pauses playback and surfaces `QuestionsVideoWidget`.
- **Required vs non-required:** required groups block progress until answered correctly (wrong → `review_with_time` seeks back to `backTo`); non-required can be skipped.
- **Branching questions:** the chosen answer's `startAt` seeks the video (choose-your-path).
- **Forward seek:** `seekToPosition` collects every question group skipped between current and target into `_pendingSkippedQuestions` and shows them one-by-one before resuming.
- **Backward seek:** `goToSecond` re-arms the stop index and sets `_blockQuestionsUntilSeconds` (a guard so stale `progress` events at the old position don't instantly re-trigger the question).

### 2.6 Other capabilities
- **Voice-only mode:** `toggleVoiceOnly` re-initializes the player with the audio URL and shows `VoiceOnlyWidget` (waveform via `AudioProgressPainter`).
- **Multi-audio tracks:** `selectTrack` → `_applyAudioTrack` runs a careful pause → 350 ms delay → `setAudioTrack` → `seekTo` → re-apply → play sequence to dodge an ExoPlayer decoder buffer-ownership race on rapid switches (guarded by `_targetAudioTrackIndex`).
- **Chapters:** side panel; tapping seeks to `chapter.startTime`. `SeekBar` draws chapter dividers. `canSeek = !isBranching`.
- **Bookmark:** `toggleBookmark` — optimistic update with rollback via `LessonContentsRepo`.
- **Controls auto-hide:** `_hideControlsTimer` (5 s).
- **Anti-piracy user-code overlay:** `_userCodeTimer` moves a code every 10 s (`_moveRandomly`) — but the overlay widget itself is **commented out**, so the timer currently just emits state with no visible effect.

### 2.7 State & `ChangeArguments`
- **States** (freezed): `initial`, `loading`, `ready(controller, changes)`, `error(message)`.
- **`ChangeArguments`** is the single mutable snapshot carried in `ready`: `isPlaying, showControls, showLogo, showChapters, showIntro, voiceOnly, position, duration, selectedTrackIndex, questionGroupModel, isBookmarked, userCodePosition`. `copyWith(clearQuestions: true)` nulls the active question group.

### 2.8 Known issues / weak points
1. **Secrets in source** (`x-service-key`, `x-api-key`).
2. **God objects.** `video_player_cubit.dart` (~870 lines) and `overlay_widget.dart` (~760 lines) mix lifecycle, question logic, seeking, audio, bookmarking, and UI — hard to test and reason about.
3. **Cross-feature coupling.** Depends on `QuizCubit` being in the tree for `getVideoData`; the video feature reaches into the quiz feature's models and cubit.
4. **Rebuild churn.** Every `progress` tick emits `VideoPlayerState.ready`, re-running the large `OverlayWidget` builder and `SeekBar`. The `_userCodeTimer` also emits every 10 s for an invisible overlay.
5. **Blind retry loop.** `exception` events retry the data source every 2 s indefinitely — a permanently bad URL loops forever with no user-facing failure.
6. **Brittle audio switching.** Fixed magic-number delays (350/150/100 ms) are device-timing dependent.
7. **Voice-only cost.** Toggling re-initializes the whole player (fresh network fetch) instead of switching the existing audio rendition.
8. **Null-safety risk.** Many force-unwraps (`group.questions!`, `chapters!`, `stopAt!`).
9. **Dead code / duplication.** Commented subtitle config, watermark logic, user-code overlay; `SystemChrome` restore logic duplicated in both screen and overlay.
10. **Question widget double-build.** State reset via `addPostFrameCallback(setState)` when a new group appears.

### 2.9 Suggested improvements
- Externalize secrets and headers.
- Split the cubit into collaborators: `PlayerController` (lifecycle), `QuestionScheduler` (stopAt/seek/branching), `AudioTrackManager`, `BookmarkController`. Extract overlay sub-widgets.
- Throttle `progress`-driven emits (e.g. only when the visible second changes) and gate `SeekBar` on second-granularity to cut rebuilds. Remove/guard the user-code timer while its UI is disabled.
- Bound the exception retry (max attempts + backoff) and show an error state after that.
- Prefer switching the audio track via the player's track API without a full re-init for voice-only if the backend exposes an audio rendition in the same HLS master.
- Replace force-unwraps with defensive defaults.

---

## 3. Reels

### 3.1 What it does
Instagram/TikTok-style short vertical videos. A horizontal row of **circular story thumbnails** appears on the home screens; tapping one opens a **full-screen vertical `PageView`** that autoplays each reel, tracks viewed state, supports infinite scroll, and can show an optional call-to-action button.

### 3.2 File map
```
lib/features/reels/
├── data/
│   ├── reels_repo.dart        # getReels (+ large mock dataset), makeReelsAsViewed
│   ├── reels_response.dart    # ReelsResponse, ReelsModel, MetaDataModel, ButtonConfigModel
│   └── reels_response.g.dart  # generated JSON
├── logic/
│   ├── reels_cubit.dart       # pagination, mark-as-read, sort/reorder
│   └── reels_states.dart(.freezed)  # initial/loading/empty/loadingMore/error/success
└── ui/
    ├── reels_list.dart        # horizontal story-circles row (home)
    └── reel_details.dart      # full-screen vertical PageView player
```

### 3.3 Navigation & wiring
- **`ReelsList`** is embedded in the home screens (`student_home`, `teacher_home`, `parents_home`) and `subjects_grid`. Each calls `context.read<ReelsCubit>().getReels()` on load.
- Tapping a thumbnail: `context.pushNamed(Routes.reelDetails, arguments: index)` where **arg is the `int` list index**. On return it calls `reelsCubit.reorderReels()`.
- **Route builder** (`app_router.dart:207`): `ReelDetails(reelIndex: args)` — **no `BlocProvider`**. `ReelDetails` grabs `getIt<ReelsCubit>()` directly.
- **DI:** `ReelsRepo` and `ReelsCubit` are **both `lazySingleton`**, and `ReelsCubit` is also provided app-wide in `el_moasser.dart`. This shared-singleton design is what makes index-based navigation work — the list and the details screen operate on the **same** `reels` list.

### 3.4 API contract
- **Feed:** `GET content/api/reels/feed?currentPage=<n>&perPage=<n>` → `ReelsResponse { items: ReelsModel[], meta: MetaDataModel }`.
- **Mark viewed:** `POST content/api/reels/{reelId}/viewed`.
- **`ReelsModel`:** `id, title, description, code, buttonConfig{title, actionUrl, modelId, buttonTypeId, isInternal}, videoUrl, thumbnailUrl, isViewed`.

### 3.5 Cubit behavior (`reels_cubit.dart`)
- `pageSize = 8`. `getReels()` resets to page 1; `loadMoreReels()` appends and increments **only on success**. `hasMore` derived from returned count vs `pageSize`.
- `markAsRead(index)` sets `isViewed = true` on the model **without emitting** (comment: avoid rebuilds during playback) and fires `saveAsReed` (fire-and-forget POST).
- `sortReelsByViewed()` / `reorderReels()` move viewed reels to the end (unread first). `reorderReels` emits `loading()` then `success()`.

### 3.6 UI notes
- **`ReelsList`:** horizontal `ListView` of circular thumbnails; **blue border = unread, grey = read**. `Skeletonizer` shimmer while loading; infinite scroll at 80% extent; empty state → `SizedBox.shrink()`. Tablet vs phone sizing via `DeviceUtilities`.
- **`ReelDetails`:** vertical `PageView`. Uses the **`video_player`** package (note: *different engine from the main Video Player*). Keeps a sliding window of **3 controllers** (`index-1, index, index+1`) and disposes distant ones (`_cleanupDistantControllers`). Page changes debounce **300 ms** before initializing. Shows a blurred thumbnail background, gradient overlay, tap-to-play/pause, an error+retry card, title, expandable description (readMore/readless), and an optional `GoButton` from `buttonConfig`.
- **CTA button:** external links (`isInternal == false`) open via `url_launcher`; **internal actions are an unimplemented TODO** (`debugPrint("Internal action should be handle")`).

### 3.7 State
Freezed union: `initial`, `loading`, `empty`, `loadingMore`, `error(ApiErrorModel)`, `success(data)`.

### 3.8 Known issues / weak points
1. **Mock data is schema-mismatched.** The `_getMockData` map uses `video / imageUrl / isRead / descriptions / title-as-map / hasBtn`, but the generated `fromJson` expects `videoUrl / thumbnailUrl / isViewed / description / title (String) / buttonConfig`. If `useMockData` is ever flipped to `true`, most fields parse to `null` and the player breaks. (Currently `useMockData = false`, so this is latent.)
2. **Unimplemented internal CTA.** Internal button actions do nothing.
3. **Force-unwraps.** `reel.thumbnailUrl!` and `reel.videoUrl!` will crash if the API returns null.
4. **Two video engines.** Reels use `video_player`; the main feature uses `better_player_plus` — duplicated concerns, larger binary, inconsistent behavior.
5. **`error` state not handled in the list.** `ReelsList` only branches on loading/empty/loadingMore; an error renders nothing (silent failure).
6. **Shared-singleton pagination race.** Both `ReelsList` (`loadMoreReels`) and `ReelDetails` (`_loadMoreReels`) advance the same singleton `_currentPage`; concurrent scrolling could double-advance or race. No mutex beyond the `_isLoadingMore` flag.
7. **`reorderReels` flashes the row.** Emitting `loading()` on return from details rebuilds the whole story row.
8. **No thumbnail/video caching.** `Image.network` without a cache manager; only ±1 video is preloaded.
9. **Fire-and-forget viewed sync.** `saveAsReed` has no retry; viewed state may not persist if the request fails.

### 3.9 Suggested improvements
- Fix or delete the mock dataset (align keys with `ReelsModel` or drop `useMockData`).
- Implement (or explicitly stub with UX) the internal CTA action.
- Replace force-unwraps with guards; skip reels missing `videoUrl`/`thumbnailUrl`.
- Consolidate on **one** video engine across Reels and the main player.
- Handle the `error` state in `ReelsList` (retry affordance).
- Centralize pagination in the cubit with a single guard so list and details can't race; consider passing the reel **id** instead of a raw index to decouple from list ordering.
- Add `cached_network_image` for thumbnails and widen the preload window; add view-duration analytics.

---

## 4. Quick reference — routes, DI, endpoints

| Feature | Route (`routes.dart`) | Arg | Cubit registration | Key endpoint(s) |
|---|---|---|---|---|
| Chatbot | `chatScreen` | `SubjectModel` | `ChatCubit` **factory** | `POST …/ask-stream-with-history` (SSE, external host) |
| Video Player | `videoPlayerScreen` | `LearningObjectModel` | `VideoPlayerCubit` **factory** | `GET content/api/learning-objects/details/{loId}/interactive-questions` |
| Reels | `reelDetails` | `int` (list index) | `ReelsCubit` **singleton** | `GET content/api/reels/feed`, `POST content/api/reels/{id}/viewed` |

## 5. Cross-cutting technical notes for a new developer
- **Secrets** for chat and video are hardcoded in `lib/core/constants/string_constants.dart` and `chat_repo.dart`. Treat these as a rotation/security follow-up, not a pattern to copy.
- **Two players, two packages:** don't assume Reels and the lesson player share code — they don't.
- **The chatbot bypasses `ApiService`/Retrofit** because it needs raw SSE streaming; keep that in mind before "standardizing" its networking.
- **`ReelsCubit` is global state.** Anything that calls `getReels()` mutates the same list every entry point sees.
- **Video questions come from `getVideoData`, not the `LearningObjectModel`.** The LO only provides URLs, chapters, `isBranching`, resume position, etc.
- **Fullscreen/orientation** for the video player is toggled manually with `SystemChrome`; ensure `_restoreSystemUI()` runs on every exit path (there are device-specific delays for Samsung/OneUI).
```
