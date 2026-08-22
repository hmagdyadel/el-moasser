import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/los_widget.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../lesson_contents/logic/lesson_contents_cubit.dart';
import '../../data/models/chat_message.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Renders a "sources" message: up to two toggle chips — one for the pages
/// referenced inside the book, one for related learning objects (educational
/// elements). Only the chips whose data is non-empty are shown, and tapping a
/// chip expands its content beneath the chip row.
class ChatSourcesWidget extends StatefulWidget {
  const ChatSourcesWidget({required this.message, super.key,});

  final ChatMessage message;
  //final bool isRTL;

  @override
  State<ChatSourcesWidget> createState() => _ChatSourcesWidgetState();
}

enum _SourcesTab { none, pages, elements }

class _ChatSourcesWidgetState extends State<ChatSourcesWidget> {
  _SourcesTab _active = _SourcesTab.none;

  bool get _hasPages =>
      (widget.message.pages ?? const []).isNotEmpty;

  bool get _hasElements =>
      (widget.message.educationalElements ?? const []).isNotEmpty;

  void _toggle(_SourcesTab tab) {
    setState(() => _active = _active == tab ? _SourcesTab.none : tab);
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasPages && !_hasElements) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Chip row ──
        Wrap(
          alignment: WrapAlignment.start,
          spacing: edge / 2,
          runSpacing: edge / 2,
          children: [
            if (_hasPages)
              _SourceChip(
                label: 'chat_book_sources'.tr(),
                selected: _active == _SourcesTab.pages,
                onTap: () => _toggle(_SourcesTab.pages),
              ),
            if (_hasElements)
              _SourceChip(
                label: 'chat_educational_elements'.tr(),
                selected: _active == _SourcesTab.elements,
                onTap: () => _toggle(_SourcesTab.elements),
              ),
          ],
        ),

        // ── Expanded content ──
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          alignment: Alignment.topCenter,
          child: switch (_active) {
            _SourcesTab.pages => Padding(
                padding: EdgeInsets.only(top: edge / 2),
                child: _PagesCard(message: widget.message),
              ),
            _SourcesTab.elements => Padding(
                padding: EdgeInsets.only(top: edge / 2),
                child: _ElementsList(message: widget.message,),
              ),
            _SourcesTab.none => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }
}

// ─── Chip ──────────────────────────────────────────────────────────────────

class _SourceChip extends StatelessWidget {
  const _SourceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  // Faint red pill (#C94C54 @ 10%) used for the unselected chip.
  static const Color _pillColor = Color(0x1Aff8383);
  static const Color _pillTextColor = Color(0xFFC94C54);

  @override
  Widget build(BuildContext context) {
    return PressScale(
      onTap: onTap,
      child: Container(
        padding:
            EdgeInsets.symmetric(horizontal: edge * 0.75, vertical: edge * 0.5),
        decoration: BoxDecoration(
          // Selected → looks like a normal user message bubble.
          color: selected ? fadedBlackColor : _pillColor,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: SubTitleText(
          text: label,
          color: selected ? blue800 : _pillTextColor,
          fontSize: 12,
        ),
      ),
    );
  }
}

// ─── Book pages ──────────────────────────────────────────────────────────────

class _PagesCard extends StatelessWidget {
  const _PagesCard({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final pages = message.pages ?? const [];
    if (pages.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.75),
      decoration: BoxDecoration(
        color: blue50,
        borderRadius: BorderRadius.circular(radiusInput),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [


          for (final page in pages)
            Padding(
              padding: EdgeInsets.symmetric(vertical: edge * 0.2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    margin: EdgeInsetsDirectional.only(end: edge / 2),
                    decoration: BoxDecoration(
                      color: blue500,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: SubTitleText(
                      text: '${'chat_page'.tr()} $page',
                      color: blue800,
                      fontSize: 12,
                      align: TextAlign.start,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─── Educational elements (learning objects) ─────────────────────────────────

class _ElementsList extends StatelessWidget {
  const _ElementsList({required this.message,});

  final ChatMessage message;
  //final bool  isRTL;

  @override
  Widget build(BuildContext context) {
    final elements = message.educationalElements ?? const [];

    // LosWidget bookmarks/shares via LessonContentsCubit, which isn't in the
    // chat screen tree — provide the shared singleton so those actions work.
    return BlocProvider.value(
      value: getIt<LessonContentsCubit>(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final lo in elements)
            SizedBox(
              width: double.infinity,
              child: LosWidget(losModel: lo,isFromChat: true,
                //todo:check isRtl
             //   isRtl: isRTL,
              ),
            ),
        ],
      ),
    );
  }
}
