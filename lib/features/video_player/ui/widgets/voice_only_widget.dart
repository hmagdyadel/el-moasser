import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';

import '../../../../core/theming/widgets/audio_progress_painter.dart';
import '../../logic/video_player_cubit.dart';
import '../../logic/video_player_states.dart';
import '/core/constants/dimensions_constants.dart';
import '/generated/assets.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../quiz/data/models/question_group_model.dart';
import '../overlay_widget.dart';
class VoiceOnlyWidget extends StatefulWidget {
  const VoiceOnlyWidget({super.key,required this.videoArguments,required this.questions});
  final LearningObjectModel videoArguments;
  final List<QuestionGroupModel> questions;

  @override
  State<VoiceOnlyWidget> createState() => _VoiceOnlyWidgetState();
}

class _VoiceOnlyWidgetState extends State<VoiceOnlyWidget> {
  late List<double> _waveformHeights;
  @override
  void initState() {
    super.initState();
    _waveformHeights = List.generate(80, (_) => 10.0 + Random().nextDouble() * 80.0);
  }
  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned.fill(
          child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(Assets.imagesLogoVoice),fit: .fill)
          ),
          ),
        ),
        Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: edge*2),
            child: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
              builder: (context, state) {
                if (state is VideoPlayerReady) {
                  final videoController = state.controller.videoPlayerController;
                  if (videoController != null) {
                    return ValueListenableBuilder(
                      valueListenable: videoController,
                      builder: (context, value, child) {
                        final duration = value.duration ?? const Duration();
                        final position = value.position;
                        
                        final progress = duration.inMilliseconds > 0
                            ? position.inMilliseconds / duration.inMilliseconds
                            : 0.0;
                            
                        return CustomPaint(
                          size: const Size(double.infinity, 100),
                          painter: AudioProgressPainter(
                            currentProgress: progress,
                            bufferedProgress: 0,
                            isPlaying: value.isPlaying,
                            hasStarted: true,
                            waveformHeights: _waveformHeights,
                          ),
                        );
                      },
                    );
                  }
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        Positioned.fill(
          child: OverlayWidget(
            videoArguments: widget.videoArguments,
            questions: widget.questions,
          ),
        ),
      ],
    );
  }
}
