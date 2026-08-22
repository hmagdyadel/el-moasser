import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../features/dictionary/data/models/dictionary_response.dart';
import '../../../generated/assets.dart';
import '../../constants/dimensions_constants.dart';
import '../../constants/string_constants.dart';
import '../managers/color_manager.dart';
import 'audio_progress_painter.dart';
import 'subtitle_text.dart';
import 'title_text.dart';

/// A list of listening paragraphs, each with its own audio player and
/// subtitles.
///
/// The per-paragraph state (player, subtitles, playback position, waveform)
/// lives in [_ListeningParagraphCard], one instance per item — a single shared
/// player would make every card animate together and let one paragraph's
/// subtitles render under another's.
class AudioSubtitleScreen extends StatelessWidget {
  const AudioSubtitleScreen({super.key, required this.listeningModels});

  /// Convenience for the single-paragraph case.
  AudioSubtitleScreen.single({
    super.key,
    required ListeningModel listeningModel,
  }) : listeningModels = [listeningModel];

  final List<ListeningModel> listeningModels;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: ListView.separated(
        itemCount: listeningModels.length,
        separatorBuilder: (_, _) => SizedBox(height: edge / 2),
        itemBuilder: (context, index) {
          final item = listeningModels[index];
          return _ListeningParagraphCard(
            // Keyed by position so Flutter tears down the right player when the
            // list changes, instead of recycling one card's audio into another.
            key: ValueKey('listening_$index'),
            item: item,
            index: index,
          );
        },
      ),
    );
  }
}

/// One paragraph: heading, description, its own player and its own subtitles.
class _ListeningParagraphCard extends StatefulWidget {
  const _ListeningParagraphCard({
    super.key,
    required this.item,
    required this.index,
  });

  final ListeningModel item;
  final int index;

  @override
  State<_ListeningParagraphCard> createState() =>
      _ListeningParagraphCardState();
}

class _ListeningParagraphCardState extends State<_ListeningParagraphCard> {
  final _player = AudioPlayer();
  List<Subtitle> subtitles = [];
  Duration currentPosition = Duration.zero;
  Duration totalDuration = Duration.zero;
  Duration bufferedPosition = Duration.zero;
  bool isPlaying = false;
  bool isLoading = false;
  bool hasStarted = false; // Track if audio has started playing
  bool isCompleted = false; // Track if audio has completed

  late List<double> _waveformHeights; // pre-generated random heights

  /// Anchors the progress-bar tap maths to the bar itself. The old code read
  /// the whole card's RenderBox, so a tap mapped to the wrong position.
  final _progressBarKey = GlobalKey();

  // Stream subscriptions to properly dispose them
  StreamSubscription<Duration?>? _durationSubscription;
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration>? _bufferedPosition;
  StreamSubscription<PlayerState>? _playerStateSubscription;

  @override
  void initState() {
    super.initState();
    _generateWaveformBars();
    _initPlayer();
    _loadSubtitles();
  }

  Future<void> _initPlayer() async {
    final url = widget.item.soundPath ?? "";
    if (url.isEmpty) return;

    try {
      if (mounted) {
        setState(() {
          isLoading = true;
        });
      }

      // Use URL instead of asset
      await _player.setUrl(url);

      _durationSubscription = _player.durationStream.listen((duration) {
        if (duration != null && mounted) {
          setState(() {
            totalDuration = duration;
            isLoading = false;
          });
        }
      });

      _positionSubscription = _player.positionStream.listen((pos) {
        if (mounted) {
          setState(() {
            currentPosition = pos;
            // Mark as started when position is greater than zero
            if (pos > Duration.zero && !hasStarted) {
              hasStarted = true;
            }
            // Check if audio is completed
            if (totalDuration != Duration.zero && pos >= totalDuration) {
              isCompleted = true;
            } else {
              isCompleted = false;
            }
          });
        }
      });

      _bufferedPosition = _player.bufferedPositionStream.listen((buffered) {
        if (mounted) {
          setState(() {
            bufferedPosition = buffered;
          });
        }
      });

      _playerStateSubscription = _player.playerStateStream.listen((state) {
        if (mounted) {
          setState(() {
            isPlaying = state.playing;
            isLoading = state.processingState == ProcessingState.loading ||
                state.processingState == ProcessingState.buffering;

            // Mark as started when playing begins
            if (state.playing && !hasStarted) {
              hasStarted = true;
            }

            // Check if audio completed
            if (state.processingState == ProcessingState.completed) {
              isCompleted = true;
              isPlaying = false;
            }
          });
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      debugPrint('Error initializing player: $e');
    }
  }

  Future<void> _loadSubtitles() async {
    try {
      // Use provided subtitle URL or fallback to default
      final subtitleUrl = widget.item.fileSrtPath ?? "";

      // Only try to load subtitles if URL is provided
      if (subtitleUrl.isNotEmpty) {
        final response = await http.get(Uri.parse(subtitleUrl));

        if (response.statusCode == 200) {
          final srtString = response.body;

          final regex = RegExp(
            r'(\d+)\s+(\d{2}:\d{2}:\d{2},\d{3}) --> (\d{2}:\d{2}:\d{2},\d{3})\s+([\s\S]*?)(?=\n\n|\Z)',
            multiLine: true,
          );

          final parsed = regex.allMatches(srtString).map((match) {
            final start = _parseSrtTime(match.group(2)!);
            final end = _parseSrtTime(match.group(3)!);
            final text = match.group(4)!.replaceAll('\n', ' ');
            return Subtitle(start: start, end: end, text: "$text ");
          }).toList();

          if (mounted) {
            setState(() {
              subtitles = parsed;
            });
          }
        } else {
          debugPrint(
              'Failed to load subtitles: ${response.statusCode} - ${response.reasonPhrase}');
        }
      } else {
        debugPrint('No subtitle URL provided');
      }
    } catch (e) {
      debugPrint('Error loading subtitles: $e');
    }
  }

  Duration _parseSrtTime(String time) {
    final parts = time.split(RegExp(r'[:,]'));
    return Duration(
      hours: int.parse(parts[0]),
      minutes: int.parse(parts[1]),
      seconds: int.parse(parts[2]),
      milliseconds: int.parse(parts[3]),
    );
  }

  void _onProgressBarTap(double position) async {
    final seekPosition = Duration(
      milliseconds: (position * totalDuration.inMilliseconds).round(),
    );
    await _player.seek(seekPosition);

    // Mark as started when user seeks and reset completion status
    if (!hasStarted && mounted) {
      setState(() {
        hasStarted = true;
        isCompleted = false;
      });
    }
  }

  void _generateWaveformBars() {
    final random = Random();
    _waveformHeights =
        List.generate(35, (_) => 10.0 + random.nextDouble() * 35.0);
  }

  // Calculate remaining time (countdown) without minus sign
  Duration get remainingTime {
    if (totalDuration == Duration.zero) return Duration.zero;
    final remaining = totalDuration - currentPosition;
    return remaining.isNegative ? Duration.zero : remaining;
  }

  @override
  void dispose() {
    // Cancel all stream subscriptions
    _durationSubscription?.cancel();
    _positionSubscription?.cancel();
    _bufferedPosition?.cancel();
    _playerStateSubscription?.cancel();

    // Dispose the player
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Container(
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal:edge ,vertical: edge/ 2),
            width: width.w,
            decoration: BoxDecoration(
              color: mainBlueColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(radiusInput),
                topRight: Radius.circular(radiusInput),
              ),
            ),
            //child: TitleText(text: "paragraph".tr(args: [(1+index).toString()]),align: .start,color: whiteColor,fontSize: 16,),
            child:  TitleText(
              text: "${1+widget.index}.${item.heading ?? ""}",
              fontSize: 15,
              color: whiteColor,
              align: TextAlign.start,
            ),
          ),
          SizedBox(height: edge / 4),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge,vertical: edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubTitleText(
                  text: item.description ?? "",
                  fontSize: 16,
                  color: mainBlueColor,
                  align: TextAlign.start,
                ),
                SizedBox(height: edge /2),
                Container(
                  decoration: BoxDecoration(
                    color: blue100,
                    borderRadius: BorderRadius.circular(radiusInner),
                  ),
                  padding: EdgeInsets.symmetric(
                      horizontal: edge * 0.4, vertical: edge * 0.6),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        showPlayer(),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: Skeletonizer(
                              enabled: isLoading,
                              child: isLoading
                                  ? _buildSkeletonProgressBar()
                                  : _buildCustomProgressBar(),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 35,
                          child: Skeletonizer(
                            enabled: isLoading,
                            child: SubTitleText(
                              text: isLoading
                                  ? "00:00"
                                  : "${remainingTime.inMinutes}:${(remainingTime.inSeconds % 60).toString().padLeft(2, '0')}",
                              fontSize: 16,
                              color: blue800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: edge * 0.7),
                // 📝 Subtitles (interactive)
                if (item.fileSrtPath != null && item.fileSrtPath!.isNotEmpty)
                  audioText(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomProgressBar() {
    final totalMs = totalDuration.inMilliseconds.toDouble();
    final currentMs = currentPosition.inMilliseconds.toDouble();
    final bufferedMs = bufferedPosition.inMilliseconds.toDouble();

    if (totalMs <= 0) return Container();

    final currentProgress = currentMs / totalMs;
    final bufferedProgress = bufferedMs / totalMs;

    return Container(
      key: _progressBarKey,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: blue100,
      ),
      child: GestureDetector(
        onTapDown: (details) {
          // Measure against the bar, not the whole card, so the tap maps to the
          // position the user actually pointed at.
          final box =
              _progressBarKey.currentContext?.findRenderObject() as RenderBox?;
          if (box == null || box.size.width <= 0) return;
          final localPosition = box.globalToLocal(details.globalPosition);
          final tapPosition = localPosition.dx / box.size.width;
          _onProgressBarTap(tapPosition.clamp(0.0, 1.0));
        },
        child: CustomPaint(
          size: Size(double.infinity, 50),
          painter: AudioProgressPainter(
            currentProgress: currentProgress,
            bufferedProgress: bufferedProgress,
            isPlaying: isPlaying,
            hasStarted: hasStarted,
            waveformHeights: _waveformHeights,
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonProgressBar() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: soundWaveBackground,
      ),
      child: Row(
        children: List.generate(35, (index) {
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              child: Skeleton.shade(
                child: Container(
                  height: 20 + (index % 4) * 10, // Varying heights for skeleton
                  decoration: BoxDecoration(
                    color: blue200,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget audioText() {
    return Skeletonizer(
      enabled: isLoading,
      child: isLoading
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(10, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Skeleton.shade(
                    child: Container(
                      height: 20,
                      width: double.infinity - (index % 3) * 50,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                );
              }),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(
                  text: "Subtitles",
                  fontSize: 18,
                  color: blue800,
                  align: TextAlign.start,
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: blue800,
                      fontWeight: FontWeight.w400,
                      fontSize: 17,
                      fontFamily: fontName,
                      height: 1.4,
                      decoration: TextDecoration.none,
                    ),
                    children: subtitles.map((sub) {
                      final isActive = isPlaying &&
                          currentPosition >= sub.start &&
                          currentPosition <= sub.end;

                      return TextSpan(
                        text: sub.text,
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          backgroundColor:
                              isActive ? Colors.yellow.shade300 : null,
                          color: blue800,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => _player.seek(sub.start),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
    );
  }

  StreamBuilder<PlayerState> showPlayer() {
    return StreamBuilder<PlayerState>(
      stream: _player.playerStateStream,
      builder: (context, snapshot) {
        final state = snapshot.data;
        final playing = state?.playing ?? false;

        // Show play button if completed or not playing
        final showPlayButton = isCompleted || !playing;

        return Skeletonizer(
          enabled: isLoading,
          child: IconButton(
            icon: isLoading
                ? Skeleton.shade(
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : showPlayButton
                    ? SvgPicture.asset(Assets.svgsPlayButton,
                        width: 30, height: 30)
                    : Icon(Icons.pause, size: 30, color: mainBlueColor),
            onPressed: isLoading
                ? null
                : () async {
                    if (isCompleted) {
                      // Restart from beginning when completed
                      await _player.seek(Duration.zero);
                      await _player.play();
                      setState(() {
                        isCompleted = false;
                        hasStarted = true;
                      });
                    } else if (playing) {
                      await _player.pause();
                    } else {
                      await _player.play();
                    }
                  },
          ),
        );
      },
    );
  }
}

class Subtitle {
  final Duration start;
  final Duration end;
  final String text;

  Subtitle({
    required this.start,
    required this.end,
    required this.text,
  });
}
