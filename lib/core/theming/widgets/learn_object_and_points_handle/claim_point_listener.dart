import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../features/claim_points/logic/claim_points_cubit.dart';
import '../../../../features/claim_points/logic/claim_points_states.dart';
import '../../../helpers/user_utilities.dart';
import '../../../mixins/coin_animation_mixin.dart';
import 'open_learning_object.dart';

class ClaimPointListener extends StatefulWidget {
  const ClaimPointListener({
    super.key,
    required this.refreshFun,
     this.coinAnimationMixin,
     this.pointsContainerKey,
  });

  final Function refreshFun;
  final CoinAnimationMixin? coinAnimationMixin;
  final GlobalKey? pointsContainerKey;

  @override
  State<ClaimPointListener> createState() => _ClaimPointListenerState();
}

class _ClaimPointListenerState extends State<ClaimPointListener> {
  @override
  void dispose() {
    // Safety net: if this screen goes away while points are still held back
    // (e.g. the user pressed back before/while the coins were flying), release
    // them now so the counter is never left stale.
    UserUtilities().flushPendingPoints();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ClaimPointsCubit, ClaimPointsStates>(
      listener: (context, state) {
        state.whenOrNull(
          // The list behind us is refetched whether or not the visit earned
          // anything. Dictionary and PDF objects award no points, so their
          // claim comes back with nothing awarded — and the refresh used to
          // sit inside the branch below, which left those two showing the
          // progress and degree they had before the student opened them.
          success: (response) {
            widget.refreshFun();

            final int awarded =
                ((response?.pointsAwarded) as num?)?.toInt() ?? 0;
            if (awarded <= 0) {
              debugPrint('❌ not getting any points');
              UserUtilities().flushPendingPoints();
              return;
            }

            debugPrint('✅ Success - Get points: $awarded');

            // Check if screen is still active before showing dialog.
            // If we bail out here no animation will run, so release the
            // points to the UI right away.
            if (!context.mounted) {
              UserUtilities().flushPendingPoints();
              return;
            }
            final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? false;
            if (!isCurrentRoute) {
              debugPrint('⚠️ Screen not active, skipping dialog');
              UserUtilities().flushPendingPoints();
              return;
            }

            showPointAlert(
              context: context,
              pointsCount: awarded,
              coinAnimationMixin: widget.coinAnimationMixin,
              pointsContainerKey: widget.pointsContainerKey,
            );
          },
          // A rejected claim still means the object was opened: the visit is
          // registered separately, so the score can have moved even though
          // there was nothing to award. Refetching costs a request the screen
          // would otherwise miss entirely.
          error: (_) => widget.refreshFun(),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
