import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/string_constants.dart';
import '../../../core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import '../../boarding/ui/widgets/offers_web_view.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import 'deep_link_cubit.dart';
import 'deep_link_state.dart';

/// What a resolved deep link turned out to be.
///
/// This is the extension point for new scan scenarios. Adding one means:
///   1. add a subclass here,
///   2. map to it in [DeepLinkHandler.resultOf],
///   3. handle it in the call sites that care.
///
/// The hierarchy is `sealed`, so callers switch over it exhaustively: adding a
/// subclass turns every entry point that has not decided what to do about it
/// into a compile error, naming the exact files to update. That is deliberate
/// — a new scenario is a product decision per entry point, not something that
/// should quietly fall into a generic error branch.
sealed class DeepLinkResult {
  const DeepLinkResult();
}

/// The code resolved to a learning object the app can open.
class DeepLinkLearningObject extends DeepLinkResult {
  const DeepLinkLearningObject(this.learningObject);

  final LearningObjectModel learningObject;
}

/// The code is unknown to the app (empty list or 404) — fall back to the web.
class DeepLinkWeb extends DeepLinkResult {
  const DeepLinkWeb(this.url);

  final String url;
}

/// The scanned value is not a shape we publish, or carried no usable code.
class DeepLinkInvalidCode extends DeepLinkResult {
  const DeepLinkInvalidCode();
}

/// Any other failure (offline, 500, …).
class DeepLinkFailure extends DeepLinkResult {
  const DeepLinkFailure(this.message);

  final String message;
}

/// Shared handler for every deep-link entry point.
///
/// Both the OS camera scan (cold start / app link, [DeepLink] screen) and the
/// in-app QR scan button ([QrCodeDialogBox]) feed the same [DeepLinkCubit] and
/// interpret its states through [resultOf], so resolution behaves identically
/// everywhere. What each entry point *does* with the result is its own
/// business — a full screen navigates, a bottom sheet pops and toasts.
class DeepLinkHandler {
  /// Path segments that only carry the link to the code and are not part of it.
  ///
  /// `gps.com.eg` publishes its QR links as `/app/<code>`, while `gps-eg.org`
  /// uses a bare `/<code>`. Both must resolve to the same code.
  static const _deepLinkPrefixes = {'app'};

  /// Extracts the opaque link code from a scanned QR value.
  ///
  /// The scanner can return the full URL (`https://gps.com.eg/app/UqBDLnoi`),
  /// a bare path (`/app/UqBDLnoi`), or just the code (`UqBDLnoi`). This
  /// mirrors [AppRouter._deepLinkCodeOf] so the same code reaches the API
  /// regardless of the link shape the QR encodes.
  static String? codeOf(String? value) {
    if (value == null || value.isEmpty) return null;

    final uri = Uri.tryParse(value);
    if (uri == null) return null;

    var segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return null;

    // Drop a leading `/app` so both link shapes yield the same code. Only the
    // leading segment is stripped: a code that happens to read "app" further
    // along the path is still a code.
    while (segments.length > 1 && _deepLinkPrefixes.contains(segments.first.toLowerCase())) {
      segments = segments.sublist(1);
    }

    // More than one segment left means this is not a shape we publish, and
    // guessing at `.last` would turn a genuinely unknown route into a bogus
    // lookup rather than a "not found".
    if (segments.length != 1) return null;

    final code = segments.single;
    return code.isEmpty ? null : code;
  }

  /// Resolves a scanned value through the shared cubit.
  ///
  /// Returns the normalised code when the cubit was asked to resolve it, or
  /// `null` when the value is not a valid deep-link shape. Returning the code
  /// rather than a bool means the caller cannot end up holding a code that
  /// disagrees with what was actually requested.
  static String? resolve(BuildContext context, String value) {
    final code = codeOf(value);
    if (code == null || code.isEmpty) return null;
    context.read<DeepLinkCubit>().getLearningObjectByQrCode(code);
    return code;
  }

  /// Maps a [DeepLinkState] to the scenario it represents.
  ///
  /// [code] is the scanned value or the raw route; it is normalised through
  /// [codeOf] here so the web fallback URL is well-formed whichever entry
  /// point supplied it.
  static DeepLinkResult resultOf(DeepLinkState state, String? code) {
    if (state is Success) {
      return DeepLinkLearningObject(state.learningObject);
    }

    final isWebFallback = state is Empty || (state is Error && state.error.status == 404);
    if (isWebFallback) {
      final normalised = codeOf(code);
      if (normalised == null) return const DeepLinkInvalidCode();
      return DeepLinkWeb('$deepLinkWebBase/$normalised');
    }

    if (state is Error) {
      return DeepLinkFailure(state.error.errorMessage ?? '');
    }

    // initial / loading carry no outcome yet.
    return const DeepLinkFailure('');
  }

  /// Opens a learning object through the shared [openLearningObject] helper.
  static Future<void> openLearningObjectHelper(
    BuildContext context,
    LearningObjectModel learningObject,
  ) async {
    await openLearningObject(
      context: context,
      learningObject: learningObject,
    );
  }

  /// Opens a URL in the shared [OffersWebView].
  static Future<void> openInWebView(
    BuildContext context,
    String url,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OffersWebView(
          url: url,
          title: 'elmoasser'.tr(),
        ),
      ),
    );
  }
}



