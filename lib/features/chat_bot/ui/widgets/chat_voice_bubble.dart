import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/constants/string_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../data/models/chat_message.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Voice-message bubble with play/pause, scrub bar and duration counter.
class ChatVoiceBubble extends StatefulWidget {
  const ChatVoiceBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  State<ChatVoiceBubble> createState() => _ChatVoiceBubbleState();
}

class _ChatVoiceBubbleState extends State<ChatVoiceBubble>
    with AutomaticKeepAliveClientMixin {
  late final AudioPlayer _player;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _total = Duration.zero;
  bool _ready = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _load();
  }

  Future<void> _load() async {
    if (widget.message.mediaPath == null) return;
    try {
      String path = widget.message.mediaPath!;
      bool isLocalFile = File(path).existsSync();
      if (!isLocalFile) {
        String cleanBase64 = path;
        if (cleanBase64.contains(',')) {
          cleanBase64 = cleanBase64.split(',').last;
        }
        cleanBase64 = cleanBase64.replaceAll(RegExp(r'\s+'), '');
        final bytes = base64Decode(cleanBase64);
        final tempDir = await getTemporaryDirectory();
        final tempFile = File('${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a');
        await tempFile.writeAsBytes(bytes);
        path = tempFile.path;
      }

      final dur = await _player.setFilePath(path);
      if (!mounted) return;
      setState(() {
        _total = dur ??
            Duration(
                milliseconds: widget.message.voiceDurationMs ?? 0);
        _ready = true;
      });

      _player.positionStream.listen((pos) {
        if (!mounted) return;
        setState(() => _position = pos);
      });

      _player.playerStateStream.listen((s) {
        if (!mounted) return;
        setState(() => _isPlaying = s.playing);
        if (s.processingState == ProcessingState.completed) {
          _player.stop();
          _player.seek(Duration.zero);
          if (mounted) setState(() => _isPlaying = false);
        }
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  double get _maxMs =>
      _total.inMilliseconds > 0
          ? _total.inMilliseconds.toDouble()
          : (widget.message.voiceDurationMs?.toDouble() ?? 1.0);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isUser = widget.message.isUser;
    final accent = isUser ? aiColor: aiColor;
    final accentFaded = accent.withValues(alpha: 0.35);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Play / Pause button
        PressScale(
          onTap: _ready
              ? () => _isPlaying ? _player.pause() : _player.play()
              : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isUser ? aiColor : aiColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: isUser ? Colors.white : Colors.white,
                size: 22,
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // Waveform bars + scrub
        SizedBox(
          width: 150,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Fake waveform bars
              _WaveformBars(
                progress: _maxMs > 0
                    ? _position.inMilliseconds / _maxMs
                    : 0.0,
                accent: accent,
                accentFaded: accentFaded,
              ),

              const SizedBox(height: 4),

              // Scrub slider
              SizedBox(
                height: 16,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 5),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 10),
                    trackHeight: 2.5,
                    activeTrackColor: accent,
                    inactiveTrackColor: accentFaded,
                    thumbColor: accent,
                  ),
                  child: Slider(
                    value:
                        _position.inMilliseconds.clamp(0, _maxMs).toDouble(),
                    max: _maxMs,
                    onChanged: _ready
                        ? (v) => _player
                            .seek(Duration(milliseconds: v.round()))
                        : null,
                  ),
                ),
              ),

              // Duration label
              Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  _isPlaying ? _fmt(_position) : _fmt(_total),
                  style: TextStyle(
                    fontSize: 11,
                    fontFamily: fontName,
                    color: isUser
                        ? Colors.white70
                        : blue500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Animated fake waveform bars for voice messages.
class _WaveformBars extends StatelessWidget {
  const _WaveformBars({
    required this.progress,
    required this.accent,
    required this.accentFaded,
  });

  final double progress; // 0.0 – 1.0
  final Color accent;
  final Color accentFaded;

  static const List<double> _heights = [
    8, 14, 6, 18, 10, 16, 8, 12, 20, 7,
    15, 9, 17, 11, 8, 14, 6, 18, 10, 16,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(_heights.length, (i) {
          final ratio = i / _heights.length;
          final active = ratio <= progress;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            width: 3,
            height: _heights[i],
            decoration: BoxDecoration(
              color: active ? accent : accentFaded,
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}
