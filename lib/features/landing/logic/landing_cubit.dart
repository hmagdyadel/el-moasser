import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/navigation_service.dart';
import '../../library/logic/library_cubit.dart';
import '../../notifications/logic/notification_cubit.dart';
import 'landing_state.dart';
import 'user_role.dart';

class LandingCubit extends Cubit<LandingState> {
  LandingCubit() : super(const LandingState.initial());

  int currentIndex = 0;

  /// The active user's role, always derived on-demand from the single source of
  /// truth — [UserUtilities().userDataForActiveAccount].userType — so it can
  /// never go stale relative to the active account.
  UserRole get role =>
      resolveRole(UserUtilities().userDataForActiveAccount?.userType);

  // ─────────────────────────────────────────────
  // Called once from LandingScreen.initState()
  // ─────────────────────────────────────────────
  void initRole() {
    emit(LandingState.loaded());
  }

  void changeIndex(int index) {
    // Removed: if (index == 2) return;
    if (index != currentIndex) {
      if (currentIndex == 1) {
        final context = NavigationService.navigatorKey.currentContext;
        if (context != null) {
          context.read<LibraryCubit>().resetFilters();
        }
      }

      currentIndex = index;

      if (index == 3 && role is ParentRole) {
        final context = NavigationService.navigatorKey.currentContext;
        if (context != null) {
          context.read<NotificationCubit>().resetNotificationCount();
        }
      }


      // emit loading then loaded so BlocBuilder always rebuilds
      emit(LandingState.loading());
      emit(LandingState.loaded());
    }
  }

  void changeIndexAtStart(int index) {
    currentIndex = index;
  }
}

