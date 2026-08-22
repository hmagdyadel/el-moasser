
import 'package:another_flushbar/flushbar.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../core/constants/dimensions_constants.dart';
import '../../core/theming/widgets/title_text.dart';
import '../../generated/assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/string_constants.dart';
import '../models/name_model.dart';
import '../routing/direction_routing.dart';
import '../services/navigation_service.dart';
import '../theming/managers/color_manager.dart';
import '../theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

extension Navigation on BuildContext {
  // Get the navigator state once and reuse it
  NavigatorState? get _navigator => NavigationService.navigatorKey.currentState;

  Future<dynamic> pushNamed(
    String routeName, {
    Object? arguments,
    SlideDirection? slideDirection,
  }) {
    debugPrint("will pushNamed to $routeName");
    final navigator = _navigator;
    if (navigator == null) {
      throw Exception("Navigator is not available");
    }

    final RouteSettings settings =
        RouteSettings(name: routeName, arguments: arguments);
    final Route<dynamic>? route =
        navigator.widget.onGenerateRoute?.call(settings);

    if (route == null ||
        (route is! MaterialPageRoute && route is! CupertinoPageRoute)) {
      throw Exception(
        "Route $routeName is not defined in onGenerateRoute or is not a MaterialPageRoute.",
      );
    }

    final Widget page;
    if (route is PageRoute) {
      page = route.buildPage(
          navigator.context,
          route.animation ?? const AlwaysStoppedAnimation(1.0),
          route.secondaryAnimation ?? const AlwaysStoppedAnimation(0.0));
    } else {
      throw Exception("Route $routeName does not support building a page.");
    }
    final isRTL = navigator.context.locale.languageCode == 'ar';

    // Use provided direction or default based on language
    final direction = slideDirection ??
        (isRTL
            ? SlideDirection.leftToRight
            : SlideDirection.rightToLeft);
    return navigator.push(
      CustomPageRoute(
        page: page,
        duration: const Duration(milliseconds: 300),
        direction: direction,
      ),
    );
  }

  Future<dynamic> pushReplacementNamed(
    String routeName, {
    Object? arguments,
    SlideDirection? slideDirection,
  }) {
    final navigator = _navigator;
    debugPrint("will pushReplacementNamed to $routeName");

    if (navigator == null) {
      throw Exception("Navigator is not available");
    }

    final RouteSettings settings =
        RouteSettings(name: routeName, arguments: arguments);
    final Route<dynamic>? route =
        navigator.widget.onGenerateRoute?.call(settings);

    if (route == null ||
        (route is! MaterialPageRoute && route is! CupertinoPageRoute)) {
      throw Exception(
          "Route $routeName is not defined in onGenerateRoute or is not a MaterialPageRoute.");
    }

    final Widget page;
    if (route is PageRoute) {
      page = route.buildPage(
          navigator.context,
          route.animation ?? const AlwaysStoppedAnimation(1.0),
          route.secondaryAnimation ?? const AlwaysStoppedAnimation(0.0));
    } else {
      throw Exception("Route $routeName does not support building a page.");
    }
// Use provided direction or default based on language
    final isRTL = navigator.context.locale.languageCode == 'ar';

    // Use provided direction or default based on language
    final direction = slideDirection ??
        (isRTL
            ? SlideDirection.leftToRight
            : SlideDirection.rightToLeft);
    return navigator.pushReplacement(
      CustomPageRoute(
        page: page,
        duration: const Duration(milliseconds: 300),
        direction: direction,
      ),
    );
  }

  Future<dynamic> pushNamedAndRemoveUntil(
    String routeName, {
    Object? arguments,
    required bool predicate,
    SlideDirection? slideDirection,
  }) {
    final navigator = _navigator;
    debugPrint("will pushNamedAndRemoveUntil to $routeName");
    if (navigator == null) {
      throw Exception("Navigator is not available");
    }

    final RouteSettings settings =
        RouteSettings(name: routeName, arguments: arguments);
    final Route<dynamic>? route =
        navigator.widget.onGenerateRoute?.call(settings);

    if (route == null ||
        (route is! MaterialPageRoute && route is! CupertinoPageRoute)) {
      throw Exception(
          "Route $routeName is not defined in onGenerateRoute or is not a MaterialPageRoute.");
    }

    final Widget page;
    if (route is PageRoute) {
      page = route.buildPage(
          navigator.context,
          route.animation ?? const AlwaysStoppedAnimation(1.0),
          route.secondaryAnimation ?? const AlwaysStoppedAnimation(0.0));
    } else {
      throw Exception("Route $routeName does not support building a page.");
    }
// Use provided direction or default based on language
    final isRTL = navigator.context.locale.languageCode == 'ar';

    // Use provided direction or default based on language
    final direction = slideDirection ??
        (isRTL
            ? SlideDirection.leftToRight
            : SlideDirection.rightToLeft);
    return navigator.pushAndRemoveUntil(
      CustomPageRoute(
        page: page,
        duration: const Duration(milliseconds: 300),
        direction: direction,
      ),
      (Route<dynamic> route) => predicate,
    );
  }

  Future<void> pop([dynamic result]) async {
    final navigator = _navigator;

    if (navigator == null) return;

    final currentRoute =
        ModalRoute.of(navigator.context)?.settings.name;

    debugPrint(
      'POP → from: $currentRoute | result: $result',
    );

    if (navigator.canPop()) {
      navigator.pop(result);
    }
  }


  void showErrorToast(String msg) {
    final lowerMsg = msg.trim().toLowerCase();
    if (lowerMsg == "no internet connection" ||
        lowerMsg == "no_internet_connection" ||
        lowerMsg == "no_internet_connections".tr().toLowerCase()) {
      return;
    }

    final navigator = _navigator;
    if (navigator == null) return;

    Flushbar(
      messageText: Row(
        children: [
          PressScale(
            onTap: () => navigator.context.pop(),
            child: const Icon(Icons.clear),
          ),
          SizedBox(width: edge),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(
                text: "error_happen".tr(),
                color: mainRedColor,
                // SubTitleText below always renders at 16 (it ignores its own
                // fontSize), so the title has to sit above that to read as the
                // heading it is.
                fontSize: 18,
                align: TextAlign.start,
              ),
              SizedBox(height: edge * 0.25),
              SubTitleText(
                text: msg,
                align: TextAlign.start,
                color: blue500,
              )
            ],
          )),
          PressScale(
            onTap: () => debugPrint("object"),
            child: SvgPicture.asset(Assets.svgsErrorIcon),
          ),
        ],
      ),
      flushbarPosition: FlushbarPosition.TOP,
      padding: EdgeInsets.symmetric(vertical: edge * 0.6, horizontal: edge),
      margin: EdgeInsets.symmetric(horizontal: edge),
      isDismissible: true,
      duration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(radiusInner),
      backgroundColor: errorBackgroundColor,
      borderColor: mainRedColor,
    ).show(navigator.context);
  }

  void showSuccessToast(String message, {double? fontSize, bool scaleFont = true}) {
    final navigator = _navigator;
    if (navigator == null) return;

    Flushbar(
      messageText: Row(
        children: [
          Expanded(
              child: SubTitleText(
            text: message,
            align: TextAlign.start,
            color: Colors.white,
                fontSize: fontSize,
                scaleFont: scaleFont,
          )),
        ],
      ),
      messageColor: Colors.white,
      messageSize: 18,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      isDismissible: true,
      duration: const Duration(milliseconds: 2500),
      flushbarPosition: FlushbarPosition.BOTTOM,
      barBlur: .1,
      backgroundColor: blue900,
      borderColor: blue900,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(10),
    ).show(navigator.context);
  }
  void showAlertToast(String message) {
    final navigator = _navigator;
    if (navigator == null) return;

    Flushbar(
      messageText: Row(
        children: [
          Expanded(
              child: SubTitleText(
                text: message,
                align: TextAlign.start,
                color: Colors.white,
              )),
        ],
      ),
      messageColor: Colors.white,
      messageSize: 18,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      isDismissible: true,
      duration: const Duration(milliseconds: 2500),
      flushbarPosition: FlushbarPosition.BOTTOM,
      barBlur: .1,
      backgroundColor: blue900,
      borderColor: blue900,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(10),
    ).show(navigator.context);
  }

/*  void showNotification({required String title, required String message, String? imageUrl}) {
    final navigator = _navigator;
    if (navigator == null) return;

    Flushbar(
      messageText: Row(
        children: [
          if (imageUrl != null && imageUrl.isNotEmpty)
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(radiusInner),
                  // half of width/height = circle
                  child: Image.network(
                    imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: edge * 0.6),
              ],
            ),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleText(
                text: title,
                align: TextAlign.start,
                color: blue800,
              ),
              SubTitleText(
                text: message,
                align: TextAlign.start,
                color: blue800,
              ),
            ],
          )),
        ],
      ),
      messageColor: Colors.white,
      messageSize: 18,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      isDismissible: true,
      duration: const Duration(milliseconds: 2500),
      flushbarPosition: FlushbarPosition.TOP,
      barBlur: .1,
      boxShadows: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          offset: const Offset(0.0, 2.0),
          blurRadius: 8.0,
        ),
      ],
      backgroundColor: blue50,
      borderColor: blue50,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(10),
    ).show(navigator.context);
  }*/

  double getSafeAreaHeight(BuildContext context){
    return  MediaQuery.of(context).padding.top;
  }
}


extension NameExtension on Name {
  String? getNameByContext(BuildContext context) {
    switch (context.locale.languageCode) {
      case 'ar':
        return ar;
      case 'en':
        return en;
      default:
        return defaultAppLanguageCode;
    }
  }
}
extension ColorExtention on String{
  Color hexToColor() {
    String hexColor = replaceAll('#', '');

    if (hexColor.isEmpty) return Colors.transparent;

    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor'; // add alpha if missing
    }

    try {
      return Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      debugPrint('Error parsing hex color: $hexColor');
      return Colors.transparent;
    }
  }

}
extension TimeExtention on int{
  String toHMS() {
    final hours = this ~/ 3600;
    final minutes = (this % 3600) ~/ 60;
    final seconds = this % 60;

    final secondsStr = seconds.toString().padLeft(2, '0');

    if (hours > 0) {
      final minutesStr = minutes.toString().padLeft(2, '0');
      return "$hours:$minutesStr:$secondsStr";
    } else {
      return "$minutes:$secondsStr";
    }
  }
}





/////////

// extension QuestionHintX on QuestionModel {
//   String? get answerHint => map(
//         mcq: (mcq) => mcq.answerHint,
//         essay: (essay) => essay.answerHint,
//         cc: (cc) => cc.answerHint,
//         unknown: (_) => null,
//       );
// }
//
// extension QuestionModelX on QuestionModel {
//   String? get answerModel => map(
//         mcq: (mcq) => mcq.answerModel,
//         essay: (essay) => essay.answerModel,
//         cc: (cc) => cc.answerModel,
//         unknown: (_) => null,
//       );
// }
//
// extension QuestionModelExtensions on QuestionModel {
//   int? get questionUidExt => map(
//         mcq: (mcq) => mcq.uid,
//         essay: (essay) => essay.uid,
//         cc: (cc) => cc.uid,
//         unknown: (_) => null,
//       );
// }
//
// extension QuestionBookmarkX on QuestionModel {
//   Map<String, dynamic> toBookmarkData() {
//     return map(
//       mcq: (q) => {
//         'uid': q.uid,
//         'body': q.body,
//         'head': q.head,
//         'answer_model': q.answerModel,
//         'answer_hint': q.answerHint,
//         'question_type': 'mcq',
//
//
//         'choices': q.choices.map((e) => e.toJson()).toList(),
//       },
//       essay: (q) => {
//         'uid': q.uid,
//         'body': q.body,
//         'head': q.head,
//         'answer_model': q.answerModel,
//         'question_type': 'essay',
//         'answer_hint': q.answerHint,
//       },
//       cc: (q) => {
//         'uid': q.uid,
//         'body': q.body,
//         'head': q.head,
//         'answer_model': q.answerModel,
//         'answer_hint': q.answerHint,
//         'question_type': 'cc',
//
//         'choices': q.choicesList?.map((e) => e.toJson()).toList(),
//       },
//       unknown: (_) => {},
//     );
//   }
// }
//
// extension ApiErrorDetailsX on List<Map<String, dynamic>> {
//   Map<String, List<String>> toFieldErrors() {
//     final Map<String, List<String>> result = {};
//
//     for (final map in this) {
//       map.forEach((key, value) {
//         if (value is List) {
//           result[key] = value.map((e) => e.toString()).toList();
//         }
//       });
//     }
//
//     return result;
//   }
// }
//
//
// extension UserQuestionX on UserQuestion {
//   static UserQuestion ccDefaultList({
//     required QuestionModel question,
//     bool checkAnswerPress = false,
//     bool isTrueAnswer = false,
//   }) {
//     return UserQuestion.cc(
//       question: question,
//       userAnswerList: List.filled(10, ""),
//       checkAnswerPress: checkAnswerPress,
//       isTrueAnswer: isTrueAnswer,
//     );
//   }
// }

