import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/drag_handle.dart';
import '../../../core/theming/widgets/learning_object_info.dart';
import '../../../core/theming/widgets/share_and_rate_bottom_sheet.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../quiz/data/models/question_group_model.dart';
import '../../teacher_courses/ui/screens/teacher_courses_sheet.dart';
import '../logic/video_player_cubit.dart';
import '../logic/video_player_states.dart';
import 'widgets/blur_container.dart';
import 'widgets/seek_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class OverlayWidget extends StatefulWidget {
  const OverlayWidget({
    super.key,
    required this.videoArguments,
    required this.questions,
  });
  final LearningObjectModel videoArguments;
  final List<QuestionGroupModel> questions;

  @override
  State<OverlayWidget> createState() => _OverlayWidgetState();
}

class _OverlayWidgetState extends State<OverlayWidget>
    with SingleTickerProviderStateMixin {
  late final cubit = context.read<VideoPlayerCubit>();
  late final videoData = cubit.videoData;

  /// Drives the Lottie intro animation. Created in [_onLottieLoaded] once the
  /// composition is available; null before that.
  AnimationController? _lottieController;



  @override
  void dispose() {
    _lottieController?.dispose();
    super.dispose();
  }

  /// Called by [Lottie.network]'s onLoaded callback.
  /// Creates the [AnimationController], wires completion → [cubit.onIntroCompleted],
  /// and starts playing only when [isPlaying] is already true AND the intro
  /// should actually be shown (i.e. not a voice-only reload).
  void _onLottieLoaded(LottieComposition composition) {
    if (!mounted) return;
    final controller = AnimationController(
      vsync: this,
      duration: composition.duration,
    );
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        cubit.onIntroCompleted();
      }
    });
    setState(() => _lottieController = controller);

    // Only auto-start the lottie when the cubit says the intro should play.
    // If showIntro is false (e.g. voice↔video toggle re-initialised the player
    // but the intro was already shown), we skip playback entirely.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (cubit.changeArguments.showIntro) {
        if (cubit.changeArguments.isPlaying) {
          controller.forward(from: 0);
          // The voice-over belongs to the intro: it starts with the animation
          // and the cubit stops it again in onIntroCompleted.
          cubit.playIntroAudio();
        }
      } else {
        controller.value = 1.0;
      }
    });
  }

  /// Called by [BlocConsumer]'s listener on every state change.
  /// Drives the Lottie controller while the intro is active.
  void _onStateChanged(BuildContext context, VideoPlayerState state) {

    final isPlaying = state.maybeWhen(
      ready: (_, changes) => changes.isPlaying,
      orElse: () => cubit.changeArguments.isPlaying,
    );



    if (_lottieController == null) return;

    if (cubit.changeArguments.showIntro) {
      if (isPlaying) {
        _lottieController!.forward();
        cubit.playIntroAudio();
      } else {
        _lottieController!.stop();
        cubit.pauseIntroAudio();
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VideoPlayerCubit, VideoPlayerState>(
      listener: _onStateChanged,
      builder: (context, state) {
        final showControls = state.maybeWhen(
              ready: (controller, changes) => changes.showControls,
              orElse: () => cubit.changeArguments.showControls,
            ) && MediaQuery.of(context).orientation == Orientation.landscape;
        final isPlaying = state.maybeWhen(
          ready: (controller, changes) => changes.isPlaying,
          orElse: () => cubit.changeArguments.isPlaying,
        );
        final position = state.maybeWhen(
          ready: (controller, changes) => changes.position.inSeconds,
          orElse: () => 0,
        );
        final duration = state.maybeWhen(
          ready: (controller, changes) => changes.duration.inSeconds,
          orElse: () => 0,
        );
        // final userCodePosition = state.maybeWhen(
        //   ready: (controller, changes) => changes.userCodePosition,
        //   orElse: () => Offset.zero,
        // );
        final showChapters = state.maybeWhen(
          ready: (controller, changes) => changes.showChapters,
          orElse: () => cubit.changeArguments.showChapters,
        );
        final voiceOnly = state.maybeWhen(
          ready: (controller, changes) => changes.voiceOnly,
          orElse: () => cubit.changeArguments.voiceOnly,
        );
        final isBookmarked = state.maybeWhen(
          ready: (controller, changes) => changes.isBookmarked,
          orElse: () => cubit.changeArguments.isBookmarked,
        );

        final canSeek = (widget.videoArguments.isBranching==false);
        var  lottieUrl = videoData?.videoMetadata?.watermarkPath;

        final bool isFinished =cubit.atTheEnd;

        // Read showIntro from the current state so changes rebuild the widget.
        final showIntro = state.maybeWhen(
          ready: (_, changes) => changes.showIntro,
          orElse: () => cubit.changeArguments.showIntro,
        );

        return Stack(
          key: cubit.overlayKey,
          children: [

            // Show the lottie intro ONLY when the cubit flags it as active
            // AND the player is in video mode. Switching to voice-only (or back)
            // re-initialises the player but must NOT replay the intro.
            if (lottieUrl != null && !voiceOnly)
              IgnorePointer(
                child: SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: width.w,
                      height: height.h,
                      child: Lottie.network(
                        lottieUrl,
                        controller: _lottieController,
                        repeat: false,
                        onLoaded: _onLottieLoaded,
                        errorBuilder: (context, error, stackTrace) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted) {
                              cubit.onIntroCompleted();
                            }
                          });
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                ),
              ),
            showControls
                ? Container(
                    width: width.w,
                    height: height.h,
                    padding: .all(edge),
                    decoration: BoxDecoration(
                      gradient: voiceOnly
                          ? LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.9),
                                Colors.transparent,
                              ],
                              stops: [0, 0.3],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            )
                          : LinearGradient(
                              colors: [
                                Colors.black.withValues(alpha: 0.9),
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.9),
                              ],
                              stops: [0, 0.3, 0.7, 1],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                    ),
                    child: Column(
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 380),
                              child: BlurContainer(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: edge / 2,
                                  ),
                                  height: 45,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      PressScale(
                                        onTap: () =>back(context),
                                        child: Icon(
                                          Icons.arrow_back_ios_sharp,
                                          color: whiteColor,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          widget.videoArguments.name ?? "",
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: whiteColor,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            Spacer(),
                            if(widget.videoArguments.chapters?.isNotEmpty??false)
                            PressScale(
                              onTap: () =>
                                  cubit.toggleShowChapters(widget.questions),
                              child: BlurContainer(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: edge,
                                    vertical: 0,
                                  ),
                                  height: 45,
                                  alignment: Alignment.center,
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        Assets.svgsChapters,
                                        width: 14,
                                      ),
                                      SizedBox(width: 4),
                                      SubTitleText(
                                        text: "chapters".tr(),
                                        color: whiteColor,
                                        fontSize: 6,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            if(widget.videoArguments.audioStreamUrl?.isNotEmpty??false)
                              PressScale(
                              onTap: () => cubit.toggleVoiceOnly(
                                widget.videoArguments,
                                widget.questions,
                              ),
                              child: BlurContainer(
                                child: Container(
                                  padding: .symmetric(
                                    horizontal: edge,
                                    vertical: 0,
                                  ),
                                  height: 45,
                                  alignment: .center,
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        voiceOnly
                                            ? Assets.svgsVideoOnly
                                            : Assets.svgsVoiceOnly,
                                        width: 14,
                                      ),
                                      SizedBox(width: 4),
                                      SubTitleText(
                                        text: voiceOnly
                                            ? "video".tr()
                                            : "voice_only".tr(),
                                        color: whiteColor,
                                        fontSize: 6,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8),
                            BlurContainer(
                              child: Container(
                                padding: .symmetric(
                                  horizontal: edge,
                                  vertical: 0,
                                ),
                                height: 45,
                                alignment: .center,
                                child: Row(
                                  children: [
                                    if((cubit.tracks?.length??0)>1)
                                   ...[
                                     GestureDetector(
                                       onTap: () {
                                         showModalBottomSheet(
                                           context: context,
                                           isScrollControlled: true,
                                           backgroundColor: Colors.transparent,
                                           builder: (context) =>
                                               BlocProvider.value(
                                                 value: cubit,
                                                 child: soundButtonSheet(
                                                   context,
                                                 ),
                                               ),
                                         );
                                       },
                                       child: SvgPicture.asset(
                                         Assets.svgsVoiceTranslate,
                                         width: 20,
                                       ),
                                     ),
                                     SizedBox(width: 16),
                                   ],
                                    PressScale(
                                      onTap: () async {
                                        if (widget.videoArguments.id != null) {
                                          await cubit.toggleBookmark(widget.videoArguments.id!);
                                          if (context.mounted) {
                                            final willBookmark = cubit.changeArguments.isBookmarked;
                                            context.showSuccessToast(
                                              willBookmark ? 'item_bookmarked'.tr() : 'item_unbookmarked'.tr(),
                                              // Landscape overlay: `.sp` would inflate this, so opt out of scaling.
                                              fontSize: 14,
                                              scaleFont: false,
                                            );
                                          }
                                        }
                                      },
                                      child: SvgPicture.asset(
                                        Assets.svgsBookmarkS,
                                        width: 20,
                                        colorFilter: ColorFilter.mode(
                                            isBookmarked ? mainOrangeColor : whiteColor,
                                            BlendMode.srcIn),
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    PressScale(
                                      onTap: () async {
                                        final res = await showModalBottomSheet<String>(
                                          context: context,
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          builder: (context) =>
                                              ShareAndRateBottomSheet(
                                                losModel: widget.videoArguments,
                                              ),
                                        );
                                        if (res == null || !context.mounted) return;
                                        if (res == 'info') {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            builder: (context) {
                                              return SingleChildScrollView(
                                                child: Wrap(
                                                  children: [
                                                    LearningObjectInfo(
                                                      losModel: widget.videoArguments,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        } else if (res == 'courseShare') {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            builder: (context) {
                                              return TeacherCoursesSheets(lo: widget.videoArguments,);
                                            },
                                          );
                                        }
                                      },
                                      child: SvgPicture.asset(
                                        Assets.svgsDottedMenu,
                                        width: 20,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        if(isFinished)
                          Row(
                            crossAxisAlignment: .center,mainAxisAlignment: .center,
                            children: [
                              PressScale(
                                onTap: () =>back(context),
                                child: BlurContainer(
                                  borderRadius: 50,
                                  child: SizedBox(
                                    width: 90,height: 90,
                                    child: Column(
                                      crossAxisAlignment: .center,mainAxisAlignment: .center,
                                      children: [

                                        SvgPicture.asset(Assets.svgsExit,width: 40,),
                                        SubTitleText(text: "exit".tr(),fontSize: 8,color: whiteColor,),

                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8,),
                              PressScale(
                                onTap: () =>cubit.seekToPosition(Duration(seconds: 0) ,hideController: true),
                                child: BlurContainer(
                                  borderRadius: 50,
                                  child: SizedBox(
                                    width: 90,height: 90,
                                    child: Column(
                                      crossAxisAlignment: .center,mainAxisAlignment: .center,
                                      children: [

                                        SvgPicture.asset(Assets.svgsReplay,width: 40,),
                                        SubTitleText(text: "replay".tr(),fontSize: 8,color: whiteColor,),

                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                          else
                        PressScale(
                          onTap: () => cubit.shiftPlaying(),
                          child: BlurContainer(
                            borderRadius: 35,
                            child: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                              size: 60,
                            ),
                          ),
                        ),
                        Spacer(),
                        if (voiceOnly)
                          SizedBox(height: 65)
                        else
                          if(!showIntro)
                          SizedBox(
                            height: 65,
                            child: Column(
                              crossAxisAlignment: .end,
                              children: [
                                BlurContainer(
                                  child: Container(
                                    padding: .symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),
                                    width: 110,
                                    alignment: .center,
                                    child: SubTitleText(
                                      text:
                                          "${position.toHMS()} / ${duration.toHMS()}",
                                      color: whiteColor,
                                      fontSize: 6,
                                    ),
                                  ),
                                ),
                                const Spacer(),

                                SeekBar(
                                  currentPosition: position,
                                  totalDuration: duration,
                                  chapters:
                                      widget.videoArguments.chapters
                                          ?.map((e) => e.startTime ?? 0)
                                          .toList() ??
                                      [],
                                  canSeek:canSeek,
                                  onSeekTo: (newPosition) {
                                    cubit.seekToPosition(newPosition);
                                  },
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  )
                : PressScale(
                    onTap: () => cubit.showControl(),
                    child: Container(
                      width: width.w,
                      height: height.h,
                      color: Colors.transparent,
                    ),
                  ),

            // // userCode
            // Positioned(
            //   left: userCodePosition.dx,
            //   top: userCodePosition.dy,
            //   child: BlurContainer(
            //     child: Padding(
            //       padding: .symmetric(horizontal: edge, vertical: edge / 2),
            //       child: TitleText(
            //         text:
            //             "# ${UserUtilities().userDataForActiveAccount?.userCode ?? ""}",
            //         fontSize: 6,
            //         color: Colors.white,
            //       ),
            //     ),
            //   ),
            // ),

            // chapter section
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              right: showChapters ? 0 : -320,
              child: BlurContainer(
                borderRadius: 0,
                child: Container(
                  width: 320,
                  height: height.h,
                  padding: .all(20),
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          PressScale(
                            onTap: () =>
                                cubit.toggleShowChapters(widget.questions),
                            child: Container(
                              width: 35,
                              height: 35,
                              padding: .all(10),
                              decoration: BoxDecoration(
                                shape: .circle,
                                color: whiteColor,
                              ),
                              child: SvgPicture.asset(
                                Assets.svgsCloseIcon,
                                colorFilter: ColorFilter.mode(
                                  blue900,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          TitleText(
                            text: "chapters".tr(),
                            color: whiteColor,
                            fontSize: 12,
                          ),
                        ],
                      ),
                      SizedBox(height: edge),

                      Expanded(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final chapter =
                            widget.videoArguments.chapters![index];
                            return PressScale(
                              onTap: () {
                                if (canSeek) {
                                  cubit.seekToPosition(
                                    Duration(seconds: chapter.startTime!),
                                  );
                                  cubit.toggleShowChapters(widget.questions);
                                }
                                else{
                                  debugPrint(canSeek.toString());
                                }
                              },
                              child: Container(
                                padding: .all(16),
                                decoration: BoxDecoration(
                                  color: blue800,
                                  borderRadius: .circular(radiusInput),
                                ),
                                child: Row(
                                  crossAxisAlignment: .center,
                                  children: [

                                    // SizedBox(
                                    //   width: 60,
                                    //   height: 60,
                                    //   child:
                                    //   Image.network(
                                    //     chapter.thumbnailUrl ??"",
                                    //     errorBuilder: (context,_,_){
                                    //       return Image.asset(
                                    //         Assets.imagesLogoVoice,
                                    //         fit: .cover,
                                    //       );
                                    //     },
                                    //   )
                                    // ),
                                    // SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: .start,
                                        mainAxisAlignment: .center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          TitleText(
                                            text: chapter.name ?? "",
                                            color: whiteColor,
                                            fontSize: 6,
                                            maxLine: 2,
                                            align: .start,
                                          ),
                                          SubTitleText(
                                            text: chapter.startTime!.toHMS(),
                                            color: whiteColor,
                                            fontSize: 8,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 10),
                          itemCount:
                          widget.videoArguments.chapters?.length ?? 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  ClipRRect soundButtonSheet(BuildContext sheetContext) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(radius * 1.5),
        topRight: Radius.circular(radius * 1.5),
      ),
      child: Container(
        width: double.infinity,
        color: whiteColor,
        padding: EdgeInsets.symmetric(horizontal: edge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),
            SizedBox(height: edge),
            TitleText(
              text: "sound_language".tr(),
              fontSize: 10,
              color: mainBlueColor,
            ),
            SizedBox(height: edge),
            BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
              builder: (context, state) {
                return RadioGroup<int>(
                  groupValue: state.maybeWhen(
                    ready: (controller, changes) => changes.selectedTrackIndex,
                    orElse: () => cubit.changeArguments.selectedTrackIndex,
                  ),
                  onChanged: (value) {
                    Navigator.of(sheetContext).pop();
                    Future.microtask(() {
                      cubit.selectTrack(value!);
                    });
                  },
                  child: Column(
                    children: List.generate(cubit.tracks?.length ?? 0, (index) {
                      final track = cubit.tracks![index];
                      return PressScale(
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          Future.microtask(() {
                            cubit.selectTrack(index);
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            borderRadius: .circular(radiusInput),
                            color: blue50,
                          ),
                          child: Row(
                            children: [
                              Radio<int>(value: index),
                              SizedBox(width: edge * 0.5),
                              SubTitleText(
                                text: track.label ?? "",
                                color: blue800,
                                fontSize: 10,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _restoreSystemUI() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    // Important for Samsung / OneUI
    await Future.delayed(const Duration(milliseconds: 150));
  }

  Widget buildWatermark(String? path,double? w) {
    if (path == null || path.isEmpty) return const SizedBox.shrink();
    return Container(

      padding: .symmetric(horizontal: edge*2,vertical: edge/2),
      child: Lottie.network(
        path,
        repeat: true,
        animate: true,
        width: 100,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      ),
    );
  }
  void back(BuildContext context)async{
    await _restoreSystemUI();
    if (!context.mounted) return;
    Navigator.of(context).pop(true);
  }
}


