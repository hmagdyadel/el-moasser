import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/quiz_submit_response_model.dart';
import 'line_chart.dart';

// ── Shareable Quiz Result Image Layout ──────────────────────────────────────
// Logical pixels on a 390x430 canvas, tall enough for the title, the score
// chips, the attempts diagram and the branding row.

const double _canvasWidth = 390;
const double _canvasHeight = 430;
const double _canvasPadding = 20;

/// Renders the quiz result — the same attempts diagram the end screen shows —
/// off-screen and returns it as a PNG ready to hand to the share sheet.
///
/// Same off-screen pipeline the points and ranking shares use
/// (`shareableImageWidget` / `shareableRankingImageWidget`): the widget tree is
/// never mounted in the app, so the card can be laid out for sharing rather
/// than for the phone it was captured on.
Future<XFile> shareableQuizResultImage({
  required List<PreviousSolveAttemptsModel> attempts,
  required int maxGrade,
  required int correctCount,
  required int incorrectCount,
  required bool isRtl,
}) async {
  // 1. Pre-load the branding asset, since the off-screen pipeline paints a
  //    single frame and an SVG still being decoded would come out blank.
  await _preloadSvgAsset(Assets.svgsMoasserEmtehan);

  // 2. Build the widget tree
  final widget = _buildShareableQuizResultTree(
    attempts: attempts,
    maxGrade: maxGrade,
    correctCount: correctCount,
    incorrectCount: incorrectCount,
  );

  // 3. Set up the off-screen render pipeline
  final repaintBoundary = RenderRepaintBoundary();

  final renderView = RenderView(
    view: WidgetsBinding.instance.platformDispatcher.views.first,
    configuration: const ViewConfiguration(
      logicalConstraints: BoxConstraints.tightFor(
        width: _canvasWidth,
        height: _canvasHeight,
      ),
      physicalConstraints: BoxConstraints.tightFor(
        width: _canvasWidth,
        height: _canvasHeight,
      ),
      devicePixelRatio: 3,
    ),
    child: RenderPositionedBox(
      alignment: Alignment.center,
      child: repaintBoundary,
    ),
  );

  final pipelineOwner = PipelineOwner();
  final buildOwner = BuildOwner(focusManager: FocusManager());

  pipelineOwner.rootNode = renderView;
  renderView.prepareInitialFrame();

  final rootElement = RenderObjectToWidgetAdapter<RenderBox>(
    container: repaintBoundary,
    child: Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: widget,
    ),
  ).attachToRenderTree(buildOwner);

  // 4. Flush the pipeline to produce a rendered frame
  buildOwner.buildScope(rootElement);
  buildOwner.finalizeTree();
  pipelineOwner.flushLayout();
  pipelineOwner.flushCompositingBits();
  pipelineOwner.flushPaint();

  // 5. Capture the image and return as XFile
  final image = await repaintBoundary.toImage(pixelRatio: 3);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  final bytes = byteData!.buffer.asUint8List();

  return XFile.fromData(
    bytes,
    mimeType: 'image/png',
    name: 'quiz_result_${DateTime.now()}.png',
  );
}

Widget _buildShareableQuizResultTree({
  required List<PreviousSolveAttemptsModel> attempts,
  required int maxGrade,
  required int correctCount,
  required int incorrectCount,
}) {
  final isFullMark = incorrectCount == 0;

  // The card is rendered outside the app's widget tree, so it carries its own
  // MediaQuery: SubTitleText and TitleText size their fonts through
  // FontHelper, which reads MediaQuery.of(context).
  return MediaQuery(
    data: const MediaQueryData(size: Size(_canvasWidth, _canvasHeight)),
    child: Material(
      color: whiteColor,
      child: SizedBox(
        width: _canvasWidth,
        height: _canvasHeight,
        child: Padding(
          padding: const EdgeInsets.all(_canvasPadding),
          child: Column(
            children: [
              TitleText(
                text: easy.tr(isFullMark ? 'training_finished' : 'some_errors'),
                fontSize: 22,
                color: mainBlueColor,
                maxLine: 2,
              ),
              const SizedBox(height: 8),
              SubTitleText(
                text: easy.tr(
                  isFullMark ? 'all_answers_correct' : 'errors_remaining',
                  args: isFullMark ? const [] : [incorrectCount.toString()],
                ),
                fontSize: 14,
                color: blue600,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _scoreChip(
                      count: correctCount,
                      labelKey: 'right_answer2',
                      color: mainGreenColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _scoreChip(
                      count: incorrectCount,
                      labelKey: 'wrong_answer2',
                      color: mainRedColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Expanded rather than a fixed height: ChartContainer sizes itself
              // with ScreenUtil, which is calibrated for the phone, not for this
              // canvas. A bounded parent clamps it to the space that is left.
              Expanded(
                child: ChartContainer(
                  previousSolveAttemptsModel: attempts,
                  maxGrade: maxGrade,
                ),
              ),
              const SizedBox(height: 12),
              SvgPicture.asset(Assets.svgsMoasserEmtehan),
            ],
          ),
        ),
      ),
    ),
  );
}

/// One of the two answer counters, mirroring the pair on the end screen.
Widget _scoreChip({
  required int count,
  required String labelKey,
  required Color color,
}) {
  return Container(
    height: 48,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: whiteColor,
          child: SubTitleText(text: count.toString(), color: color, fontSize: 14),
        ),
        const SizedBox(width: 8),
        TitleText(text: easy.tr(labelKey), color: whiteColor, fontSize: 14),
      ],
    ),
  );
}

Future<void> _preloadSvgAsset(String assetPath) async {
  final loader = SvgAssetLoader(assetPath);
  await svg.cache.putIfAbsent(loader.cacheKey(null), () => loader.loadBytes(null));
}
