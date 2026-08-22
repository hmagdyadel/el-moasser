import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/features/boarding/data/models/on_boarding_response.dart';
import 'package:el_moasser_app/features/boarding/data/repo/onboarding_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/storage_utilities.dart';
import '../../../core/routing/routes.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final OnboardingRepo _onBoardingRepo;

  OnboardingCubit(this._onBoardingRepo)
    : super(const OnboardingState.initial()) {
    getOnBoarding();
  }

  int currentIndex = 0;
  final PageController pageController = PageController();

  List<OnBoardingModel> onBoardingList = [];

  void changeIndex(int index) {
    emit(OnboardingState.loading());
    if (index < onBoardingList.length) {
      currentIndex = index;
      emit(OnboardingState.success(onBoardingList));
    }
  }

  void goToNextPage(BuildContext context) {
    if (currentIndex < onBoardingList.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      StorageUtilities.setString("onBoarding", "seen");
      context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: false);
    }
  }

  void getOnBoarding() async {
    try {
      emit(const OnboardingState.loading());

      final response = await _onBoardingRepo.getOnboarding();

      if (isClosed) return;

      response.when(
        success: (apiResponse) {
          onBoardingList = apiResponse!;
          emit(OnboardingState.success(onBoardingList));
        },
        failure: (error) {
          emit(OnboardingState.error(message: error.toString()));
        },
      );
    } catch (e) {
      if (isClosed) return;

      emit(OnboardingState.error(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
