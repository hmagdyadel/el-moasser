import 'package:better_player_plus/better_player_plus.dart';
import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/loader.dart' show Loader;
import '../../../generated/assets.dart';
import '../../quiz/data/models/video_data_response.dart';
import '../logic/video_player_cubit.dart';
import '../logic/video_player_states.dart';
import 'widgets/questions_video_widget.dart';
import 'widgets/voice_only_widget.dart';

class VideoPlayerWithBetterPlayerPlus extends StatefulWidget {
  const VideoPlayerWithBetterPlayerPlus({super.key, required this.video,});
  final LearningObjectModel video;
 // final bool isRTL;

  @override
  State<VideoPlayerWithBetterPlayerPlus> createState() =>
      _VideoPlayerWithBetterPlayerPlusState();
}

class _VideoPlayerWithBetterPlayerPlusState
    extends State<VideoPlayerWithBetterPlayerPlus> {
  late final videoPlayerCubit = context.read<VideoPlayerCubit>();
  late final quizCubit = context.read<QuizCubit>();
  late final VideoDataResponse? videoData;
  @override
  void initState() {
    super.initState();
    _enterFullScreen();
    getVideoMetaData();
  }


  void getVideoMetaData() async {
    videoData= videoPlayerCubit.videoData = await quizCubit.getVideoData(
      widget.video.id!,
    );
  //  videoData?.videoMetadata!.watermarkPath="https://files.sabelhost.com/2.json";
    videoPlayerCubit.initializeVideo(
      widget.video,
      videoData?.questionGroupList ?? [],
    );
  }

  @override
  Widget build(BuildContext context) {






          return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, t) async {
        if (didPop) return; // already popped, do nothing
        await _restoreSystemUI();
        if (context.mounted) {
          Navigator.of(context).pop({'addPoints': true, 'isBookmarked': videoPlayerCubit.changeArguments.isBookmarked});
        }
      },
      child: Directionality(
          textDirection: widget.video.lang=='ar'?TextDirection.rtl:.ltr,
          child: Scaffold(
            body: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
              buildWhen: (previous, current) => current != previous,
              builder: (context, state) {
                final voiceOnly = state.maybeWhen(
                  ready: (controller, changes) => changes.voiceOnly,
                  orElse: () => videoPlayerCubit.changeArguments.voiceOnly,
                );
                final group = state.maybeWhen(
                  ready: (controller, changes) => changes.questionGroupModel,
                  orElse: () => videoPlayerCubit.changeArguments.questionGroupModel,
                );
                return state.when(
                  initial: () {
                    return Container(
                      color: Colors.black,
                      child:  Center(
                        child: Loader(size: 45.0, color: mainBlueColor),
                      ),
                    );
                  },
                  loading: () {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        image: DecorationImage(
                          image: AssetImage(Assets.imagesLogoVoice),
                          fit: .fill,
                        ),
                      ),
                      child: Center(
                        child:  Loader(size: 45.0, color: mainBlueColor),
                      ),
                    );
                  },
                  ready: (controller, changeArguments) {

                    return Stack(
                      children: [

                        voiceOnly
                            ? VoiceOnlyWidget(
                          videoArguments: widget.video,
                          questions:
                          videoData
                              ?.questionGroupList ??
                              [],
                        )
                            : BetterPlayer(controller: controller),

                        if (group?.questions?.isNotEmpty ?? false)
                          QuestionsVideoWidget(),



                      ],
                    );
                  },
                  error: (error) {
                    return Container(
                      color: Colors.black,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.orange,
                              size: 60,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              error,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () => videoPlayerCubit.initializeVideo(
                                widget.video,
                                videoData?.questionGroupList ??
                                    [],
                              ),
                              child:  Text("retry".tr()),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          )
      ),
    );
  }

  Future<void> _restoreSystemUI() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // مهم جدًا لحل مشاكل Samsung / OneUI
    await Future.delayed(const Duration(milliseconds: 150));
  }

  Future<void> _enterFullScreen() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }
}
