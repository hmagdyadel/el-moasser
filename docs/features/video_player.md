# Interactive Video Player — Complete Technical Documentation

> Feature root: `lib/features/video_player/`
> Reviewed against branch `teacher-sprint`, 2026-07-12.
> Goal: a developer with zero prior context can understand, maintain, debug, and extend this feature from this document alone.

---

## 1. Feature Overview

### Purpose
The app's primary **lesson video player**. Plays HLS videos with **timestamp-gated interactive questions**, **chapters**, **multi-language audio tracks**, a **voice-only** mode, an optional **Lottie intro/watermark**, **bookmarking**, and share/rate. Built on **`better_player_plus`** (ExoPlayer on Android / AVPlayer on iOS).

### Main responsibilities
- Initialize and control an HLS player with custom (non-default) controls.
- Fetch interactive questions separately and pause the video to present them at defined timestamps.
- Handle required/branching questions, forward/backward seeking with question re-scheduling.
- Provide voice-only playback, audio-track switching, chapter navigation, bookmarking.
- Manage fullscreen/orientation and return watch data for point-claiming.

### High-level architecture
```mermaid
flowchart LR
    Screen[VideoPlayerWithBetterPlayerPlus] -->|getVideoData| QC[QuizCubit]
    Screen -->|initializeVideo| Cubit[VideoPlayerCubit]
    Cubit --> BP[better_player_plus Controller]
    Cubit --> Repo[LessonContentsRepo bookmark]
    Cubit -.->|VideoPlayerState.ready + ChangeArguments| Overlay[OverlayWidget]
    Overlay --> Questions[QuestionsVideoWidget]
    Overlay --> Seek[SeekBar]
```
- **Pattern:** Cubit (freezed states) + repository (bookmark only) + the player SDK.
- **Questions come from a separate endpoint** (`getVideoData`), not from the `LearningObjectModel`.

---

## 2. Project Structure

```
lib/features/video_player/
├── data/models/
│   └── change_arguments.dart              # ChangeArguments: the mutable UI/player snapshot
├── logic/
│   ├── video_player_cubit.dart            # ~870 lines — lifecycle, questions, seek, audio, bookmark
│   └── video_player_states.dart(.freezed) # initial / loading / ready / error
└── ui/
    ├── video_player_screen_better_player.dart # Scaffold, fullscreen, fetch questions, state→UI  ← ENTRY
    ├── overlay_widget.dart                 # ~760 lines — custom controls, chapters, intro, sheets
    └── widgets/
        ├── questions_video_widget.dart     # Interactive question cards (required/branching)
        ├── seek_bar.dart                   # Custom seek bar with chapter dividers
        ├── voice_only_widget.dart          # Audio waveform + reuses OverlayWidget
        └── blur_container.dart             # Frosted-glass chrome
```

### Important files
| File | Responsibility |
|---|---|
| `video_player_screen_better_player.dart` | **Entry.** Enters fullscreen, fetches questions via `QuizCubit`, drives `initializeVideo`, maps state → player / voice / error UI, restores system UI on pop, returns `{addPoints, isBookmarked}`. |
| `video_player_cubit.dart` | The engine: builds the data source, listens to player events, schedules questions, handles seek/branching, audio-track switching, bookmark, intro, timers. |
| `overlay_widget.dart` | All custom on-video controls: play/pause, chapters panel, voice-only toggle, audio-language sheet, bookmark, share, seek bar, finished (replay/exit), Lottie intro. |
| `questions_video_widget.dart` | Renders question cards, tracks answers, required/branching/non-required logic, feedback badges. |
| `change_arguments.dart` | Single mutable snapshot passed inside `VideoPlayerState.ready`. |

### Entry point
`VideoPlayerWithBetterPlayerPlus(video: LearningObjectModel)`.

---

## 3. Navigation

### Enter / exit
- **Enter:** via `openLearningObject()` when the LO type contains `"video"`:
  ```dart
  routeName = Routes.videoPlayerScreen; arguments = learningObject;
  final result = await context.pushNamed(routeName, arguments: arguments);
  ```
- **Exit:** `PopScope(canPop: false)` intercepts back, restores system UI, then pops `{'addPoints': true, 'isBookmarked': <bool>}`. `openLearningObject` uses that to claim points + record usage (students).

### Routes involved
| Route | Value | Arg | Builder (`app_router.dart:292`) |
|---|---|---|---|
| `Routes.videoPlayerScreen` | `/videoPlayerScreen` | `LearningObjectModel` | `BlocProvider(create: getIt<VideoPlayerCubit>(), child: VideoPlayerWithBetterPlayerPlus(video))` |

### Navigation flow
```mermaid
flowchart TD
    A[Any LO list / progress] -->|openLearningObject, type=video| B[pushNamed videoPlayerScreen<br/>arg: LearningObjectModel]
    B --> C[VideoPlayerWithBetterPlayerPlus]
    C --> D[enter fullscreen + landscape]
    D --> E[getVideoData via QuizCubit]
    E --> F[initializeVideo → ready]
    F -->|back / finished→exit| G[restore system UI]
    G -->|pop addPoints,isBookmarked| A
    A --> H[claimPoints + addUsage - students]
```

---

## 4. Screen Documentation

Single route; composed of overlay sub-widgets.

### 4.1 VideoPlayerWithBetterPlayerPlus (screen)
- **Purpose:** host + orchestration.
- **UI:** `BlocBuilder<VideoPlayerCubit>` → `initial`/`loading` loaders, `ready` → `Stack[ BetterPlayer | VoiceOnlyWidget, QuestionsVideoWidget ]`, `error` → icon + retry.
- **Business logic:** `_enterFullScreen()` (immersive + landscape) in `initState`; `getQuestion()` fetches `VideoDataResponse` and calls `initializeVideo`; `_restoreSystemUI()` on pop.
- **Interactions:** reads **`QuizCubit`** from context for `getVideoData` (cross-feature); provides its own `VideoPlayerCubit` from the route.

### 4.2 OverlayWidget
- **Purpose:** the entire custom control surface, rendered **as `better_player`'s `overlay`** (and again inside `VoiceOnlyWidget`).
- **UI:** top bar (back, title, chapters, voice-only, audio-language, bookmark, share), center play/pause (or replay/exit when finished), bottom time + `SeekBar`, sliding chapters panel, Lottie intro layer.
- **Business logic:** derives everything from `ChangeArguments`; only shows controls in landscape; drives the Lottie `AnimationController` via a `BlocConsumer` listener; opens the audio-language `showModalBottomSheet`.

### 4.3 QuestionsVideoWidget
- **Purpose:** present a `QuestionGroupModel` when the video pauses at `stopAt`.
- **UI:** stacked question cards (up to 3), progress dots, `HtmlLatexView` body, 2-col answers grid, feedback badge, action buttons.
- **Business logic:** local `userAnswers` + `questionsShowingAnswer`; **required** groups force correct-or-review (`review_with_time` → `goToSecond(backTo)`); **branching** groups seek by `answer.startAt`; **non-required** groups can skip; `continueAfterQuestion()` resumes / drains skipped queue.

### 4.4 VoiceOnlyWidget
- **Purpose:** audio-only presentation. Shows a waveform (`AudioProgressPainter`) bound to the player's position and overlays the same `OverlayWidget`.

### 4.5 SeekBar
- **Purpose:** custom progress bar with chapter dividers, drag/tap seek, and a "committed" drag state so the thumb doesn't snap back before the cubit catches up. Disabled when `canSeek == false` (branching videos).

---

## 5. Architecture & Data Flow

- **State management:** `VideoPlayerCubit extends Cubit<VideoPlayerState>` (freezed). All UI reads a single `ChangeArguments` snapshot inside `ready`.
- **Repository pattern:** only bookmark uses a repo (`LessonContentsRepo.bookmarkItem`); questions come via `QuizCubit → QuizRepo → ApiService.getVideoData`.
- **DI:** `getIt.registerFactory<VideoPlayerCubit>(() => VideoPlayerCubit(getIt()))` — new per screen.
- **API communication:** the player streams HLS directly (with `x-service-key`/`x-api-key` headers); questions/bookmark go through Retrofit `ApiService`.
- **Local storage:** none here. Video quality/autoplay read from `AppSettings`; resume position (`lastPositionSeconds`) is passed in by the caller, not persisted by this feature.

### Data flow
```mermaid
flowchart TD
    subgraph UI
      SC[Screen] --> OV[OverlayWidget]
      OV --> SB[SeekBar]
      SC --> QW[QuestionsVideoWidget]
    end
    subgraph Logic
      CU[VideoPlayerCubit<br/>controller, ChangeArguments,<br/>_currentGroups, _pendingSkippedQuestions]
    end
    subgraph Data
      QC[QuizCubit.getVideoData] --> API1[(interactive-questions)]
      LR[LessonContentsRepo.bookmark] --> API2[(bookmark)]
      BP[better_player controller] --> HLS[(HLS stream)]
    end
    SC -->|initializeVideo| CU
    CU --> BP
    BP -->|events| CU
    CU -->|emit ready + changes| OV
    CU -->|emit ready + changes| QW
    QC --> CU
    CU --> LR
```

---

## 6. API Documentation

### 6.1 Interactive questions / metadata
| Field | Value |
|---|---|
| **Endpoint** | `GET content/api/learning-objects/details/{loId}/interactive-questions` (`ApiConstants.getVideoData`) |
| **Request params** | Path `loId` = `LearningObjectModel.id` |
| **Response** | `VideoDataResponse { List<QuestionGroupModel> questionGroupList, VideoMetadata? videoMetadata }` |
| **Error handling** | `safeApiCall` → `ApiResult`; `QuizCubit.getVideoData` returns `null` on failure (video still plays without questions). |
| **Called from** | `QuizCubit.getVideoData` ← `getQuestion()` in the screen. |
| **UI depends on** | `QuestionsVideoWidget` (questions), `OverlayWidget` (Lottie via `videoMetadata.watermarkPath`). |

### 6.2 Bookmark toggle
| Field | Value |
|---|---|
| **Endpoint** | `LessonContentsRepo.bookmarkItem(learningObjectId)` |
| **Called from** | `VideoPlayerCubit.toggleBookmark` ← overlay bookmark button. |
| **Error handling** | Optimistic update; rollback `isBookmarked` on failure. |
| **UI depends on** | Overlay bookmark icon color + success toast. |

### 6.3 HLS media (headers)
| Field | Value |
|---|---|
| **Source** | `streamingUrl` (video) / `audioStreamUrl` (voice-only), fallback `mediaFile` |
| **Headers** | `x-service-key`, `x-api-key` (hardcoded in `string_constants.dart`), optional `resolution: <n>p` |
| **Error handling** | `BetterPlayerEventType.exception` → `retryDataSource()` after 2 s (unbounded — see §10). |

---

## 7. Models

```mermaid
classDiagram
    class LearningObjectModel {
      +String? id
      +String? name
      +String? streamingUrl
      +String? audioStreamUrl
      +String? mediaFile
      +bool? isBranching
      +bool? isBookmarked
      +int? duration
      +List~ChapterModel~? chapters
    }
    class VideoDataResponse {
      +List~QuestionGroupModel~? questionGroupList
      +VideoMetadata? videoMetadata
    }
    class QuestionGroupModel {
      +int? stopAt
      +int? backTo
      +bool? required
      +bool? branchingQuestion
      +List~QuestionModel~? questions
    }
    class QuestionModel {
      +String? id
      +String? head
      +String? body
      +List~AnswerModel~? answers
    }
    class AnswerModel {
      +String? letter
      +String? answer
      +bool? isCorrect
      +int? startAt
    }
    class ChangeArguments {
      +bool isPlaying
      +bool showControls / showChapters / showIntro / voiceOnly
      +Duration position / duration
      +int? selectedTrackIndex
      +QuestionGroupModel? questionGroupModel
      +bool isBookmarked
    }
    VideoDataResponse --> QuestionGroupModel
    QuestionGroupModel --> QuestionModel
    QuestionModel --> AnswerModel
    ChangeArguments --> QuestionGroupModel
    LearningObjectModel --> "ChapterModel[]"
```

- **`LearningObjectModel`** (from `lesson_contents`) — the route argument: URLs, chapters, `isBranching`, bookmark flag, duration.
- **`QuestionGroupModel`** — a timestamped group: `stopAt` (trigger sec), `backTo` (review sec), `required`, `branchingQuestion`, `questions`.
- **`AnswerModel.startAt`** — for branching, the seek target of a chosen answer.
- **`ChangeArguments`** — the mutable snapshot carried through every `ready` emit.

---

## 8. State Management

### States (freezed)
| State | Meaning |
|---|---|
| `initial` | Before init (loader). |
| `loading` | Building the player (logo + loader). |
| `ready(controller, changes)` | Playing; UI reads `changes` (`ChangeArguments`). |
| `error(message)` | Init/data-source failure; retry button. |

### Key cubit internals
`controller`, `videoData`, `changeArguments`, `_currentGroups`, `_currentIndexStops`, `_pendingSkippedQuestions`, `_blockQuestionsUntilSeconds`, `tracks`, `_hideControlsTimer`, `_userCodeTimer`, `_introHasBeenShown`, `atTheEnd`.

### Transitions
```mermaid
stateDiagram-v2
    [*] --> initial
    initial --> loading: initializeVideo()
    loading --> ready: player built
    loading --> error: exception
    ready --> ready: progress / play / pause / seek / question / track / bookmark
    ready --> loading: toggleVoiceOnly() re-init
    error --> loading: retry
```

### Question scheduling flow (within `ready`)
```mermaid
stateDiagram-v2
    Playing --> QuestionShown: position >= stopAt (pauseForQuestion)
    QuestionShown --> Playing: continueAfterQuestion (queue empty)
    QuestionShown --> QuestionShown: next in group / next skipped
    QuestionShown --> Reviewing: wrong+required → goToSecond(backTo)
    Reviewing --> QuestionShown: reaches stopAt again
    Playing --> Playing: forward seek collects skipped groups
```

---

## 9. Sequence Diagrams

### 9.1 Open + load data
```mermaid
sequenceDiagram
    participant U as User
    participant S as VideoScreen
    participant QC as QuizCubit
    participant API as API
    participant C as VideoPlayerCubit
    participant BP as BetterPlayer
    U->>S: openLearningObject (video)
    S->>S: _enterFullScreen()
    S->>QC: getVideoData(id)
    QC->>API: GET interactive-questions
    API-->>QC: VideoDataResponse
    QC-->>S: questionGroupList + metadata
    S->>C: initializeVideo(video, groups)
    C-->>S: emit loading
    C->>BP: build HLS data source + listener
    C-->>S: emit ready(controller, changes)
```

### 9.2 Play a video + interactive question
```mermaid
sequenceDiagram
    participant BP as BetterPlayer
    participant C as VideoPlayerCubit
    participant OV as OverlayWidget
    participant QW as QuestionsVideoWidget
    participant U as User
    BP-->>C: progress(position)
    alt position >= stopAt
        C->>BP: pause()
        C-->>QW: ready(changes.questionGroupModel)
        U->>QW: select answer + Check
        QW->>QW: show feedback
        alt required & wrong
            QW->>C: goToSecond(backTo)
        else correct / skip / branch
            QW->>C: continueAfterQuestion()
            C->>BP: play()
        end
    else normal
        C-->>OV: ready(position, duration)
    end
```

### 9.3 Failure handling
```mermaid
sequenceDiagram
    participant BP as BetterPlayer
    participant C as VideoPlayerCubit
    participant S as VideoScreen
    BP-->>C: event exception
    C->>BP: retryDataSource() after 2s
    Note over C,BP: loops every 2s (unbounded)
    alt init throws
        C-->>S: emit error(message)
        S-->>S: show retry button → initializeVideo()
    end
```

---

## 10. Weaknesses & Technical Debt

| # | Issue | Type | Location | Why |
|---|---|---|---|---|
| 1 | Hardcoded `x-service-key`/`x-api-key` | Security | `string_constants.dart`, cubit headers | Shipped as constants. |
| 2 | God objects (~870 & ~760 lines) | Maintainability | `video_player_cubit.dart`, `overlay_widget.dart` | Lifecycle + questions + seek + audio + UI all in one place. |
| 3 | Cross-feature coupling to `QuizCubit` | Tight coupling | screen `getQuestion()` | Video reaches into quiz's cubit/models. |
| 4 | Rebuild churn on every `progress` tick | Performance | `_onPlayerEvent` progress → emit `ready` | Overlay + SeekBar rebuild multiple times/sec. |
| 5 | Invisible user-code timer still emits every 10 s | Performance | `_userCodeTimer` / `_moveRandomly` | Overlay UI commented out but timer runs. |
| 6 | Unbounded exception retry | Potential bug | exception handler | Bad URL retries forever, no failure surface. |
| 7 | Brittle audio-switch delays | Potential bug | `_applyAudioTrack` (350/150/100 ms) | Device-timing dependent workaround for ExoPlayer race. |
| 8 | Voice-only re-initializes whole player | Performance | `toggleVoiceOnly → initializeVideo` | Full network re-fetch instead of track switch. |
| 9 | Many force-unwraps | Potential bug | `group.questions!`, `chapters!`, `stopAt!` | Assumes non-null API data. |
| 10 | Dead code + duplicated `SystemChrome` | Maintainability | subtitles/watermark/user-code comments; screen + overlay both restore UI | Iterative development leftovers. |

---

## 11. Improvement Plan

| # | Recommended solution | Benefits | Complexity | Priority |
|---|---|---|---|---|
| 1 | Externalize media secrets/headers | Security | Low | **High** |
| 6 | Bound retries (max + backoff) → error state | No infinite loop, clear failure | Low | **High** |
| 4 | Throttle progress emits to whole-second changes | Fewer rebuilds, smoother UI | Low-Med | **High** |
| 5 | Remove/guard `_userCodeTimer` while UI disabled | Less churn/battery | Low | Medium |
| 9 | Replace force-unwraps with guards/defaults | Fewer crashes | Low-Med | Medium |
| 3 | Fetch questions via a dedicated service/repo injected into `VideoPlayerCubit` | Decouple from quiz | Medium | Medium |
| 2 | Split cubit into PlayerController / QuestionScheduler / AudioTrackManager / BookmarkController; extract overlay sub-widgets | Testability, clarity | High | Medium |
| 7 | Prefer player track-API switching; make delays adaptive/event-driven | Reliable audio switch | Medium-High | Medium |
| 8 | Switch audio rendition without full re-init when master supports it | Faster voice-only | Medium | Low |
| 10 | Delete dead code; centralize system-UI restore in one place | Readability | Low | Low |

---

## 12. Dependencies

**Internal modules / shared code**
- `features/quiz/...` — `QuizCubit.getVideoData`, `VideoDataResponse`, `QuestionGroupModel`, `QuestionModel`, `AnswerModel`.
- `features/lesson_contents/...` — `LearningObjectModel`, `LessonContentsRepo` (bookmark).
- `core/helpers/app_settings.dart` — video quality / autoplay.
- `core/theming/widgets/` — `loader.dart`, `html_latex_view.dart`, `drag_handle.dart`, `share_and_rate_bottom_sheet.dart`, `audio_progress_painter.dart`, `title_text/subtitle_text`.
- `core/constants/string_constants.dart` (`xServiceKeyForVideos`, `xApiKeyForVideos`), `dimensions_constants.dart`, `color_manager.dart`, `helpers/extensions.dart` (`toHMS`).

**External packages**
- `better_player_plus`, `wakelock_plus`, `lottie`, `flutter_bloc`, `freezed_annotation`, `flutter_svg`, `easy_localization`, `flutter_screenutil`.

---

## 13. Complete Feature Flow

```mermaid
flowchart TD
    U[User taps video LO] --> OLO[openLearningObject]
    OLO -->|pushNamed| SC[VideoPlayerWithBetterPlayerPlus]
    SC --> FS[enter fullscreen/landscape]
    SC --> GQ[QuizCubit.getVideoData]
    GQ --> API1[(interactive-questions API)]
    API1 --> VD[VideoDataResponse]
    VD --> INIT[VideoPlayerCubit.initializeVideo]
    INIT --> DS[BetterPlayerDataSource HLS + headers]
    DS --> HLS[(HLS stream)]
    INIT --> READY[emit ready + ChangeArguments]
    READY --> OV[OverlayWidget controls]
    READY --> QW[QuestionsVideoWidget]
    BP[player events] --> PROG[progress/play/pause/finished]
    PROG -->|stopAt| PQ[pauseForQuestion]
    PQ --> QW
    QW -->|answer| BRANCH{required? branching?}
    BRANCH -->|wrong+required| REV[goToSecond backTo]
    BRANCH -->|correct/skip/branch| CONT[continueAfterQuestion → play]
    OV -->|bookmark| BM[toggleBookmark → LessonContentsRepo]
    OV -->|voice-only| VO[toggleVoiceOnly → re-init]
    OV -->|audio lang| AT[selectTrack → _applyAudioTrack]
    OV -->|chapters/seek| SK[seekToPosition/goToSecond]
    SC -->|back/exit| POP[restore UI + pop addPoints,isBookmarked]
    POP --> CLAIM[claimPoints + addUsage - students]
```

---

## 14. Developer Notes

- **Questions ≠ LearningObjectModel.** They come from `getVideoData`. If that call fails the video plays with **no** questions — test both paths.
- **`QuizCubit` must be in the tree** above `videoPlayerScreen`, or `getQuestion()` throws. This is an implicit contract.
- **Seek guard (`_blockQuestionsUntilSeconds`)** exists because stale `progress` events arrive at the OLD position right after a backward seek and would instantly re-trigger the question. Don't remove it.
- **Forward vs backward seek differ:** forward collects `_pendingSkippedQuestions` and shows them one-by-one; backward re-arms the stop index and sets the guard. `_currentIndexStops` is the cursor into `_currentGroups`.
- **Lottie intro plays once** (`_introHasBeenShown`), the video stays paused during it, and `isPlaying` is owned by the overlay's `AnimationController`, not the player.
- **`canSeek = !isBranching`** disables the seek bar AND chapter seeking for branching videos — intentional.
- **Audio-track switching** is a carefully sequenced pause→delay→setAudioTrack→seek→re-apply→play to dodge an ExoPlayer decoder buffer race after 2+ switches; `_targetAudioTrackIndex` cancels superseded calls.
- **Always restore system UI on exit** (`_restoreSystemUI`) — there are deliberate ~150 ms delays for Samsung/OneUI. New exit paths must call it.
- **Return contract:** the screen pops `{addPoints, isBookmarked}`; `openLearningObject` depends on this shape for point claiming.
- **Common pitfalls:** editing the progress handler and adding extra `emit`s (rebuild storms); assuming non-null question/chapter data; forgetting `WakelockPlus.disable()`/`disposePlayer()` on new exits; the unbounded exception retry masking real failures.
```
