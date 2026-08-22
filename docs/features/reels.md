# Reels — Complete Technical Documentation

> Feature root: `lib/features/reels/`
> Reviewed against branch `teacher-sprint`, 2026-07-12.
> Goal: a developer with zero prior context can understand, maintain, debug, and extend this feature from this document alone.

---

## 1. Feature Overview

### Purpose
Short **vertical videos** in an Instagram/TikTok style. A horizontal row of **circular story thumbnails** appears on the home screens; tapping one opens a **full-screen vertical `PageView`** that autoplays each reel, tracks viewed state, supports infinite scroll, and can show an optional call-to-action button.

### Main responsibilities
- Fetch a paginated reels feed and show story-circle thumbnails on home.
- Play reels full-screen in a swipeable vertical pager.
- Track/persist "viewed" state and reorder unread-first.
- Preload adjacent videos and dispose distant ones to bound memory.

### High-level architecture
```mermaid
flowchart LR
    List[ReelsList - home] -->|getReels/loadMore| Cubit[ReelsCubit]
    List -->|pushNamed reelDetails index| Details[ReelDetails]
    Details -->|getIt singleton| Cubit
    Cubit --> Repo[ReelsRepo]
    Repo --> API[(content/api/reels)]
    Details --> VP[video_player controllers]
```
- **Pattern:** Cubit (freezed states) + Repository + Retrofit `ApiService`.
- **Key design:** `ReelsCubit` is a **singleton** shared by the list and the details screen, so navigation passes only a **list index**.
- **Player:** uses the **`video_player`** package (different engine from the main Video Player feature).

---

## 2. Project Structure

```
lib/features/reels/
├── data/
│   ├── reels_repo.dart          # getReels (+ large mock dataset), makeReelsAsViewed
│   ├── reels_response.dart      # ReelsResponse, ReelsModel, MetaDataModel, ButtonConfigModel
│   └── reels_response.g.dart    # generated JSON (source of truth for field names)
├── logic/
│   ├── reels_cubit.dart         # pagination, mark-as-read, sort/reorder
│   └── reels_states.dart(.freezed) # initial/loading/empty/loadingMore/error/success
└── ui/
    ├── reels_list.dart          # horizontal story-circles row (home)  ← ENTRY (embedded)
    └── reel_details.dart        # full-screen vertical PageView player  ← route
```

### Important files
| File | Responsibility |
|---|---|
| `reels_list.dart` | Home widget: circular thumbnails, unread/read borders, skeleton loader, infinite scroll, tap → `reelDetails`. |
| `reel_details.dart` | Full-screen vertical `PageView`; manages a sliding window of `VideoPlayerController`s, blurred background, overlay UI, CTA button, load-more. |
| `reels_cubit.dart` | Feed pagination, `markAsRead` + `saveAsReed`, `sortReelsByViewed`, `reorderReels`. |
| `reels_repo.dart` | `getReels` (real via `ApiService`, or mock), `makeReelsAsViewed`. Holds a big mock dataset (currently off). |
| `reels_response.dart(.g.dart)` | Models + JSON. **The `.g.dart` field names are authoritative** (mock uses different keys — see §10). |

### Entry point
`ReelsList()` embedded in `home_screen` (student), `teacher_home_screen`, `parents_home_screen`, and `subjects_grid`. The full-screen experience is the `reelDetails` route.

---

## 3. Navigation

### Enter / exit
- **Enter list:** `ReelsList` is placed on home screens; each calls `context.read<ReelsCubit>().getReels()` on build.
- **Enter details:** tap a thumbnail →
  ```dart
  context.pushNamed(Routes.reelDetails, arguments: index) // arg = int (list index)
      .then((_) => reelsCubit.reorderReels());
  ```
- **Exit details:** `XButton`/back pops; on return the list calls `reorderReels()` (moves viewed reels to the end).

### Routes involved
| Route | Value | Arg | Builder (`app_router.dart:207`) |
|---|---|---|---|
| `Routes.reelDetails` | `/reelDetails` | `int` (index) | `ReelDetails(reelIndex: args)` — **no BlocProvider**; grabs `getIt<ReelsCubit>()` directly |

> `ReelsCubit` is also registered in the app-wide `MultiBlocProvider` (`el_moasser.dart`) and as a `lazySingleton` in DI, so every entry point shares one instance and one `reels` list.

### Navigation flow
```mermaid
flowchart TD
    H[Home screen] --> RL[ReelsList: getReels]
    RL -->|tap thumbnail index i| RD[pushNamed reelDetails, arg=i]
    RD --> PV[ReelDetails vertical PageView]
    PV -->|swipe| MARK[markAsRead + preload ±1]
    PV -->|near end| LM[loadMoreReels]
    PV -->|back| BACK[pop]
    BACK --> RO[reorderReels: unread first]
    RO --> RL
```

---

## 4. Screen Documentation

### 4.1 ReelsList (home widget)
- **Purpose:** entry surface — a horizontal strip of circular reel thumbnails.
- **UI components:** `BlocBuilder<ReelsCubit>`; `Skeletonizer` shimmer while `loading`; circular `Image.network` thumbnails with **blue border (unread)** / **grey border (read)**; trailing `CircularProgressIndicator` while more load; `empty` → `SizedBox.shrink()`.
- **Business logic:** own `ScrollController` triggers `loadMoreReels()` at 80% extent; tablet vs phone sizing (`DeviceUtilities`); tap navigates and refreshes ordering on return.
- **Interactions:** pushes `ReelDetails`; shares the singleton `ReelsCubit`.

### 4.2 ReelDetails (full-screen route)
- **Purpose:** immersive vertical reel player.
- **UI components:** vertical `PageView.builder`; per-page `Stack` of blurred thumbnail background + dark scrim + `VideoPlayer` + loading/play/error overlays + top bar (close + "reels") + bottom info (title, optional `GoButton`, expandable description) + load-more `Loader`.
- **Business logic:**
  - `_controllers` map + `_activePageIndex`; only the active page hosts a `VideoPlayer`.
  - `_initializeVideoForIndex` builds a `VideoPlayerController.networkUrl`, 10 s init timeout, loop + volume, plays if active; on error stores a per-index message with Retry.
  - `_cleanupDistantControllers` keeps only `{i-1, i, i+1}`.
  - `_onPageChanged` pauses current, **debounces 300 ms**, then inits current (+ next), marks read, triggers load-more near the end.
  - CTA `GoButton`: external (`isInternal == false`) → `url_launcher`; **internal → TODO (unimplemented)**.
- **Interactions:** reads/mutates the singleton `ReelsCubit` (`reels`, `markAsRead`, `loadMoreReels`, `hasMore`).

---

## 5. Architecture & Data Flow

- **State management:** `ReelsCubit extends Cubit<ReelsStatus>` (freezed). Holds `reels`, `_currentPage`, `hasMore`, `_isLoadingMore`.
- **Repository pattern:** `ReelsRepo extends BaseRepository`; `safeApiCall(() => _apiService.getReels(...))` → `ApiResult<ReelsResponse>`.
- **Dependency Injection** (`dependency_injection.dart`):
  ```dart
  getIt.registerLazySingleton<ReelsRepo>(() => ReelsRepo(getIt()));
  getIt.registerLazySingleton<ReelsCubit>(() => ReelsCubit(getIt())); // shared
  ```
- **API communication:** Retrofit `ApiService` (`getReels`, `makeReelsAsViewed`).
- **Local storage:** none. Viewed state lives on the in-memory model + a fire-and-forget POST.

### Data flow
```mermaid
flowchart TD
    subgraph UI
      RL[ReelsList]
      RD[ReelDetails]
    end
    subgraph Logic
      C[ReelsCubit<br/>reels, _currentPage, hasMore]
    end
    subgraph Data
      R[ReelsRepo]
      API[(content/api/reels)]
    end
    RL -->|getReels/loadMore| C
    RD -->|markAsRead/loadMore| C
    C -->|getReels| R
    R --> API
    API --> R
    R -->|ApiResult ReelsResponse| C
    C -->|emit ReelsStatus| RL
    C -.->|shared list read directly| RD
```

---

## 6. API Documentation

### 6.1 Reels feed
| Field | Value |
|---|---|
| **Endpoint** | `GET content/api/reels/feed` (`ApiConstants.getReels`) |
| **Request params** | `@Query currentPage:int`, `@Query perPage:int` (`pageSize = 8`) |
| **Response** | `ReelsResponse { List<ReelsModel> items, MetaDataModel meta }` |
| **Error handling** | `safeApiCall` → `ApiResult`; cubit emits `ReelsStatus.error(ApiErrorModel)` (⚠ **`ReelsList` does not render it** — see §10). |
| **Called from** | `ReelsRepo.getReels` ← `ReelsCubit.getReels` / `loadMoreReels`. |
| **UI depends on** | `ReelsList` (thumbnails), `ReelDetails` (player). |

### 6.2 Mark reel as viewed
| Field | Value |
|---|---|
| **Endpoint** | `POST content/api/reels/{reelId}/viewed` (`ApiConstants.makeReelsAsViewed` + `{reelId}/viewed`) |
| **Request params** | Path `reelId` |
| **Response** | `ReelsResponse` (ignored) |
| **Error handling** | Fire-and-forget; only `debugPrint` on failure — **no retry** (see §10). |
| **Called from** | `ReelsCubit.saveAsReed` ← `markAsRead` (on open + each page change). |
| **UI depends on** | Border color (unread/read) next session. |

---

## 7. Models

```mermaid
classDiagram
    class ReelsResponse {
      +List~ReelsModel~? items
      +MetaDataModel? meta
    }
    class ReelsModel {
      +String? id
      +String? title
      +String? description
      +String? code
      +ButtonConfigModel? buttonConfig
      +String? videoUrl
      +String? thumbnailUrl
      +bool? isViewed
    }
    class ButtonConfigModel {
      +String? title
      +String? actionUrl
      +String? modelId
      +int? buttonTypeId
      +bool? isInternal
    }
    class MetaDataModel {
      +int? currentPage / totalPages / perPage
      +int? totalCount / nextPage / previousPage / lastPage
    }
    ReelsResponse --> "items *" ReelsModel
    ReelsResponse --> MetaDataModel
    ReelsModel --> ButtonConfigModel
```

- **`ReelsModel`** — one reel. `isViewed` drives border + ordering; `videoUrl`/`thumbnailUrl` are **force-unwrapped** in UI (crash risk if null). `buttonConfig` is the optional CTA.
- **`ButtonConfigModel`** — CTA: `actionUrl` + `isInternal` (external → launch URL; internal → unimplemented) + `modelId`/`buttonTypeId` for future internal routing.
- **`MetaDataModel`** — pagination metadata (the cubit currently derives `hasMore` from item count vs `pageSize`, not from `meta`).

---

## 8. State Management

### States (freezed — `reels_states.dart`)
| State | Meaning |
|---|---|
| `initial` | Before first load. |
| `loading` | First page loading (skeleton). |
| `empty` | Loaded but no reels (`SizedBox.shrink`). |
| `loadingMore` | Appending next page (trailing spinner). |
| `error(ApiErrorModel)` | Fetch failed (**unhandled in list UI**). |
| `success(data)` | Reels available. |

### Transitions
```mermaid
stateDiagram-v2
    [*] --> initial
    initial --> loading: getReels()
    loading --> empty: items == []
    loading --> success: items > 0
    loading --> error: failure
    success --> loadingMore: loadMoreReels()
    loadingMore --> success: append
    loadingMore --> error: failure
    success --> loading: reorderReels() (emits loading then success)
```

### Data flow between layers
`ReelsList/ReelDetails` (event) → `ReelsCubit` (mutate `reels`, emit) → `ReelsRepo` → `ApiService` → back → emit → `ReelsList` rebuilds. `ReelDetails` reads `reels` **directly** from the singleton (not only via emitted state), which is why `markAsRead` deliberately avoids emitting during playback.

---

## 9. Sequence Diagrams

### 9.1 Open the feature + load feed
```mermaid
sequenceDiagram
    participant H as HomeScreen
    participant RL as ReelsList
    participant C as ReelsCubit
    participant R as ReelsRepo
    participant API as Reels API
    H->>RL: build
    RL->>C: getReels()
    C-->>RL: emit loading
    C->>R: getReels(page=1, perPage=8)
    R->>API: GET reels/feed
    API-->>R: ReelsResponse
    R-->>C: ApiResult.success
    C->>C: sortReelsByViewed()
    C-->>RL: emit success / empty
```

### 9.2 Watch reels (open details + swipe)
```mermaid
sequenceDiagram
    participant U as User
    participant RL as ReelsList
    participant RD as ReelDetails
    participant C as ReelsCubit
    participant VP as VideoPlayerController
    U->>RL: tap thumbnail (index i)
    RL->>RD: pushNamed reelDetails, arg=i
    RD->>VP: init controller for i (loop, play)
    RD->>C: markAsRead(i) → saveAsReed (POST viewed)
    U->>RD: swipe up
    RD->>RD: _onPageChanged (pause, debounce 300ms)
    RD->>VP: init i+1, dispose distant
    RD->>C: markAsRead(i+1)
    alt near end & hasMore
        RD->>C: loadMoreReels()
    end
    U->>RD: back
    RD->>C: reorderReels() (unread first)
```

### 9.3 Failure handling (video + CTA)
```mermaid
sequenceDiagram
    participant RD as ReelDetails
    participant VP as VideoPlayerController
    participant U as User
    RD->>VP: initialize().timeout(10s)
    alt error/timeout
        VP-->>RD: throw
        RD->>RD: _videoErrors[i] = msg; dispose controller
        RD-->>U: error card + Retry
        U->>RD: Retry → _initializeVideoForIndex(i)
    end
    U->>RD: tap CTA (internal)
    RD->>RD: debugPrint("Internal action should be handle") // TODO
```

---

## 10. Weaknesses & Technical Debt

| # | Issue | Type | Location | Why |
|---|---|---|---|---|
| 1 | Mock data keys mismatch the model | Potential bug (latent) | `reels_repo._getMockData` vs `reels_response.g.dart` | Mock uses `video/imageUrl/isRead/descriptions/title-map/hasBtn`; model expects `videoUrl/thumbnailUrl/isViewed/description/title(String)/buttonConfig`. `useMockData=false` hides it. |
| 2 | Internal CTA not implemented | Missing feature | `reel_details.dart` GoButton | Only `debugPrint`. |
| 3 | Force-unwrapped `videoUrl!`/`thumbnailUrl!` | Potential crash | `reels_list.dart`, `reel_details.dart` | Assumes API never returns null. |
| 4 | Two video engines in the app | Duplication/size | `video_player` (reels) vs `better_player_plus` (main) | Independently built features. |
| 5 | `error` state not rendered in list | Silent failure | `ReelsList` (handles only loading/empty/loadingMore) | Error branch missing. |
| 6 | Shared-singleton pagination race | Scalability | `ReelsList._onScroll` & `ReelDetails._loadMoreReels` both call `loadMoreReels` | Only `_isLoadingMore` guards; concurrent scroll can race. |
| 7 | `reorderReels` flashes the row | Performance/UX | `reorderReels` emits `loading()` then `success()` | Full rebuild of the strip on every return. |
| 8 | No thumbnail/video caching | Performance | `Image.network`, `video_player` | No cache manager; only ±1 preloaded. |
| 9 | Fire-and-forget viewed sync | Potential bug | `saveAsReed` | No retry; viewed state may not persist. |
| 10 | Index-based navigation coupling | Maintainability | `reelDetails` arg = `int` | Relies on list ordering staying identical to the singleton. |

---

## 11. Improvement Plan

| # | Recommended solution | Benefits | Complexity | Priority |
|---|---|---|---|---|
| 3 | Guard nulls; skip reels missing `videoUrl`/`thumbnailUrl` | Fewer crashes | Low | **High** |
| 5 | Handle `error` in `ReelsList` (retry affordance) | No silent failures | Low | **High** |
| 1 | Fix mock keys to match `ReelsModel`, or delete `useMockData` path | Prevents latent breakage | Low | **High** |
| 2 | Implement internal CTA routing (use `buttonTypeId`/`modelId`) or hide until ready | Working CTA | Medium | Medium |
| 6 | Centralize pagination in the cubit with a single in-flight guard | No double-advance/race | Low-Med | Medium |
| 7 | Reorder without emitting `loading()` (emit `success` only) | No flicker | Low | Medium |
| 9 | Await + retry `makeReelsAsViewed`; reconcile on next fetch | Reliable viewed state | Low-Med | Medium |
| 8 | `cached_network_image` for thumbnails; widen preload window | Smoother scroll | Medium | Low |
| 4 | Consolidate on one video engine across features | Smaller binary, consistency | High | Low |
| 10 | Pass reel `id` (or the model) instead of raw index | Decouples from ordering | Medium | Low |

---

## 12. Dependencies

**Internal modules / shared code**
- `core/networking/` — `ApiService`, `ApiConstants`, `ApiResult`, `safe_call.dart` (`BaseRepository`), `ApiErrorModel`.
- `core/di/dependency_injection.dart` — singleton registration.
- `core/routing/` — `routes.dart`, `app_router.dart`.
- `core/helpers/device_utilities.dart` (tablet check), `extensions.dart` (`pushNamed`, locale).
- `core/theming/widgets/` — `loader.dart`, `go_button.dart`, `x_button.dart`, `title_text.dart`; `color_manager.dart`, `dimensions_constants.dart`.
- Home screens & `subjects_grid` (hosts of `ReelsList`).

**External packages**
- `video_player`, `flutter_bloc`, `freezed_annotation`, `json_annotation`, `skeletonizer`, `url_launcher`, `flutter_svg`, `flutter_screenutil`, `easy_localization`.

---

## 13. Complete Feature Flow

```mermaid
flowchart TD
    U[User] --> H[Home screen]
    H --> RL[ReelsList.getReels]
    RL --> C[ReelsCubit]
    C --> R[ReelsRepo.getReels]
    R --> API1[(GET reels/feed)]
    API1 --> C
    C -->|sortReelsByViewed| RL
    RL -->|render circles: unread=blue, read=grey| U
    U -->|tap index i| RD[ReelDetails via getIt ReelsCubit]
    RD --> INIT[init VideoPlayerController i ±1]
    INIT --> HLS[(network video)]
    RD --> MR[markAsRead → saveAsReed]
    MR --> API2[(POST reelId/viewed)]
    U -->|swipe| PC[_onPageChanged debounce 300ms]
    PC --> INIT
    PC -->|near end + hasMore| LM[loadMoreReels]
    LM --> C
    U -->|tap CTA external| URL[url_launcher]
    U -->|tap CTA internal| TODO[unimplemented]
    U -->|back| RO[reorderReels unread-first]
    RO --> RL
```

---

## 14. Developer Notes

- **Navigation passes an `int` index, not a model.** It only works because `ReelsCubit` is a **singleton**: `ReelsList` and `ReelDetails` read the same `reels` list. Changing DI to a factory/scoped provider **will break** this contract.
- **`markAsRead` intentionally does not `emit`.** It mutates the model in place to avoid rebuilding the pager mid-playback, then fires the viewed POST. Ordering is reconciled later via `reorderReels`/`sortReelsByViewed`.
- **The `.g.dart` field names are the truth.** The in-file mock dataset uses an older, different schema and would parse to mostly-null if `useMockData` were flipped to `true`.
- **Controller window = 3.** Only `{i-1, i, i+1}` controllers exist; distant ones are disposed. Only the **active** page mounts a `VideoPlayer`; others show the blurred thumbnail.
- **Page-change is debounced 300 ms** to avoid initializing videos during fast scrolls — expect a brief thumbnail-only moment when swiping quickly.
- **Two separate players:** don't share code/assumptions with `features/video_player` — this feature uses the plain `video_player` package.
- **Edge cases:** empty feed → the whole strip collapses (`SizedBox.shrink`); a null/failed thumbnail or video URL currently crashes (force-unwrap); `error` state renders nothing on home.
- **Common pitfalls:** relying on `meta` for pagination (cubit uses item count instead); assuming viewed state always persists (fire-and-forget POST); expecting the internal CTA to work; double-advancing `_currentPage` if list and details both scroll.
```
