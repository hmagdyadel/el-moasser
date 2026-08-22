import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/dimensions_constants.dart';
import '../../core/di/dependency_injection.dart';
import '../../core/routing/routes.dart';
import '../../core/theming/widgets/go_button.dart';
import '../../core/theming/widgets/title_text.dart';
import '../../core/helpers/extensions.dart';
import 'logic/deep_link_cubit.dart';
import 'logic/deep_link_handler.dart';
import 'logic/deep_link_state.dart';

class DeepLink extends StatefulWidget {
  const DeepLink({super.key, required this.route});

  /// The opaque link code, e.g. `dy00qCb6`.
  final String? route;

  @override
  State<DeepLink> createState() => _DeepLinkState();
}

class _DeepLinkState extends State<DeepLink> {
  /// Guards the one-shot navigation that follows a resolved link. The listener
  /// can fire again on rebuild, and without this a second tap-through would
  /// stack another viewer on top of the first.
  bool _handled = false;

  /// Leaves the deep link screen for the app proper.
  ///
  /// Always lands on the landing screen: this route is the bottom of the stack
  /// on a cold start from a link, so popping would exit the app instead of
  /// going "back" anywhere useful.
  void _goToLanding() {
    if (!mounted) return;
    context.pushReplacementNamed(Routes.landingScreen);
  }

  /// Shared state listener — interprets every [DeepLinkState] through
  /// [DeepLinkHandler.resultOf] so the OS camera scan resolves exactly like
  /// the in-app QR button, then applies this screen's own policy: it is the
  /// bottom of the stack on a cold start, so every terminal outcome lands on
  /// the landing screen rather than popping.
  Future<void> _onDeepLinkState(BuildContext context, DeepLinkState state) async {
    if (_handled) return;
    // initial / loading carry no outcome to act on yet.
    if (state is! Success && state is! Empty && state is! Error) return;
    _handled = true;

    final result = DeepLinkHandler.resultOf(state, widget.route);

    switch (result) {
      case DeepLinkLearningObject(:final learningObject):
        await DeepLinkHandler.openLearningObjectHelper(context, learningObject);
        _goToLanding();

      case DeepLinkWeb(:final url):
        await DeepLinkHandler.openInWebView(context, url);
        _goToLanding();

      case DeepLinkInvalidCode():
        _goToLanding();

      case DeepLinkFailure():
        // Other errors (offline, 500) are left on screen: retrying the app is
        // more useful there than loading a page that will fail too.
        _handled = false;



    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<DeepLinkCubit>();
        if (widget.route != null && widget.route!.isNotEmpty) {
          cubit.getLearningObjectByQrCode(widget.route!);
        }
        return cubit;
      },
      child: PopScope(
        // Back from here goes to the landing screen, never out of the app.
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _goToLanding();
        },
        child: Scaffold(
          body: BlocConsumer<DeepLinkCubit, DeepLinkState>(
            listener: _onDeepLinkState,
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                // Empty is handed to the webview by the listener, so this is
                // only ever a brief frame before that push happens.
                empty: (_) => const Center(child: CircularProgressIndicator()),
                // A 404 is already on its way to the webview; anything else
                // stops here, so it needs its own way back into the app.
                error: (err) => err.status == 404
                    ? const Center(child: CircularProgressIndicator())
                    : Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TitleText(
                              text: err.errorMessage ?? 'Error occurred',
                            ),
                            SizedBox(height: edge),
                            GoButton(
                              fun: _goToLanding,
                              titleKey: "back".tr(),
                              w: 200,
                            ),
                          ],
                        ),
                      ),
                orElse: () =>
                    const Center(child: Text("Processing deep link...")),
              );
            },
          ),
        ),
      ),
    );
  }
}