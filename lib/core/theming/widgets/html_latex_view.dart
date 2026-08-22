import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:video_player/video_player.dart';

import 'audio_player_widget.dart';

class HtmlLatexView extends StatefulWidget {
  final String htmlText;
  final bool isBody;
  final bool isCentered;

  /// Fallback alignment used when the HTML itself does not specify a direction.
  ///
  /// Direction priority (highest first):
  ///   1. An explicit `dir="rtl"`/`dir="ltr"` attribute in the HTML.
  ///   2. This [isRTL] parameter (when not null).
  ///   3. Arabic-character auto-detection on the element's text.
  final bool? isRTL;

  const HtmlLatexView({
    super.key,
    required this.htmlText,
    this.isBody = false,
    this.isCentered = false,
    this.isRTL,
  });

  @override
  State<HtmlLatexView> createState() => _HtmlLatexViewState();
}

class _HtmlLatexViewState extends State<HtmlLatexView> {
  final GlobalKey _key = GlobalKey();

  // ================= DEFAULT STYLE (3rd priority) =================
  TextStyle get _baseStyle => const TextStyle(
    fontSize: 16,
    color: Colors.black,
  );

  // ================= COLOR =================
  Color? _parseColor(String? c) {
    if (c == null) return null;
    c = c.trim();

    if (c.startsWith('#')) {
      c = c.substring(1);
      if (c.length == 6) {
        return Color(int.parse('FF$c', radix: 16));
      }
    }
    return null;
  }

  // ================= CSS =================
  Map<String, String> _parseStyles(String? style) {
    final map = <String, String>{};
    if (style == null) return map;

    for (final part in style.split(';')) {
      final kv = part.split(':');
      if (kv.length == 2) {
        map[kv[0].trim()] = kv[1].trim();
      }
    }
    return map;
  }

  // ================= BLOCK IMAGE =================
  // Used when <img> appears as a direct child of the body (standalone block).
  Widget _image(dom.Element e) {
    final src = e.attributes['src'] ?? '';
    if (src.isEmpty) return const SizedBox();

    final w = double.tryParse(e.attributes['width'] ?? '');
    final h = double.tryParse(e.attributes['height'] ?? '');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          src,
          width: w,
          height: h,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) =>
          const Icon(Icons.broken_image, color: Colors.grey),
        ),
      ),
    );
  }

  // ================= INLINE IMAGE =================
  // Used when <img> appears inside a <p> or other inline context.
  // No block-level margin/alignment so it sits on the same line as text.
  Widget _inlineImage(dom.Element e) {
    final src = e.attributes['src'] ?? '';
    if (src.isEmpty) return const SizedBox();

    final w = double.tryParse(e.attributes['width'] ?? '');
    final h = double.tryParse(e.attributes['height'] ?? '');

    return Image.network(
      src,
      width: w,
      height: h ?? 80, // sensible default height for inline
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) =>
      const Icon(Icons.broken_image, color: Colors.grey),
    );
  }

  // ================= BLOCK VIDEO =================
  // Used when <video> appears as a direct child of the body (standalone block).
  Widget _video(dom.Element e) {
    final src = e.attributes['src'] ?? '';
    if (src.isEmpty) return const SizedBox();

    final w = double.tryParse(e.attributes['width'] ?? '');
    final h = double.tryParse(e.attributes['height'] ?? '');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      alignment: Alignment.center,
      child: _VideoPlayerWidget(
        src: src,
        width: w,
        height: h ?? 200,
      ),
    );
  }

  // ================= INLINE VIDEO =================
  // Used when <video> appears inside a <p> or other inline context.
  Widget _inlineVideo(dom.Element e) {
    final src = e.attributes['src'] ?? '';
    if (src.isEmpty) return const SizedBox();

    final w = double.tryParse(e.attributes['width'] ?? '');
    final h = double.tryParse(e.attributes['height'] ?? '');

    return _VideoPlayerWidget(
      src: src,
      width: w,
      height: h ?? 120,
    );
  }

  // ================= CONTAINER (BOX) STYLE =================
  // Reads block-level CSS (background, padding, margin, radius, border) off an
  // element so a styled <div> renders as a real card instead of plain text.
  // Returns null when none of these are present (so existing markup is
  // unaffected and keeps its original layout).
  _BoxStyle? _parseBoxStyle(Map<String, String> css) {
    final bg = _parseColor(css['background-color'] ?? css['background']);
    final padding = _parseSpacing(css['padding']);
    final margin = _parseSpacing(css['margin']);
    final radius = _parseFirstPx(css['border-radius']);
    final borderLeft = css['border-left'];

    if (bg == null &&
        padding == null &&
        margin == null &&
        radius == null &&
        borderLeft == null) {
      return null;
    }

    return _BoxStyle(
      background: bg,
      padding: padding ?? EdgeInsets.zero,
      margin: margin,
      radius: radius ?? 0,
      borderLeftColor: borderLeft != null ? _parseColor(_lastToken(borderLeft)) : null,
    );
  }

  // Parses a CSS spacing shorthand ("16px 18px", "10px 0", "12px") into insets.
  EdgeInsets? _parseSpacing(String? value) {
    if (value == null) return null;
    final parts = value
        .trim()
        .split(RegExp(r'\s+'))
        .map((p) => double.tryParse(p.replaceAll('px', '')) ?? 0)
        .toList();
    if (parts.isEmpty) return null;
    switch (parts.length) {
      case 1:
        return EdgeInsets.all(parts[0]);
      case 2:
        return EdgeInsets.symmetric(vertical: parts[0], horizontal: parts[1]);
      case 3:
        return EdgeInsets.only(top: parts[0], right: parts[1], bottom: parts[2], left: parts[1]);
      default:
        return EdgeInsets.only(top: parts[0], right: parts[1], bottom: parts[2], left: parts[3]);
    }
  }

  double? _parseFirstPx(String? value) {
    if (value == null) return null;
    final first = value.trim().split(RegExp(r'\s+')).first;
    return double.tryParse(first.replaceAll('px', ''));
  }

  // Grabs the last whitespace-separated token, e.g. the color in "1px solid #ccc".
  String _lastToken(String value) => value.trim().split(RegExp(r'\s+')).last;

  static const _blockTags = {
    'div', 'p', 'ul', 'ol', 'hr', 'blockquote', 'pre', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'img', 'video',
  };

  bool _hasBlockChildren(dom.Element e) =>
      e.children.any((c) => _blockTags.contains(c.localName));

  // ================= STYLE MERGE =================
  TextStyle _mergeStyle(TextStyle base, Map<String, String> css) {
    var t = base;

    if (css['color'] != null) {
      final c = _parseColor(css['color']);
      if (c != null) t = t.copyWith(color: c);
    }

    if (css['font-size'] != null) {
      final size = double.tryParse(css['font-size']!.replaceAll('px', ''));
      if (size != null) t = t.copyWith(fontSize: size);
    }

    if (css['font-weight'] == 'bold') {
      t = t.copyWith(fontWeight: FontWeight.bold);
    }

    if (css['font-style'] == 'italic') {
      t = t.copyWith(fontStyle: FontStyle.italic);
    }

    if (css['text-decoration']?.contains('underline') ?? false) {
      t = t.copyWith(decoration: TextDecoration.underline);
    }

    return t;
  }

  // ================= INLINE BUILDER =================
  Widget _inline(dom.Node root, TextStyle style) {
    final spans = <InlineSpan>[];

    void walk(dom.Node n, TextStyle current) {
      // TEXT
      if (n.nodeType == dom.Node.TEXT_NODE) {
        final text = n.text ?? '';
        if (text.isNotEmpty) {
          spans.add(TextSpan(text: text, style: current));
        }
        return;
      }

      if (n is! dom.Element) return;

      final e = n;

      // Merge inline CSS
      final merged = _mergeStyle(
        current,
        _parseStyles(e.attributes['style']),
      );

      // ===== MATH =====
      if (e.classes.contains('math')) {

        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Math.tex(
              e.text.trim(),
              textStyle: merged,
              onErrorFallback: (FlutterMathException err) {
                debugPrint(err.message);
                return Text(
                  'ERROR: ${err.message}',
                  style: const TextStyle(color: Colors.red),
                );
              },
            ),
          ),
        );
        return;
      }

      // ===== IMAGE =====
      if (e.localName == 'img') {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: _inlineImage(e),
          ),
        );
        return;
      }

      // ===== VIDEO =====
      if (e.localName == 'video') {
        final src = e.attributes['src'] ?? '';
        if (src.isNotEmpty) {
          spans.add(
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: _inlineVideo(e),
            ),
          );
        }
        return;
      }

      // ===== AUDIO =====
      if (e.localName == 'audio') {
        final src = e.attributes['src'] ?? '';
        if (src.isNotEmpty) {
          spans.add(
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: AudioPlayerWidget(src: src),
            ),
          );
        }
        return;
      }

      // ===== LINK =====
      if (e.localName == 'a') {
        spans.add(
          TextSpan(
            text: e.text,
            style: merged.copyWith(
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {

              },
          ),
        );
        return;
      }

      // Tag styles
      TextStyle finalStyle = merged;

      if (e.localName == 'strong' || e.localName == 'b') {
        finalStyle = finalStyle.copyWith(
          fontWeight: FontWeight.bold,
        );
      }

      if (e.localName == 'em' || e.localName == 'i') {
        finalStyle = finalStyle.copyWith(
          fontStyle: FontStyle.italic,
        );
      }

      if (e.localName == 'u') {
        finalStyle = finalStyle.copyWith(
          decoration: TextDecoration.underline,
        );
      }

      // Walk children
      for (final child in e.nodes) {
        walk(child, finalStyle);
      }
    }

    // IMPORTANT:
    // Start from the node itself instead of its children.
    walk(root, style);

    TextDirection direction = TextDirection.ltr;

    if (root is dom.Element) {
      direction = _directionFor(root);
    }

    return RichText(
      textDirection: direction,
      text: TextSpan(
        style: style,
        children: spans,
      ),
    );
  }

  // Resolves text direction with the following priority (highest first):
  //   1. An explicit dir="rtl"/"ltr" attribute on the element.
  //   2. The widget-level [isRTL] fallback (when provided).
  //   3. Arabic-character detection in the element's text.
  TextDirection _directionFor(dom.Element el) {
    final dir = el.attributes['dir']?.toLowerCase();
    if (dir == 'rtl') return TextDirection.rtl;
    if (dir == 'ltr') return TextDirection.ltr;

    if (widget.isRTL != null) {
      return widget.isRTL! ? TextDirection.rtl : TextDirection.ltr;
    }

    return RegExp(r'[؀-ۿ]').hasMatch(el.text)
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  // ================= LIST =================
  Widget _list(dom.Element el, TextStyle style, bool ordered) {
    final items = el.children.where((e) => e.localName == 'li').toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(items.length, (i) {
        final li = items[i];
        final spans = <InlineSpan>[];

        void walk(dom.Node n, TextStyle s) {
          if (n.nodeType == dom.Node.TEXT_NODE) {
            final t = n.text ?? '';
            if (t.isNotEmpty) spans.add(TextSpan(text: t, style: s));
            return;
          }

          if (n is! dom.Element) return;

          final e = n;

          if (e.classes.contains('math')) {
            spans.add(WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Math.tex(e.text.trim(), textStyle: s),
            ));
            return;
          }

          if (e.localName == 'img') {
            final src = e.attributes['src'] ?? '';
            final width = double.tryParse(e.attributes['width'] ?? '');

            spans.add(WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Image.network(
                src,
                width: width ?? 18,
                fit: BoxFit.contain,
              ),
            ));
            return;
          }

          final merged = _mergeStyle(s, _parseStyles(e.attributes['style']));

          // Tag-based styling inside list items
          TextStyle finalStyle = merged;

          if (e.localName == 'strong' || e.localName == 'b') {
            finalStyle = finalStyle.copyWith(fontWeight: FontWeight.bold);
          }

          if (e.localName == 'em' || e.localName == 'i') {
            finalStyle = finalStyle.copyWith(fontStyle: FontStyle.italic);
          }

          if (e.localName == 'u') {
            finalStyle =
                finalStyle.copyWith(decoration: TextDecoration.underline);
          }

          for (final c in e.nodes) {
            walk(c, finalStyle);
          }
        }

        for (final c in li.nodes) {
          walk(c, style);
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ordered ? '${i + 1}. ' : '• ', style: style),
              Expanded(
                child: RichText(
                  text: TextSpan(style: style, children: spans),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ================= MAIN PARSER =================
  List<Widget> _parse(String html) {
    final doc = html_parser.parse(html);
    final widgets = <Widget>[];

    void process(dom.Element e, TextStyle style, bool isLast) {
      final merged = _mergeStyle(style, _parseStyles(e.attributes['style']));



      // BLOCK IMAGE (standalone <img> outside any paragraph)
      if (e.localName == 'img') {
        widgets.add(_image(e));
        return;
      }

      // BLOCK VIDEO (standalone <video> outside any paragraph)
      if (e.localName == 'video') {
        widgets.add(_video(e));
        return;
      }

      // HEADINGS
      if (['h1', 'h2', 'h3', 'h4', 'h5', 'h6'].contains(e.localName)) {
        widgets.add(Container(
          margin: EdgeInsets.only(bottom: isLast ? 0 : 8),
          child: Text(
            e.text,
            style: merged.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ));
        return;
      }

      // HORIZONTAL RULE
      if (e.localName == 'hr') {
        final css = _parseStyles(e.attributes['style']);
        widgets.add(Container(
          margin: EdgeInsets.symmetric(vertical: isLast ? 0 : 8),
          height: 1,
          color: _parseColor(css['border-top']?.split(RegExp(r'\s+')).last) ??
              Colors.black.withValues(alpha: 0.12),
        ));
        return;
      }

      // PARAGRAPH / DIV
      if (e.localName == 'p' || e.localName == 'div') {
        final css = _parseStyles(e.attributes['style']);
        final box = _parseBoxStyle(css);

        // Styled container: render as a real card and recurse into its block
        // children so nested divs / <hr> keep their own layout.
        if (box != null && _hasBlockChildren(e)) {
          widgets.add(Container(
            margin: box.margin ?? EdgeInsets.only(bottom: isLast ? 0 : 10),
            padding: box.padding,
            decoration: BoxDecoration(
              color: box.background,
              borderRadius: BorderRadius.circular(box.radius),
              border: box.borderLeftColor != null
                  ? Border(left: BorderSide(color: box.borderLeftColor!, width: 4))
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: _parse(e.innerHtml),
            ),
          ));
          return;
        }

        widgets.add(Container(
          margin: box?.margin ?? EdgeInsets.only(bottom: isLast ? 0 : 10),
          padding: box?.padding ?? EdgeInsets.zero,
          decoration: box == null
              ? null
              : BoxDecoration(
                  color: box.background,
                  borderRadius: BorderRadius.circular(box.radius),
                ),
          child: _inline(e, merged),
        ));
        return;
      }

      // UNORDERED LIST
      if (e.localName == 'ul') {
        widgets.add(_list(e, merged, false));
        return;
      }

      // ORDERED LIST
      if (e.localName == 'ol') {
        widgets.add(_list(e, merged, true));
        return;
      }

      // BLOCKQUOTE
      if (e.localName == 'blockquote') {
        widgets.add(Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(width: 4)),
          ),
          child: _inline(e, merged),
        ));
        return;
      }

      // PRE / CODE BLOCK
      if (e.localName == 'pre') {
        final css = _parseStyles(e.attributes['style']);
        final bg = _parseColor(css['background-color']);
        final fg = _parseColor(css['color']);

        // Direction priority: explicit dir attribute → isRTL fallback →
        // existing RTL default (unchanged when neither is provided).
        final dir = e.attributes['dir']?.toLowerCase();
        final TextDirection preDirection;
        if (dir == 'ltr') {
          preDirection = TextDirection.ltr;
        } else if (dir == 'rtl') {
          preDirection = TextDirection.rtl;
        } else if (widget.isRTL != null) {
          preDirection = widget.isRTL! ? TextDirection.rtl : TextDirection.ltr;
        } else {
          preDirection = TextDirection.rtl;
        }

        widgets.add(Container(
          margin: EdgeInsets.only(bottom: isLast ? 0 : 10),
          padding: const EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(
            color: bg ?? const Color(0xFF263238),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            e.text,
            textDirection: preDirection, // priority-resolved direction

            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: 13,
              color: fg ?? Colors.white,

            ),
          ),
        ));
        return;
      }

      // FALLBACK: render as inline
      widgets.add(_inline(e, merged));
    }

    // Iterate over all body nodes (not just element children) so bare text
    // that sits directly under the body — e.g. plain "content" chunks mixed in
    // with HTML cards — is rendered instead of silently dropped.
    final nodes = doc.body?.nodes ?? [];
    final rendered = nodes.where((n) {
      if (n is dom.Element) return true;
      return (n.text ?? '').trim().isNotEmpty;
    }).toList();

    for (int i = 0; i < rendered.length; i++) {
      final n = rendered[i];
      final isLast = i == rendered.length - 1;
      if (n is dom.Element) {
        process(n, _baseStyle, isLast);
      } else {
        // Top-level text node.
        widgets.add(_textNode(n.text ?? '', _baseStyle, isLast));
      }
    }

    return widgets;
  }

  // Renders a bare text node, honoring newlines and picking direction from its
  // content (Arabic → RTL). Used for loose text at the body root.
  Widget _textNode(String text, TextStyle style, bool isLast) {
    // No element here means no dir attribute, so honor the [isRTL] fallback
    // first and only auto-detect from Arabic characters when it is null.
    final isRtl = widget.isRTL ?? RegExp(r'[؀-ۿ]').hasMatch(text);
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 0 : 10),
      width: double.infinity,
      child: Text(
        text.trim(),
        textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
        style: style,
      ),
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {

    return SizedBox(
      key: _key,
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:widget.isCentered?CrossAxisAlignment.center: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: _parse(widget.htmlText),
      ),
    );
  }
}

// ================= CONTAINER (BOX) STYLE MODEL =================
class _BoxStyle {
  final Color? background;
  final EdgeInsets padding;
  final EdgeInsets? margin;
  final double radius;
  final Color? borderLeftColor;

  const _BoxStyle({
    this.background,
    required this.padding,
    this.margin,
    required this.radius,
    this.borderLeftColor,
  });
}

// ================= VIDEO PLAYER WIDGET =================
class _VideoPlayerWidget extends StatefulWidget {
  final String src;
  final double? width;
  final double? height;

  const _VideoPlayerWidget({
    required this.src,
    this.width,
    this.height,
  });

  @override
  State<_VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<_VideoPlayerWidget> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.src));
      await _controller.initialize();
      if (mounted) {
        setState(() => _isInitialized = true);
      }

      _controller.addListener(() {
        if (mounted) {
          setState(() => _isPlaying = _controller.value.isPlaying);
        }
      });
    } catch (e) {
      debugPrint('Video initialization error: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Container(
        width: widget.width ?? double.infinity,
        height: widget.height ?? 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Video player
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
          ),

          // Play/Pause overlay button
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0x80000000),
            ),
            child: IconButton(
              icon: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
                size: 40,
              ),
              onPressed: _togglePlayPause,
            ),
          ),

          // Progress bar + timestamp at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0x99000000),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Progress slider
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: const VideoProgressColors(
                      playedColor: Color(0xFF1E88E5),
                      bufferedColor: Color(0xFF90CAF9),
                      backgroundColor: Color(0xFF424242),
                    ),
                  ),
                  // Timestamps
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatDuration(_controller.value.position),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _formatDuration(_controller.value.duration),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}