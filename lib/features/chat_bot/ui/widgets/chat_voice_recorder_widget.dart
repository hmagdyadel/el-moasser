import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/constants/string_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


class ChatVoiceRecorderWidget extends StatefulWidget {
  const ChatVoiceRecorderWidget({
    super.key,
    required this.isRecording,
    required this.onSend,
    required this.onCancel,
  });

  final bool isRecording;
  final void Function(File audioFile, int durationMs) onSend;
  final VoidCallback onCancel;

  @override
  State<ChatVoiceRecorderWidget> createState() =>
      _ChatVoiceRecorderWidgetState();
}

enum _VoiceUIState { recording, preview, error }

class _ChatVoiceRecorderWidgetState extends State<ChatVoiceRecorderWidget>
    with SingleTickerProviderStateMixin {
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  _VoiceUIState _uiState = _VoiceUIState.recording;

  // Recording
  Timer? _timer;
  int _recordingSeconds = 0;
  String? _recordedPath;

  // Preview playback
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _total = Duration.zero;

  // Pulsing animation for recording mic
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  String? _errorMsg;

  // ─── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.92, end: 1.14).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _player.playerStateStream.listen((s) {
      if (!mounted) return;
      setState(() => _isPlaying = s.playing);
      if (s.processingState == ProcessingState.completed) {
        _player.stop();
        _player.seek(Duration.zero);

        if (mounted) setState(() => _isPlaying = false);
      }
    });

    _player.positionStream.listen((pos) {
      if (!mounted) return;
      setState(() => _position = pos);
    });

    if (widget.isRecording) _startRecording();
  }

  @override
  void didUpdateWidget(covariant ChatVoiceRecorderWidget old) {
    super.didUpdateWidget(old);
    // Parent released the long press → stop recording → show preview
    if (old.isRecording && !widget.isRecording) {
      _stopRecording();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseCtrl.dispose();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  // ─── Recording ────────────────────────────────────────────────────────────

  Future<void> _startRecording() async {
    // Request permission if needed
    if (!await _recorder.hasPermission()) {
      final status = await Permission.microphone.request();
      if (!status.isGranted) {
        if (mounted) {
          setState(() {
            _uiState = _VoiceUIState.error;
            _errorMsg = 'Microphone permission is required.';
          });
        }
        return;
      }
    }

    try {
      final dir = await getTemporaryDirectory();
      final path =
          '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
        ),
        path: path,
      );

      _recordingSeconds = 0;
      _pulseCtrl.repeat(reverse: true);

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() => _recordingSeconds++);
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _uiState = _VoiceUIState.error;
          _errorMsg = 'Could not start recording.';
        });
      }
    }
  }

  Future<void> _stopRecording() async {
    _timer?.cancel();
    _pulseCtrl.stop();

    try {
      final path = await _recorder.stop();

      if (path != null && _recordingSeconds >= 1) {
        _recordedPath = path;
        final dur = await _player.setFilePath(path);
        if (mounted) {
          setState(() {
            _total =
                dur ?? Duration(seconds: _recordingSeconds);
            _uiState = _VoiceUIState.preview;
          });
        }
      } else {
        // Recording too short — discard silently
        widget.onCancel();
      }
    } catch (_) {
      widget.onCancel();
    }
  }

  void _deleteRecording() {
    _player.stop();
    try {
      if (_recordedPath != null) File(_recordedPath!).deleteSync();
    } catch (_) {}
    widget.onCancel();
  }

  void _sendRecording() {
    if (_recordedPath == null) return;
    _player.stop();
    widget.onSend(File(_recordedPath!), _recordingSeconds * 1000);
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  String _fmtSec(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  String _fmtDur(Duration d) =>
      '${d.inMinutes.remainder(60).toString().padLeft(2, '0')}:${d.inSeconds.remainder(60).toString().padLeft(2, '0')}';

  double get _maxMs =>
      _total.inMilliseconds > 0
          ? _total.inMilliseconds.toDouble()
          : (_recordingSeconds * 1000.0).clamp(1, double.infinity);

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
          bottom: (edge * 2) + keyboardInset, top: edge / 2),
      color: whiteColor,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 70, maxHeight: 80),
        padding: EdgeInsets.symmetric(
            horizontal: edge, vertical: edge * 0.5),
        color: whiteColor,
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    switch (_uiState) {
      case _VoiceUIState.recording:
        return _buildRecordingRow();
      case _VoiceUIState.preview:
        return _buildPreviewRow();
      case _VoiceUIState.error:
        return _buildErrorRow();
    }
  }

  // ─── Recording row ────────────────────────────────────────────────────────

  Widget _buildRecordingRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Cancel tap target
        PressScale(
          onTap: () async {
            _timer?.cancel();
            _pulseCtrl.stop();
            await _recorder.stop();
            widget.onCancel();
          },
          child: Row(
            children: [
              Icon(Icons.chevron_left_rounded,
                  color: blue400, size: 20),
              Text(
                'Cancel',
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: fontName,
                  color: blue400,
                ),
              ),
            ],
          ),
        ),

        const Spacer(),

        // Elapsed timer
        Text(
          _fmtSec(_recordingSeconds),
          style: TextStyle(
            fontSize: 16,
            fontFamily: fontName,
            fontWeight: FontWeight.w600,
            color: blue800,
            letterSpacing: 1,
          ),
        ),

        const SizedBox(width: 4),

        // Blinking red dot
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 700),
          builder: (_, v, _) => Opacity(
            opacity: v < 0.5 ? v * 2 : (1 - v) * 2,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFE53935),
                shape: BoxShape.circle,
              ),
            ),
          ),
          onEnd: () => setState(() {}), // retrigger
        ),

        const SizedBox(width: 12),

        // Pulsing mic button
        AnimatedBuilder(
          animation: _pulseAnim,
          builder: (_, child) =>
              Transform.scale(scale: _pulseAnim.value, child: child),
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFE53935),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE53935).withValues(alpha: 0.45),
                  blurRadius: 18,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: const Icon(Icons.mic_rounded,
                color: Colors.white, size: 24),
          ),
        ),
      ],
    );
  }

  // ─── Preview row ──────────────────────────────────────────────────────────

  Widget _buildPreviewRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Delete button
        _IconRound(
          icon: Icons.delete_outline_rounded,
          color: mainRedColor,
          bg: mainRedColor.withValues(alpha: 0.1),
          onTap: _deleteRecording,
        ),

        const SizedBox(width: 8),

        // Play / Pause
        _IconRound(
          icon: _isPlaying
              ? Icons.pause_rounded
              : Icons.play_arrow_rounded,
          color: Colors.white,
          bg: aiColor,
          shadow: aiColor.withValues(alpha: 0.35),
          onTap: _isPlaying ? _player.pause : _player.play,
        ),

        const SizedBox(width: 8),

        // Waveform + scrub + duration
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MiniWaveform(
                progress: _position.inMilliseconds / _maxMs,
              ),
              SizedBox(
                height: 18,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 5),
                    overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 10),
                    trackHeight: 2.5,
                    activeTrackColor: aiColor,
                    inactiveTrackColor:
                    aiColor.withValues(alpha: 0.3),
                    thumbColor: aiColor,
                  ),
                  child: Slider(
                    value: _position.inMilliseconds
                        .clamp(0, _maxMs).toDouble(),
                    max: _maxMs,
                    onChanged: (v) => _player.seek(
                        Duration(milliseconds: v.round())),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(
                  _isPlaying
                      ? _fmtDur(_position)
                      : _fmtDur(_total),
                  style: TextStyle(
                    fontSize: 11,
                    fontFamily: fontName,
                    color: blue400,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 8),

        // Send button
        PressScale(
          onTap: _sendRecording,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: aiColor,
              boxShadow: [
                BoxShadow(
                  color: aiColor.withValues(alpha: 0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.send_rounded,
                color: Colors.white, size: 22),
          ),
        ),
      ],
    );
  }

  // ─── Error row ────────────────────────────────────────────────────────────

  Widget _buildErrorRow() {
    return Row(
      children: [
        Icon(Icons.error_outline_rounded, color: mainRedColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            _errorMsg ?? 'Recording failed.',
            style: TextStyle(
              fontSize: 13,
              fontFamily: fontName,
              color: mainRedColor,
            ),
          ),
        ),
        PressScale(
          onTap: widget.onCancel,
          child: Icon(Icons.close_rounded, color: blue400),
        ),
      ],
    );
  }
}

// ─── Reusable round icon button ───────────────────────────────────────────────

class _IconRound extends StatelessWidget {
  const _IconRound({
    required this.icon,
    required this.color,
    required this.bg,
    required this.onTap,
    this.shadow,
  });

  final IconData icon;
  final Color color;
  final Color bg;
  final VoidCallback onTap;
  final Color? shadow;

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bg,
          boxShadow: shadow != null
              ? [BoxShadow(color: shadow!, blurRadius: 8)]
              : null,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
    );
  }
}

// ─── Mini waveform bars ───────────────────────────────────────────────────────

class _MiniWaveform extends StatelessWidget {
  const _MiniWaveform({required this.progress});

  final double progress; // 0.0 – 1.0

  static const List<double> _bars = [
    7, 13, 5, 17, 9, 15, 7, 11, 19, 6, 14, 8, 16, 10, 7,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(_bars.length, (i) {
          final active = (i / _bars.length) <= progress.clamp(0, 1);
          return AnimatedContainer(
            duration: const Duration(milliseconds: 60),
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            width: 3,
            height: _bars[i],
            decoration: BoxDecoration(
              color: active
                  ? aiColor
                  : aiColor.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }
}
