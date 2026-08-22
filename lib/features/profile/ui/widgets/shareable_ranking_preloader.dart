import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/assets.dart';

/// Pre-loads all SVG assets and the network profile image into cache
/// before the off-screen render pipeline starts for ranking share.
/// Must be awaited before building the widget tree.
Future<void> preloadShareableRankingAssets({required bool isRtl}) async {
  await Future.wait([
    _preloadSvgAsset(Assets.svgsRankingBackground),
    _preloadSvgAsset(Assets.svgsRankingColumns),
    _preloadSvgAsset(Assets.svgsMale),
    _preloadSvgAsset(Assets.svgsMoasserEmtehan),
  ]);
}

/// Pre-loads a raster or SVG network image into cache.
/// Returns silently on error so a missing image never crashes the share flow.
Future<void> preloadNetworkImage(String imageUrl) async {
  if (imageUrl.isEmpty) return;

  final bool isSvg = imageUrl.toLowerCase().endsWith('.svg');

  if (isSvg) {
    await _preloadSvgNetwork(imageUrl);
  } else {
    await _preloadRasterNetwork(imageUrl);
  }
}

// ── Private helpers ───────────────────────────────────────────────────────────

Future<void> _preloadSvgAsset(String assetPath) async {
  final loader = SvgAssetLoader(assetPath);
  await svg.cache.putIfAbsent(
    loader.cacheKey(null),
        () => loader.loadBytes(null),
  );
}

Future<void> _preloadSvgNetwork(String url) async {
  final loader = SvgNetworkLoader(url);
  await svg.cache.putIfAbsent(
    loader.cacheKey(null),
        () => loader.loadBytes(null),
  );
}

Future<void> _preloadRasterNetwork(String url) async {
  final networkImage = NetworkImage(url);
  final completer = Completer<void>();
  networkImage.resolve(const ImageConfiguration()).addListener(
    ImageStreamListener(
          (_, _) {
        if (!completer.isCompleted) completer.complete();
      },
      onError: (_, _) {
        if (!completer.isCompleted) completer.complete();
      },
    ),
  );
  await completer.future;
}