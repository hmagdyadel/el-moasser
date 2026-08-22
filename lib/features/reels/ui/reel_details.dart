import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

import '../../../core/constants/api_keys.dart';
import '../../../core/di/dependency_injection.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/loader.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../core/theming/widgets/x_button.dart';
import '../data/reels_response.dart';
import '../logic/reels_cubit.dart';
import '../logic/reels_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ReelDetails extends StatefulWidget {
  const ReelDetails({super.key, required this.reelIndex});

  final int reelIndex;

  @override
  State<ReelDetails> createState() => _ReelDetailsState();
}

class _ReelDetailsState extends State<ReelDetails> {
  late PageController _pageController;
  final ReelsCubit _reelsCubit = getIt<ReelsCubit>();

  // Map to hold controllers for each index
  final Map<int, VideoPlayerController> _controllers = {};

  // Track which page currently "owns" the video player
  int? _activePageIndex;

  int _currentIndex = 0;
  bool _expanded = false;
  bool _isLoadingMore = false;
  bool _isDisposed = false;
  Timer? _debounceTimer;

  // Track initialization states per index
  final Map<int, bool> _initializingStates = {};

  // Track video errors per index
  final Map<int, String?> _videoErrors = {};

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.reelIndex;
    _activePageIndex = widget.reelIndex;

    _pageController = PageController(initialPage: widget.reelIndex);

    // Initialize the first video
    _initializeVideoForIndex(_currentIndex);

    // Mark the initial reel as read
    _reelsCubit.markAsRead(_currentIndex);
  }

  Future<void> _initializeVideoForIndex(int index) async {
    if (_isDisposed) return;
    if (index < 0 || index >= _reelsCubit.reels.length) return;

    final reel = _reelsCubit.reels[index];
    if (reel.videoUrl == null) {
      debugPrint('⚠️ No video URL for reel at index $index');
      return;
    }

    // If already initializing or initialized, just play
    if (_initializingStates[index] == true || _controllers.containsKey(index)) {
      if (_controllers[index]?.value.isInitialized == true) {
        await _controllers[index]?.play();
      }
      return;
    }

    _initializingStates[index] = true;
    _videoErrors.remove(index);
    if (mounted) setState(() {});

    try {
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(reel.videoUrl!),
        httpHeaders: {
          "x-service-key": ApiKeys.videoServiceKey,
          "x-api-key": ApiKeys.videoApiKey,
        },
      );

      controller.addListener(() {
        if (mounted && !_isDisposed) {
          setState(() {});
        }
      });

      // Optional: add timeout to prevent hanging
      await controller.initialize().timeout(const Duration(seconds: 10));

      if (_isDisposed) {
        await controller.dispose();
        return;
      }

      _controllers[index] = controller;

      await controller.setLooping(true);
      await controller.setVolume(1.0);

      if (_activePageIndex == index && mounted) {
        await controller.play();
      }

      _initializingStates[index] = false;
      if (mounted) setState(() {});

      // Clean up old controllers
      _cleanupDistantControllers(index);
    } catch (e) {
      debugPrint('❌ Error loading video at index $index: $e');
      _initializingStates[index] = false;
      _videoErrors[index] = e.toString();
      if (_controllers.containsKey(index)) {
        _controllers[index]?.dispose();
        _controllers.remove(index);
      }
      if (mounted) setState(() {});
    }
  }

  void _cleanupDistantControllers(int currentIndex) {
    final controllersToKeep = {
      currentIndex - 1,
      currentIndex,
      currentIndex + 1,
    };

    final controllersToRemove = _controllers.keys
        .where((key) => !controllersToKeep.contains(key))
        .toList();

    for (final key in controllersToRemove) {
      _controllers[key]?.pause();
      _controllers[key]?.dispose();
      _controllers.remove(key);
      _initializingStates.remove(key);
      _videoErrors.remove(key);
    }
  }

  void _onPageChanged(int index) {
    if (_isDisposed) return;
    if (index == _currentIndex) return;

    _controllers[_currentIndex]?.pause();

    setState(() {
      _currentIndex = index;
      _expanded = false;
    });

    if (index < _reelsCubit.reels.length) {
      _reelsCubit.markAsRead(index);
    }

    _debounceTimer?.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (_isDisposed || !mounted) return;

      setState(() {
        _activePageIndex = index;
      });

      _initializeVideoForIndex(index);

      if (index + 1 < _reelsCubit.reels.length) {
        _initializeVideoForIndex(index + 1);
      }
    });

    if (index >= _reelsCubit.reels.length - 2 &&
        _reelsCubit.hasMore &&
        !_isLoadingMore) {
      _loadMoreReels();
    }
  }

  Future<void> _loadMoreReels() async {
    if (_isDisposed || _isLoadingMore) return;

    if (mounted) setState(() => _isLoadingMore = true);
    await _reelsCubit.loadMoreReels();
    if (mounted) setState(() => _isLoadingMore = false);
  }

  void _togglePlayPause(int index) {
    final controller = _controllers[index];
    if (controller == null || !controller.value.isInitialized) return;

    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _debounceTimer?.cancel();

    for (final controller in _controllers.values) {
      controller.pause();
      controller.dispose();
    }
    _controllers.clear();
    _initializingStates.clear();
    _videoErrors.clear();

    // SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    //
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    // ]);
    _pageController.dispose();
    super.dispose();
  }

  /// Returns the rotation-aware aspect ratio for the video player.
  /// `controller.value.aspectRatio` accounts for rotation metadata on
  /// both iOS and Android (via Flutter's video_player plugin internals).
  /// Falls back to 9/16 (portrait) if the value is invalid.
  // double _resolvedAspectRatio(VideoPlayerController controller) {
  //   final ar = controller.value.aspectRatio;
  //   return (ar > 0 && ar.isFinite) ? ar : (9 / 16);
  // }

  Widget _buildReelPage(ReelsModel reel, int index) {
    final fullText = reel.description ?? '';
    final isLongText = fullText.length > 80;
    final isCurrentPage = index == _currentIndex;
    final isPlayerActiveForThisPage = index == _activePageIndex;

    final controller = _controllers[index];
    final isInitializing = _initializingStates[index] == true;
    final isInitialized = controller?.value.isInitialized ?? false;

    return Stack(
      children: [
        PressScale(
          onTap: () {
            if (isPlayerActiveForThisPage && isInitialized) {
              _togglePlayPause(index);
            }
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. Placeholder Image
              // Blurred background image
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  duration: const Duration(milliseconds: 1000),
                  curve: Curves.easeOut,
                  tween: Tween<double>(
                    begin: 0,
                    end: controller?.value.isInitialized == true ? 20 : 0,
                  ),
                  builder: (context, blur, child) {
                    return ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: blur,
                        sigmaY: blur,
                      ),
                      child: child,
                    );
                  },
                  child: Image.network(reel.thumbnailUrl!, fit: BoxFit.cover),
                ),
              ),

              Positioned.fill(
                child: Container(color: Colors.black.withValues(alpha: 0.35)),
              ),

              // 2. Video Player — contained (no cropping), blurred bg fills the rest
              if (isPlayerActiveForThisPage && controller != null && isInitialized)
                Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: AspectRatio(
                      aspectRatio:Platform.isAndroid? 1/controller.value.aspectRatio:controller.value.aspectRatio,
                      child: VideoPlayer(controller,),
                    ),
                  ),
                ),

              // 3. Loading indicator
              if (isPlayerActiveForThisPage && isInitializing)
                const CircularProgressIndicator(color: Colors.white),

              // 4. Play button overlay
              if (isPlayerActiveForThisPage &&
                  controller != null &&
                  isInitialized &&
                  !controller.value.isPlaying &&
                  !controller.value.isBuffering)
                Icon(Icons.play_arrow, color: Colors.white, size: 64.sp),

              // 5. Error widget
              if (isPlayerActiveForThisPage &&
                  _videoErrors.containsKey(index))
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      // dark transparent background
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 8),
                        TitleText(
                          text: "failed_to_load_video".tr(),
                          color: whiteColor,
                        ),
                        // const SizedBox(height: 8),
                        // SubTitleText(
                        //   text: _videoErrors[index] ?? '',
                        //       align: TextAlign.center,
                        //   color: whiteColor,
                        // ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () {
                            _videoErrors.remove(index);
                            _initializeVideoForIndex(index);
                          },
                          child: const Text(
                            "Retry",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Gradient overlay
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black,
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black,
                  ],
                  stops: [0, 0.3, 0.7, 1],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
        ),

        // Back button
        Positioned(
          top: MediaQuery.of(context).padding.top + 16,
          left: context.locale.languageCode == 'ar' ? 0 : 16,
          right: !(context.locale.languageCode == 'ar') ? 0 : 16,
          child: Row(
            children: [
              XButton(
                onTap: () => context.pop(),
                iconColor: Colors.white,
                backgroundColor: Colors.black.withValues(alpha: 0.5),
              ),
              SizedBox(width: 8),
              TitleText(text: "reels".tr(), color: Colors.white),
            ],
          ),
        ),

        // Reel info overlay at bottom
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          bottom:
              MediaQuery.of(context).padding.bottom +
              (_expanded && isCurrentPage
                  ? MediaQuery.of(context).size.height * 0.2
                  : 20),
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(text: reel.title ?? '', color: whiteColor),
              SizedBox(height: 8.h),
              // if (reel.buttonConfig != null)
              //   GoButton(
              //     fun: () async{
              //       if (!(reel.buttonConfig!.isInternal!)) {
              //         final Uri url = Uri.parse(
              //           reel.buttonConfig!.actionUrl ?? "",
              //         );
              //         try {
              //           await launchUrl(url);
              //         } catch (e) {
              //           debugPrint("can't open this link");
              //         }
              //       }
              //       else {
              //         //todo: handle internal action
              //         debugPrint("Internal action should be handle ");
              //
              //       }
              //     },
              //     titleKey: "details".tr(),
              //     icon: Transform.rotate(
              //       angle: context.locale.languageCode == "ar" ? 0 : 3.14,
              //       child: SvgPicture.asset(
              //        Assets.svgsBigArrowLeft,
              //         colorFilter: const ColorFilter.mode(
              //           blue900,
              //           BlendMode.srcIn,
              //         ),
              //         width: 18,
              //       ),
              //     ),
              //     w: 145.w,
              //     hi: 37,
              //     curvy: 50,
              //     btColor: whiteColor,
              //     textColor: blue900,
              //   ),
              SizedBox(height: 8.h),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: _expanded && isCurrentPage || !isLongText
                          ? fullText
                          : '${fullText.length > 80 ? fullText.substring(0, 80) : fullText}${isLongText ? " ..." : ""}',
                      style: TextStyle(
                        color: whiteColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    if (isLongText && !_expanded && isCurrentPage)
                      TextSpan(
                        text: '  ${"readMore".tr()}',
                        style: TextStyle(
                          color: mainBlueColor,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            setState(() => _expanded = true);
                          },
                      )
                    else if (isLongText && _expanded && isCurrentPage)
                      TextSpan(
                        text: '  ${"readLess".tr()}',
                        style: TextStyle(
                          color: mainBlueColor,
                          fontWeight: FontWeight.w600,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            setState(() => _expanded = false);
                          },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Loading indicator when loading more
        if (_isLoadingMore && index == _reelsCubit.reels.length - 1)
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 50,
            left: 0,
            right: 0,
            child: const Center(child: Loader()),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<ReelsCubit, ReelsStatus>(
        bloc: _reelsCubit,
        builder: (context, state) {
          if (_reelsCubit.reels.isEmpty) {
            return const Center(child: Loader());
          }

          return PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: _reelsCubit.reels.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              return _buildReelPage(_reelsCubit.reels[index], index);
            },
          );
        },
      ),
    );
  }
}
