import 'package:flutter/material.dart';
import 'package:fly_to_target/fly_to_target.dart';

import '../services/coin_animation_service.dart';

mixin CoinAnimationMixin<T extends StatefulWidget>
    on State<T>, TickerProviderStateMixin<T> {
  late final FlyToTargetController _coinFlyController =
      FlyToTargetController();

  late final CoinAnimationService coinAnimationService =
      CoinAnimationService(flyController: _coinFlyController);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_coinFlyController.isAttached) {
      // `this` is guaranteed to be a TickerProvider by the `on` constraint
      _coinFlyController.attach(context, this);
    }
  }

  @override
  void dispose() {
    _coinFlyController.dispose();
    coinAnimationService.dispose();
    super.dispose();
  }

  /// Trigger the coin-fly animation.
  ///
  /// Coins burst from the center-bottom of the screen and fly toward
  /// [targetKey]. Returns when the animation and point-persist are done.
  Future<void> triggerCoinAnimation(
    int earnedPoints,
    GlobalKey targetKey,
  ) {
    debugPrint("triggerCoinAnimation");
    return coinAnimationService.triggerAnimation(
      context,
      earnedPoints,
      targetKey,
    );
  }
}
