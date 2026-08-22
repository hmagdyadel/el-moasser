import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/helpers/user_utilities.dart';
import 'shareable_ranking_constants.dart';
import 'shareable_ranking_preloader.dart';
import 'shareable_ranking_tree.dart';

Future<XFile> shareableRankingImageWidget({
  required int rank,
  required int points,
  required bool isRtl,
}) async {
  // 1. Pre-load all assets and the profile network image
  final imageUrl = UserUtilities().userDataForActiveAccount?.profileImage ?? '';

  await Future.wait([
    preloadShareableRankingAssets(isRtl: isRtl),
    preloadNetworkImage(imageUrl),
  ]);

  // 2. Build the widget tree
  final widget = buildShareableRankingTree(rank: rank, isRtl: isRtl,points: points);

  // 3. Set up the off-screen render pipeline
  final repaintBoundary = RenderRepaintBoundary();

  final renderView = RenderView(
    view: WidgetsBinding.instance.platformDispatcher.views.first,
    configuration: const ViewConfiguration(
      logicalConstraints: BoxConstraints.tightFor(
        width: ShareableRankingConstants.canvasSize,
        height: ShareableRankingConstants.canvasSize,
      ),
      physicalConstraints: BoxConstraints.tightFor(
        width: ShareableRankingConstants.canvasSize,
        height: ShareableRankingConstants.canvasSize,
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
    name: 'ranking_${DateTime.now()}.png',
  );
}