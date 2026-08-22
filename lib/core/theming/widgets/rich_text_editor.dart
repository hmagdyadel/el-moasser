import 'dart:ui' as ui show TextDirection;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../constants/dimensions_constants.dart';
import '../managers/color_manager.dart';
import 'go_button.dart';
import 'html_latex_view.dart';
import 'title_text.dart';
import 'x_button.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// A lightweight rich–text editor that outputs HTML consumable by
/// [HtmlLatexView].
///
/// The editor works on a list of [_Segment]s. A segment is either:
///  * a run of styled text (bold / italic / underline / color / font size), or
///  * an inline LaTeX math token (rendered live, serialized as
///    `<span class="math">…</span>`).
///
/// Editing happens in a plain [TextField]; the currently–active style is applied
/// to whatever the user types next. Math is inserted as an atomic chip. The
/// serialized HTML is pushed back through [onHtmlChanged] and mirrored in a live
/// preview so the teacher sees exactly what students will see.
class RichTextEditor extends StatefulWidget {
  const RichTextEditor({
    super.key,
    required this.onHtmlChanged,
    this.initialHtml,
    this.title,
    this.hint,
    this.minLines = 4,
    this.defaultDirection = ui.TextDirection.rtl,
    this.defaultAlign = TextAlign.start,
  });

  /// Called with the serialized HTML every time the content changes.
  final ValueChanged<String> onHtmlChanged;

  /// HTML to seed the editor with (used when editing an existing question).
  final String? initialHtml;

  final String? title;
  final String? hint;
  final int minLines;

  /// Text direction used for the editor and emitted HTML when the user has not
  /// chosen a direction from the toolbar. Defaults to [ui.TextDirection.rtl].
  final ui.TextDirection defaultDirection;
  final TextAlign defaultAlign;

  @override
  State<RichTextEditor> createState() => _RichTextEditorState();
}

class _RichTextEditorState extends State<RichTextEditor> {
  late final _RichTextController _controller;
  final FocusNode _focusNode = FocusNode();

  // Currently active inline style, applied to newly typed text.
  bool _bold = false;
  bool _italic = false;
  bool _underline = false;
  Color? _color;
  double _fontSize = 16;

  /// Direction explicitly chosen via the toolbar. Null means "not chosen" and
  /// the editor falls back to [RichTextEditor.defaultDirection].
  ui.TextDirection? _chosenDirection;

  ui.TextDirection get _direction => _chosenDirection ?? widget.defaultDirection;

  static const List<double> _fontSizes = [12, 14, 16, 18, 20, 24, 28, 32];
  static const List<Color> _palette = [
    Colors.black,
    Color(0xffDE4949), // red
    Color(0xff306CB2), // blue
    Color(0xff2E7D32), // green
    Color(0xffF9A825), // amber
    Color(0xff6A1B9A), // purple
    Color(0xff00897B), // teal
  ];

  @override
  void initState() {
    super.initState();
    final parsed = _HtmlSegmentParser.parse(widget.initialHtml ?? '');
    _chosenDirection = parsed.direction;
    _controller = _RichTextController(segments: parsed.segments);
    _controller.styleForInput = _currentStyle;
    _controller.direction = _direction;
    _controller.addListener(_emit);
    // Emit once so callers that read on first frame get seeded HTML.
    WidgetsBinding.instance.addPostFrameCallback((_) => _emit());
  }

  @override
  void dispose() {
    _controller.removeListener(_emit);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  RunStyle get _currentStyle => RunStyle(
        bold: _bold,
        italic: _italic,
        underline: _underline,
        color: _color,
        fontSize: _fontSize,
      );

  void _emit() {
    widget.onHtmlChanged(_controller.toHtml(direction: _direction, align: widget.defaultAlign));
    if (mounted) setState(() {});
  }

  void _refreshInputStyle() {
    _controller.styleForInput = _currentStyle;
    setState(() {});
  }

  void _toggleDirection() {
    _chosenDirection =
        _direction == ui.TextDirection.rtl ? ui.TextDirection.ltr : ui.TextDirection.rtl;
    _controller.direction = _direction;
    _emit(); // re-serialize so the dir attribute is written into the HTML
  }

  Future<void> _insertMath() async {
    final latex = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _MathInputSheet(),
    );
    if (latex != null && latex.trim().isNotEmpty) {
      _controller.insertMath(latex.trim());
      _focusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          TitleText(
            text: widget.title!,
            fontSize: 14,
            color: blue800,
            align: TextAlign.start,
          ),
          SizedBox(height: edge / 4),
        ],
       Container(
         decoration: BoxDecoration(
           border: .all(
             color: blue300

           ),
           borderRadius: BorderRadius.circular(radiusInput),
         ),
         child: Column(
           children: [
             _buildToolbar(),
             SizedBox(height: edge / 2),
             _buildEditor(),
           ],
         ),
       ),
        SizedBox(height: edge / 2),
        _buildPreview(),
      ],
    );
  }

  // ================= TOOLBAR =================
  Widget _buildToolbar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.only(
          topLeft: .circular(radiusInput),
          topRight: .circular(radiusInput),
        ),
        border: Border(
          bottom: BorderSide(
            color: blue300
          )
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _toggle(
              icon: Icons.format_bold,
              active: _bold,
              onTap: () {
                _bold = !_bold;
                _refreshInputStyle();
              },
            ),
            _toggle(
              icon: Icons.format_italic,
              active: _italic,
              onTap: () {
                _italic = !_italic;
                _refreshInputStyle();
              },
            ),
            _toggle(
              icon: Icons.format_underlined,
              active: _underline,
              onTap: () {
                _underline = !_underline;
                _refreshInputStyle();
              },
            ),
            _divider(),
            _buildFontSizeDropdown(),
            _divider(),
            _toggle(
              icon: Icons.functions, // ∑ – insert math
              active: false,
              onTap: _insertMath,
              tint: mainBlueColor,
            ),
            _divider(),

            _toggle(
              icon: _direction == ui.TextDirection.rtl
                  ? Icons.format_textdirection_r_to_l
                  : Icons.format_textdirection_l_to_r,
              active: _chosenDirection != null,
              onTap: _toggleDirection,
            ),
            _divider(),
            _buildColorPicker(),

          ],
        ),
      ),
    );
  }

  Widget _toggle({
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
    Color? tint,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: active ? mainBlueColor.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 20,
          color: active ? mainBlueColor : (tint ?? blue800),
        ),
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        color: blue200,
      );

  Widget _buildFontSizeDropdown() {
    return DropdownButtonHideUnderline(
      child: DropdownButton<double>(
        value: _fontSize,
        isDense: true,
        borderRadius: BorderRadius.circular(12),
        icon: Icon(Icons.arrow_drop_down, size: 18, color: blue800),
        items: _fontSizes
            .map((s) => DropdownMenuItem(
                  value: s,
                  child: Text(
                    s.toInt().toString(),
                    style: TextStyle(fontSize: 14, color: blue800),
                  ),
                ))
            .toList(),
        onChanged: (v) {
          if (v == null) return;
          _fontSize = v;
          _refreshInputStyle();
        },
      ),
    );
  }

  Widget _buildColorPicker() {
    return Row(
      children: _palette.map((c) {
        final selected = (_color ?? Colors.black).toARGB32() == c.toARGB32();
        return PressScale(
          onTap: () {
            _color = c == Colors.black ? null : c;
            _refreshInputStyle();
          },
          child: Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: c,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? mainBlueColor : blue200,
                width: selected ? 2 : 1,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // ================= EDITOR =================
  Widget _buildEditor() {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      minLines: widget.minLines,
      maxLines: null,
      keyboardType: TextInputType.multiline,
      textAlignVertical: TextAlignVertical.top,
      textAlign: widget.defaultAlign,
      textDirection: _direction,
      style: TextStyle(fontSize: 16, color: blue800),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: TextStyle(color: blue300, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        enabledBorder: .none,
        focusedBorder: .none,
        disabledBorder: .none,
        errorBorder: .none
      ),
    );
  }

  // ================= PREVIEW =================
  Widget _buildPreview() {
    final html = _controller.toHtml(direction: _direction, align: widget.defaultAlign);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(edge / 2),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
        border: Border.all(color: blue200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.visibility_outlined, size: 16, color: blue500),
              const SizedBox(width: 4),
              TitleText(
                text: 'preview'.tr(),
                fontSize: 12,
                color: blue500,
                align: TextAlign.start,
              ),
            ],
          ),
          SizedBox(height: edge / 3),
          if (html.trim().isEmpty)
            TitleText(
              text: 'preview_empty_hint'.tr(),
              fontSize: 13,
              color: blue300,
              align: TextAlign.start,
            )
          else
            HtmlLatexView(htmlText: html),
        ],
      ),
    );
  }
}

// =====================================================================
//  MATH INPUT SHEET
// =====================================================================
class _MathInputSheet extends StatefulWidget {
  const _MathInputSheet();

  @override
  State<_MathInputSheet> createState() => _MathInputSheetState();
}

class _MathInputSheetState extends State<_MathInputSheet> {
  final TextEditingController _controller = TextEditingController();

  // A handful of ready-made LaTeX snippets teachers reach for most.
  static const List<_MathSample> _samples = [
    _MathSample('x^2', 'x^{2}'),
    _MathSample('a/b', r'\frac{a}{b}'),
    _MathSample('√', r'\sqrt{x}'),
    _MathSample('∑', r'\sum_{i=1}^{n}'),
    _MathSample('∫', r'\int_{a}^{b}'),
    _MathSample('π', r'\pi'),
    _MathSample('θ', r'\theta'),
    _MathSample('≤', r'\leq'),
    _MathSample('≥', r'\geq'),
    _MathSample('±', r'\pm'),
    _MathSample('×', r'\times'),
    _MathSample('÷', r'\div'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _append(String tex) {
    final sel = _controller.selection;
    final text = _controller.text;
    if (sel.isValid) {
      final newText = text.replaceRange(sel.start, sel.end, tex);
      _controller.value = TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: sel.start + tex.length),
      );
    } else {
      _controller.text = text + tex;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: edge,
        left: edge,
        right: edge,
        bottom: MediaQuery.of(context).viewInsets.bottom + edge,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          XButton(onTap: () => Navigator.pop(context)),
          SizedBox(height: edge / 2),
          TitleText(text: 'insert_math'.tr(), color: mainBlueColor),
          SizedBox(height: edge / 2),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _samples
                .map((s) => PressScale(
                      onTap: () => _append(s.latex),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: blue200),
                        ),
                        child: Text(
                          s.label,
                          style: TextStyle(fontSize: 16, color: blue800),
                        ),
                      ),
                    ))
                .toList(),
          ),
          SizedBox(height: edge),
          TextField(
            controller: _controller,
            autofocus: true,
            textDirection: ui.TextDirection.ltr,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(fontFamily: 'monospace', fontSize: 15),
            decoration: InputDecoration(
              hintText: r'e.g.  \frac{a}{b} = c',
              hintStyle: TextStyle(color: blue300, fontSize: 14),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radiusInput),
                borderSide: BorderSide(color: blue300),
              ),
            ),
          ),
          SizedBox(height: edge),
          // Live preview of the equation.
          Container(
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.all(edge / 2),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: _controller.text.trim().isEmpty
                ? TitleText(
                    text: 'math_preview_hint'.tr(),
                    fontSize: 13,
                    color: blue300,
                  )
                : Math.tex(
                    _controller.text.trim(),
                    textStyle: TextStyle(fontSize: 20, color: blue800),
                    onErrorFallback: (e) => Text(
                      e.message,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
          ),
          SizedBox(height: edge),
          GoButton(
            fun: () => Navigator.pop(context, _controller.text),
            titleKey: 'insert'.tr(),
          ),
          SizedBox(height: edge),
        ],
      ),
    );
  }
}

class _MathSample {
  final String label;
  final String latex;
  const _MathSample(this.label, this.latex);
}

// =====================================================================
//  DOCUMENT MODEL + CONTROLLER
// =====================================================================

/// Inline style applied to a run of text.
class RunStyle {
  final bool bold;
  final bool italic;
  final bool underline;
  final Color? color;
  final double fontSize;

  const RunStyle({
    this.bold = false,
    this.italic = false,
    this.underline = false,
    this.color,
    this.fontSize = 16,
  });

  bool get isPlain =>
      !bold && !italic && !underline && color == null && fontSize == 16;

  @override
  bool operator ==(Object other) =>
      other is RunStyle &&
      other.bold == bold &&
      other.italic == italic &&
      other.underline == underline &&
      (other.color?.toARGB32()) == (color?.toARGB32()) &&
      other.fontSize == fontSize;

  @override
  int get hashCode =>
      Object.hash(bold, italic, underline, color?.toARGB32(), fontSize);
}

/// A segment is either a single styled character (text) or a math token.
/// Keeping text at character granularity keeps the controller logic simple:
/// the editor text is just the concatenation of every character segment (math
/// tokens occupy a single placeholder rune in the editable text).
class Segment {
  final bool isMath;
  final String data; // the character, or the LaTeX for math
  final RunStyle style;

  const Segment.text(this.data, this.style) : isMath = false;
  const Segment.math(this.data)
      : isMath = true,
        style = const RunStyle();
}

/// Placeholder rune occupying one position in the editable text for each math
/// token. Uses the Object Replacement Character so it never clashes with real
/// input and renders as a widget span instead.
const String _mathPlaceholder = '￼';

class _RichTextController extends TextEditingController {
  _RichTextController({required List<Segment> segments}) {
    _segments = segments;
    super.text = _plainText;
    selection = TextSelection.collapsed(offset: text.length);
  }

  late List<Segment> _segments;

  /// Style applied to newly typed text.
  RunStyle styleForInput = const RunStyle();
  ui.TextDirection? direction;
  TextAlign? textAlign;

  String get _plainText =>
      _segments.map((s) => s.isMath ? _mathPlaceholder : s.data).join();

  /// Rebuilds [_segments] to match [newText], inheriting styles for unchanged
  /// characters and applying [styleForInput] to inserted ones. Math
  /// placeholders are preserved as long as their rune survives the edit.
  @override
  set value(TextEditingValue newValue) {
    final oldText = _plainText;
    final newText = newValue.text;

    if (newText != oldText) {
      _segments = _reconcile(oldText, newText);
    }
    super.value = newValue;
  }

  List<Segment> _reconcile(String oldText, String newText) {
    // Common prefix.
    int start = 0;
    final minLen = oldText.length < newText.length ? oldText.length : newText.length;
    while (start < minLen && oldText[start] == newText[start]) {
      start++;
    }
    // Common suffix.
    int oldEnd = oldText.length;
    int newEnd = newText.length;
    while (oldEnd > start &&
        newEnd > start &&
        oldText[oldEnd - 1] == newText[newEnd - 1]) {
      oldEnd--;
      newEnd--;
    }

    final result = <Segment>[];
    // Unchanged prefix segments.
    result.addAll(_segments.sublist(0, start));
    // Inserted characters (never math – math is inserted via insertMath()).
    for (int i = start; i < newEnd; i++) {
      result.add(Segment.text(newText[i], styleForInput));
    }
    // Unchanged suffix segments.
    result.addAll(_segments.sublist(oldEnd));
    return result;
  }

  /// Inserts a math token at the current caret position.
  void insertMath(String latex) {
    final sel = selection;
    final pos = sel.isValid ? sel.start : _segments.length;
    _segments.insert(pos, Segment.math(latex));
    final newText = _plainText;
    super.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: pos + 1),
    );
    notifyListeners();
  }

  // ================= LIVE RENDER =================
  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final children = <InlineSpan>[];
    for (final seg in _segments) {
      if (seg.isMath) {
        children.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: mainBlueColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Math.tex(
                seg.data,
                textStyle: (style ?? const TextStyle())
                    .copyWith(fontSize: 15, color: blue800),
                onErrorFallback: (_) => Text(
                  seg.data,
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                ),
              ),
            ),
          ),
        );
      } else {
        children.add(TextSpan(text: seg.data, style: seg.style.toTextStyle(style)));
      }
    }
    return TextSpan(style: style, children: children);
  }

  // ================= SERIALIZE TO HTML =================
  String toHtml({ui.TextDirection? direction, TextAlign? align}) {
    if (_segments.isEmpty) return '';

    final buffer = StringBuffer();
    // Group consecutive characters that share a style into a single run and
    // emit the appropriate tags. Newlines split paragraphs.
    final paragraphs = <List<Segment>>[[]];
    for (final seg in _segments) {
      if (!seg.isMath && seg.data == '\n') {
        paragraphs.add([]);
      } else {
        paragraphs.last.add(seg);
      }
    }

    final dirAttr = direction == ui.TextDirection.rtl ? ' dir="rtl"' : ' dir="ltr"';
    String alignAttr = '';
    if (align == TextAlign.right || align == TextAlign.end) {
      alignAttr = ' style="text-align: right;"';
    } else if (align == TextAlign.center) {
      alignAttr = ' style="text-align: center;"';
    } else if (align == TextAlign.left) {
      alignAttr = ' style="text-align: left;"';
    }

    for (final para in paragraphs) {
      buffer.write('<p$dirAttr$alignAttr>');
      int i = 0;
      while (i < para.length) {
        final seg = para[i];
        if (seg.isMath) {
          buffer.write('<span class="math">${_escape(seg.data)}</span>');
          i++;
          continue;
        }
        // Accumulate a run of text sharing the same style.
        final style = seg.style;
        final run = StringBuffer(seg.data);
        i++;
        while (i < para.length && !para[i].isMath && para[i].style == style) {
          run.write(para[i].data);
          i++;
        }
        buffer.write(_wrapStyled(run.toString(), style));
      }
      buffer.write('</p>');
    }
    return buffer.toString();
  }

  String _wrapStyled(String text, RunStyle style) {
    final escaped = _escape(text);
    if (style.isPlain) return escaped;

    final css = <String>[];
    if (style.color != null) {
      css.add('color:${_hex(style.color!)}');
    }
    if (style.fontSize != 16) {
      css.add('font-size:${style.fontSize.toInt()}px');
    }
    if (style.bold) css.add('font-weight:bold');
    if (style.italic) css.add('font-style:italic');
    if (style.underline) css.add('text-decoration:underline');

    final styleAttr = css.isEmpty ? '' : ' style="${css.join(';')}"';
    return '<span$styleAttr>$escaped</span>';
  }

  String _hex(Color c) =>
      '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

  String _escape(String s) => s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;');
}

extension RunStyleToTextStyle on RunStyle {
  TextStyle toTextStyle(TextStyle? base) {
    var s = (base ?? const TextStyle()).copyWith(
      fontSize: fontSize,
      color: color ?? base?.color,
    );
    if (bold) s = s.copyWith(fontWeight: FontWeight.bold);
    if (italic) s = s.copyWith(fontStyle: FontStyle.italic);
    if (underline) s = s.copyWith(decoration: TextDecoration.underline);
    return s;
  }
}

// =====================================================================
//  HTML → SEGMENTS (for editing existing questions)
// =====================================================================
//
// Uses a deliberately small hand parser rather than pulling the full `html`
// package into the editor: the content this editor produces is limited to
// <p>, styled <span>/<b>/<i>/<u>, and <span class="math">. Anything richer
// (images, tables) still round-trips through the raw text because unknown tags
// are stripped to their text content.

class ParsedHtml {
  final List<Segment> segments;
  final ui.TextDirection? direction;
  final TextAlign? align;
  ParsedHtml(this.segments, {this.direction, this.align});
}

class _HtmlSegmentParser {
  static ParsedHtml parse(String html) {

    if (html.trim().isEmpty) return ParsedHtml([]);
    // Fast path: content with no tags at all is plain text.
    if (!html.contains('<')) {
      return ParsedHtml(html
          .split('')
          .map((c) => Segment.text(c, const RunStyle()))
          .toList());
    }

    final segments = <Segment>[];
    ui.TextDirection? direction;
    TextAlign? align;
    final regex = RegExp(r'<[^>]+>|[^<]+', dotAll: true);
    final styleStack = <RunStyle>[const RunStyle()];
    bool inMath = false;
    final mathBuffer = StringBuffer();
    bool firstParagraph = true;

    RunStyle current() => styleStack.last;

    for (final m in regex.allMatches(html)) {
      final token = m.group(0)!;
      if (token.startsWith('<')) {
        final tag = token.toLowerCase();
        final isClosing = tag.startsWith('</');
        final name = _tagName(tag);

        if (name == 'p' || name == 'div' || name == 'br') {
          if (!isClosing && firstParagraph && (name == 'p' || name == 'div')) {
            final dirMatch = RegExp(r'dir\s*=\s*"([^"]*)"').firstMatch(token);
            if (dirMatch != null) {
              direction = dirMatch.group(1) == 'rtl' ? ui.TextDirection.rtl : ui.TextDirection.ltr;
            }
            final styleMatch = RegExp(r'style\s*=\s*"([^"]*)"').firstMatch(token);
            if (styleMatch != null) {
               if (styleMatch.group(1)!.contains('text-align: right')) {
                 align = TextAlign.right;
               } else if (styleMatch.group(1)!.contains('text-align: left')) {
                 align = TextAlign.left;
               }               else if (styleMatch.group(1)!.contains('text-align: center')) {
                 align = TextAlign.center;
               }            }
          }

          if (isClosing && (name == 'p' || name == 'div')) {
            // paragraph break
            segments.add(Segment.text('\n', const RunStyle()));
          } else if (name == 'br') {
            segments.add(Segment.text('\n', const RunStyle()));
          } else if (!firstParagraph) {
            // opening <p>/<div> after the first – ensure separation handled
            // by the closing tag above; nothing to do here.
          }
          firstParagraph = false;
          continue;
        }

        if (name == 'span' && tag.contains('class="math"')) {
          inMath = true;
          mathBuffer.clear();
          continue;
        }

        if (isClosing && inMath && name == 'span') {
          segments.add(Segment.math(_unescape(mathBuffer.toString().trim())));
          inMath = false;
          continue;
        }

        if (isClosing) {
          if (styleStack.length > 1) styleStack.removeLast();
          continue;
        }

        // Opening styled tag.
        styleStack.add(_styleFor(tag, current()));
        continue;
      }

      // Text token.
      final text = _unescape(token);
      if (inMath) {
        mathBuffer.write(text);
        continue;
      }
      for (final ch in text.split('')) {
        segments.add(Segment.text(ch, current()));
      }
    }

    // Trim a single trailing paragraph-break newline the closing </p> adds.
    if (segments.isNotEmpty &&
        !segments.last.isMath &&
        segments.last.data == '\n') {
      segments.removeLast();
    }
    return ParsedHtml(segments, direction: direction, align: align);
  }

  static String _tagName(String tag) {
    final match = RegExp(r'</?\s*([a-z0-9]+)').firstMatch(tag);
    return match?.group(1) ?? '';
  }

  static RunStyle _styleFor(String openTag, RunStyle base) {
    var bold = base.bold;
    var italic = base.italic;
    var underline = base.underline;
    var color = base.color;
    var fontSize = base.fontSize;

    final name = _tagName(openTag);
    if (name == 'b' || name == 'strong') bold = true;
    if (name == 'i' || name == 'em') italic = true;
    if (name == 'u') underline = true;

    // Inline style attribute.
    final styleMatch = RegExp(r'style\s*=\s*"([^"]*)"').firstMatch(openTag);
    if (styleMatch != null) {
      final css = styleMatch.group(1)!;
      for (final part in css.split(';')) {
        final kv = part.split(':');
        if (kv.length != 2) continue;
        final key = kv[0].trim();
        final val = kv[1].trim();
        switch (key) {
          case 'font-weight':
            if (val == 'bold') bold = true;
            break;
          case 'font-style':
            if (val == 'italic') italic = true;
            break;
          case 'text-decoration':
            if (val.contains('underline')) underline = true;
            break;
          case 'color':
            color = _parseColor(val) ?? color;
            break;
          case 'font-size':
            fontSize =
                double.tryParse(val.replaceAll('px', '').trim()) ?? fontSize;
            break;
        }
      }
    }

    return RunStyle(
      bold: bold,
      italic: italic,
      underline: underline,
      color: color,
      fontSize: fontSize,
    );
  }

  static Color? _parseColor(String c) {
    c = c.trim();
    if (c.startsWith('#') && c.length == 7) {
      return Color(int.parse('FF${c.substring(1)}', radix: 16));
    }
    return null;
  }

  static String _unescape(String s) => s
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&');
}
