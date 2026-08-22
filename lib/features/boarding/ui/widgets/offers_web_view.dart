import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../home/ui/student_home/widgets/shimmer_placeholder.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class OffersWebView extends StatefulWidget {
  final String url;
  final String title;

  const OffersWebView({super.key, required this.url, required this.title});

  @override
  State<OffersWebView> createState() => _OffersWebViewState();
}

class _OffersWebViewState extends State<OffersWebView> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TitleText(
          text: widget.title,
          fontSize: 20,
          color: mainBlueColor,
        ),
        centerTitle: false,
        leadingWidth: 65.w,
        leading: Row(
          children: [
            SizedBox(
              width: edge,
            ),
            PressScale(
              onTap: () => context.pop(),
              child: Container(
                width: 40.w,
                height: 40.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: blue50, shape: BoxShape.circle),
                child: Icon(Icons.clear),
              ),
            ),
          ],
        ),
      ),
      body: Stack(children: [_buildWebView(), if (_isLoading) _buildShimmer()]),
    );
  }

  Widget _buildWebView() => SizedBox(
    width: double.infinity,
    height: double.infinity,
    child: InAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(widget.url)),
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        transparentBackground: true,
      ),
      onLoadStop: (controller, url) {
        if (mounted) setState(() => _isLoading = false);
      },
      onReceivedError: (controller, request, error) {
        // Only the main frame should clear the shimmer; a failed subresource
        // (an image, a font) must not be reported as the page having failed.
        if (request.isForMainFrame ?? false) {
          if (mounted) setState(() => _isLoading = false);
        }
      },
    ),
  );

  Widget _buildShimmer() => ShimmerPlaceholder(
    height: double.infinity,
    width: double.infinity,
    borderRadius: BorderRadius.zero,
  );
}
