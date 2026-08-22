import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import '../../../core/constants/string_constants.dart';
import '../../../core/theming/managers/color_manager.dart';

import '../../../core/helpers/extensions.dart';
import '../../../core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  State<TermsAndConditionsScreen> createState() => _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
   InAppWebViewController? _webViewController;

   bool _isLoading = true;

   void _injectViewportMetaTag() {
     _webViewController?.evaluateJavascript(source: '''
      var viewport = document.querySelector('meta[name="viewport"]');
      if (viewport) {
        viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no');
      } else {
        var meta = document.createElement('meta');
        meta.name = 'viewport';
        meta.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no';
        document.head.appendChild(meta);
      }
      var style = document.createElement('style');
      style.textContent = 'body { overflow-x: hidden; width: 100vw; }';
      document.head.appendChild(style);
    ''');
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // This is key for keyboard handling
      backgroundColor: whiteColor,
      appBar: AppBar(
        backgroundColor: whiteColor,
        title: TitleText(
          text: 'terms_and_conditions'.tr(),
          color: mainBlueColor,
          fontSize: 20,
        ),
        leading: PressScale(
          onTap: () {
            context.pop();
          },
          child: Padding(
            padding: EdgeInsets.all(10),
            child: CircleAvatar(
              backgroundColor: blue50,
              radius: 22,
              child: !(context.locale.languageCode=="ar")
                  ? SvgPicture.asset(
                      Assets.svgsArrowLeft,
                      colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                    )
                  : Transform.rotate(
                      angle:!(context.locale.languageCode=="ar")?0: 3.14,
                      child: SvgPicture.asset(
                        Assets.svgsArrowLeft,
                        colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                      ),
                    ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: InAppWebView(
              initialUrlRequest: URLRequest(url: WebUri(termsAndConditionsUrl)),
              initialSettings: InAppWebViewSettings(javaScriptEnabled: true),
              onWebViewCreated: (controller) => _webViewController = controller,
              onLoadStop: (controller, url) {
                if (mounted) setState(() => _isLoading = false);
                _injectViewportMetaTag();
              },
              onReceivedError: (controller, request, error) {
                if (request.isForMainFrame ?? false) {
                  if (mounted) setState(() => _isLoading = false);
                }
              },
            ),
          ),
          if (_isLoading)
            Loader(color: mainBlueColor,)
        ],
      ),
    );
  }
}
