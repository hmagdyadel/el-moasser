import 'dart:async';
import 'dart:math';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../../../core/theming/widgets/audio_progress_painter.dart';
import '../../services/audio_service.dart'; // adjust to your path
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String src;

  const AudioPlayerWidget({super.key, required this.src});

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  final AudioService _service = AudioService();

  bool _playing = false;
  bool _loading = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  late final List<double> _waveformHeights;

  late final StreamSubscription _stateSub;
  late final StreamSubscription _positionSub;
  late final StreamSubscription _durationSub;

  @override
  void initState() {
    super.initState();

    // Generate random waveform bars once — same as VoiceOnlyWidget
    _waveformHeights = List.generate(
      80,
          (_) => 4.0 + Random().nextDouble() * 36.0,
    );

    _durationSub = _service.audioPlayer.durationStream.listen((d) {
      if (d != null && mounted) setState(() => _duration = d);
    });

    _positionSub = _service.audioPlayer.positionStream.listen((p) {
      if (_playing && mounted) setState(() => _position = p);
    });

    _stateSub = _service.audioPlayer.playerStateStream.listen((state) {
      if (!mounted) return;
      setState(() {
        _playing = state.playing;
        _loading = state.processingState == ProcessingState.loading ||
            state.processingState == ProcessingState.buffering;

        if (state.processingState == ProcessingState.completed) {
          _playing = false;
          _position = Duration.zero;
        }
      });
    });
  }

  @override
  void dispose() {
    _stateSub.cancel();
    _positionSub.cancel();
    _durationSub.cancel();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _service.audioPlayer.pause();
    } else {
      await _service.playAudio(
        src: widget.src,
        isAsset: false,
        onComplete: () {
          if (mounted) setState(() => _position = Duration.zero);
        },
      );
    }
  }

  Future<void> _seekFromTap(TapUpDetails details, double widgetWidth) async {
    final ratio = (details.localPosition.dx / widgetWidth).clamp(0.0, 1.0);
    final target = Duration(
      milliseconds: (_duration.inMilliseconds * ratio).toInt(),
    );
    await _service.audioPlayer.seek(target);
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  double get _progress {
    if (_duration.inMilliseconds == 0) return 0.0;
    return (_position.inMilliseconds / _duration.inMilliseconds).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4,horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: mainBlueColor),
      ),
      child: Row(
        children: [
          // ── Play / Pause button ──────────────────────────────
          PressScale(
            onTap: _loading ? null : _toggle,
            child: Container(
              width: 44,
              height: 44,
              decoration:  BoxDecoration(
                shape: BoxShape.circle,
                color: mainBlueColor,
              ),
              child: _loading
                  ? const Padding(
                padding: EdgeInsets.all(10),
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
                  : Icon(
                _playing ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // ── Waveform + timestamps ────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Waveform — tappable to seek
                LayoutBuilder(
                  builder: (context, constraints) {
                    return GestureDetector(
                      onTapUp: (d) => _seekFromTap(d, constraints.maxWidth),
                      child: CustomPaint(
                        size: Size(constraints.maxWidth, 48),
                        painter: AudioProgressPainter(
                          currentProgress: _progress,
                          bufferedProgress: 0,
                          isPlaying: _playing,
                          hasStarted: _position.inMilliseconds > 0,
                          waveformHeights: _waveformHeights,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 4),

                // Timestamps
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _fmt(_position),
                      style: const TextStyle(
                        fontSize: 11,
                        color: blue800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      _fmt(_duration),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}