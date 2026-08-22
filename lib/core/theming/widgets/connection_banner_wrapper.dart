import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:flutter/material.dart';


class ConnectionBannerWrapper extends StatefulWidget {
  final bool isConnected;
  final double edge;
  final Widget child;

  const ConnectionBannerWrapper({
    super.key,
    required this.isConnected,
    required this.edge,
    required this.child,
  });

  @override
  State<ConnectionBannerWrapper> createState() =>
      ConnectionBannerWrapperState();
}

class ConnectionBannerWrapperState extends State<ConnectionBannerWrapper>
    with SingleTickerProviderStateMixin {
  bool showBanner = false;
  bool lastConnected = true;
  Color bannerColor = mainRedColor;

  @override
  void didUpdateWidget(covariant ConnectionBannerWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isConnected != widget.isConnected) {
      if (!widget.isConnected) {
        // Show red banner when offline
        setState(() {
          showBanner = true;
          bannerColor = mainRedColor;
        });
      } else {
        // Change to green, then fade out after 1 second
        setState(() => bannerColor = mainGreenColor);
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) setState(() => showBanner = false);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,

        // Floating small banner
        if (showBanner)
          Positioned(
            top: widget.edge * 2.5,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: EdgeInsets.symmetric(
                  horizontal: widget.edge,
                  vertical: widget.edge * 0.5,
                ),
                decoration: BoxDecoration(
                  color: bannerColor,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SubTitleText(
                      text: widget.isConnected
                          ? "connected".tr()
                          : "not_connected".tr(),
                      color: whiteColor,
                      fontSize: 14,
                    ),
                    if (!widget.isConnected) ...[
                      const SizedBox(width: 8),

                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}