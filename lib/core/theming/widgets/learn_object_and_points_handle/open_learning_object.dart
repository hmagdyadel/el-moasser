import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../features/claim_points/data/models/claim_points_model.dart';
import '../../../../features/claim_points/logic/claim_points_cubit.dart';
import '../../../../features/claim_points/ui/claim_points_screen.dart';
import '../../../../features/landing/ui/widgets/qr_code_dialog_box.dart';
import '../../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../../../features/quiz/ui/quiz_type_selection.dart';
import '../../../../features/quiz/ui/widgets/parent_quiz_chart_bottom_sheet.dart';
import '../../../constants/app_enums.dart';
import '../../../mixins/coin_animation_mixin.dart';
import '../../../routing/routes.dart';
import '../../../helpers/extensions.dart';
import '../../../services/usage_service.dart';
import '../login_bottom_sheet.dart';
Future<dynamic> openLearningObject({required BuildContext context, required LearningObjectModel? learningObject, bool isFromProgress = false,})async{
  if (!context.mounted) return;
  if(learningObject?.accessLevel==AccessLevelEnum.paid.value  )
    {
      if (UserUtilities().isAuthenticated) {
        await showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          isDismissible: false,
          backgroundColor: Colors.transparent,
          builder: (_) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: const QrCodeDialogBox(),
            );
          },
        );
      } else {
        loginBottomSheet(context);
      }
      return;
    }
  final isParent = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.parent.name;
  final typeName = (learningObject?.type?.name ?? learningObject?.typeName ?? '').toLowerCase();

  if (isParent) {
    if (isFromProgress && typeName.contains('quiz')) {
      if (learningObject != null) {
        showParentQuizChartBottomSheet(context, learningObject);
      }
    }
    return;
  }
  else{
    String? routeName;
    Object? arguments;


    if (typeName.contains('video')){
      routeName = Routes.videoPlayerScreen;
      arguments ={
        'learningObject':learningObject,
     //   'isRTL':isRTL
      };
    }
    else if (typeName.contains('quiz')) {
      bool? isResultAfterAllQuiz=await showQuizTypeSelection(loId: learningObject!.id!,context: context);
      if(isResultAfterAllQuiz!=null){
        routeName=Routes.quizLandingScreen;
      }
      arguments = {
        "isResultAfterAllQuiz": isResultAfterAllQuiz,
        "lo": learningObject,
        //"isRTL":isRTL
      }   ;
    }
    else if (typeName.contains('2d')) {
      routeName = Routes.viewer2dGames;
      arguments =  arguments ={
        'learningObject':learningObject,
        //'isRTL':isRTL
      };
    }
    else if (typeName.contains('3d')) {
      routeName = Routes.viewer3dGames;
      arguments =  arguments ={
        'learningObject':learningObject,
       // 'isRTL':isRTL
      };
    }
    else if (typeName.contains('dictionary')) {
      routeName = Routes.dictionaryScreen;
      arguments = arguments ={
        'learningObject':learningObject,
       // 'isRTL':isRTL
      };
    }
    else if (typeName.contains('pdf')) {
      routeName = Routes.pdfViewerScreen;
      arguments = arguments ={
        'learningObject':learningObject,
       // 'isRTL':isRTL
      };
    }
    else if (typeName.contains('html')) {
      routeName = Routes.urlViewerScreen;
      arguments = arguments ={
        'learningObject':learningObject,
     //   'isRTL':isRTL
      };
    }

    else{
      debugPrint("this type name :$typeName is not supported");

    }

    if (routeName == null||!context.mounted) return;

    final beforeDateTime = DateTime.now();
    final pointsCubit= context.read<ClaimPointsCubit>();
    final dynamic result = await context.pushNamed(routeName,arguments: arguments);
    bool? addPoints;
    if (result is bool) {
      addPoints = result;
    } else if (result is Map) {
      addPoints = result['addPoints'] as bool?;
    }
    final isStudent = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.student.name;
    if(isStudent) {
      final watchedDuration = DateTime.now().difference(beforeDateTime).inSeconds;
      UsageService.addUsage(
        durationSeconds: watchedDuration,
      );
      final int ?videoDuration = learningObject?.duration;

      // Awaited, and moved ahead of the claim: registering the visit is what
      // advances the object's progress, and the screen being returned to
      // refetches as soon as the claim settles. Sent in parallel, that refetch
      // could read the object back exactly as it was before it was opened.
      await pointsCubit.accessLo(learningObject?.id ?? "");
      pointsCubit.setTime(learningObject?.id ?? "", watchedDuration);

      if (addPoints ?? false) {
        pointsCubit.claimPoints(ClaimPointsModel(
            sourceId: learningObject?.id ?? "",
            videoDuration: videoDuration ?? 0,
            watchedDuration: watchedDuration,
            isLO: true
        ));
      }
    }
    return result;
  }
}
void showPointAlert({ required BuildContext context, required int pointsCount, CoinAnimationMixin? coinAnimationMixin, GlobalKey? pointsContainerKey})async{
  // We are about to show the dialog, so take ownership of the held-back points
  // from the watchdog: every path below ends in flushPendingPoints().
  UserUtilities().beginPointsReveal();
  final result = await showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 600),
    pageBuilder: (context, animation, secondaryAnimation) => const SizedBox(),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutBack);
      return Transform.scale(
        scale: curved.value,
        child: Opacity(
          opacity: animation.value,
          child: ClaimPointsScreen(points: pointsCount),
        ),
      );
    },
  );

  // The points counter is held back until this point so the coins visibly
  // land on an old value. Flush it in every path — dialog dismissed without
  // claiming, screen gone, or no animation available — so the user always
  // ends up with the correct total.
  if (!context.mounted || result == null || coinAnimationMixin == null || pointsContainerKey == null) {
    UserUtilities().flushPendingPoints();
    return;
  }

  try {
    await coinAnimationMixin.triggerCoinAnimation(pointsCount, pointsContainerKey);
  } finally {
    UserUtilities().flushPendingPoints();
  }
}
