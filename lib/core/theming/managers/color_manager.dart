import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';

const Color whiteColor = Colors.white;
const Color blackColor = Colors.black;
const Color _mainBlueColor = Color(0xff3152A4);

const Color _mainBlueColorParent = Color(0xff1C3A84);

/// Forces every role-based colour to resolve to the student palette.
///
/// Logging out does not necessarily leave the app without an active account —
/// this is a multi-account app, so another stored account is promoted into the
/// active slot. Without this override the auth screens would inherit that
/// account's role colours, e.g. showing the teacher palette on the login screen
/// right after a teacher logs out.
///
/// Exposed as a notifier (rather than a plain bool) so that widgets built from
/// it — notably [MaterialApp.theme] at the app root — rebuild when it flips.
final ValueNotifier<bool> studentPaletteOverride = ValueNotifier<bool>(false);

/// Pins the palette to the student role for as long as it is enabled.
///
/// Not needed for the normal auth flow — [_hasLiveSession] already covers that
/// automatically. This is the manual lever for any screen that must look
/// pre-auth while a session is still live (e.g. an add-account sheet opened
/// from inside a teacher session).
void useStudentPalette(bool enabled) {
  studentPaletteOverride.value = enabled;
}

/// Whether a genuinely signed-in account is driving the UI.
///
/// Logging out removes the active account but promotes another stored one into
/// the active slot, so "an account exists" does not mean "someone is signed
/// in". Only the signed-in account keeps its access token — every other stored
/// account has it blanked by `_clearTokens` — so a non-empty token is what
/// separates a live session from a leftover.
bool get _hasLiveSession {
  final token = UserUtilities().loginData?.accessToken;
  return token != null && token.isNotEmpty;
}

Color get mainBlueColor {
  if (studentPaletteOverride.value || !_hasLiveSession) return _mainBlueColor;
  final userType = UserUtilities().userDataForActiveAccount?.userType;
  if (userType == UserTypeEnum.teacher.name) {
    return teacherBlack;
  } else if (userType == UserTypeEnum.parent.name) {
    return _mainBlueColorParent;
  }
  return _mainBlueColor;
}

Color fadedBlackColor = Color(0xff000000).withValues(alpha: 0.05);

const Color _secBlueColor = Color(0xffDBE5FF);
Color get secBlueColor {
  if (studentPaletteOverride.value || !_hasLiveSession) return _secBlueColor;
  return UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name ? _teacherLightBlack : _secBlueColor;
}

const Color notificationsNew = Color(0xffC7D2FE);
const Color mainRedColor = Color(0xffDE4949);
const Color blueColor = Color(0xff306CB2);
const Color mainGreenColor = Color(0xff25B877);
const Color secGreenColor = Color(0xffDCF3D7);
const Color mainOrangeColor = Color(0xffF38439);
const Color mainYellowColor = Color(0xffFFCC5B);
const Color secOrangeColor = Color(0xffFFEFDF);
const Color thirdOrangeColor = Color(0xffFFD9C5);
//const Color mainPinkColor =Color(0xffE43F63);
const Color babyPinkColor = Color(0xffFE646F);
const Color errorBackgroundColor = Color(0xffFFE1E1);
const Color mainAquaColor = Color(0xffD6FBF8);
const Color lavenderColor = Color(0xffE6CFFF);
const Color subjectStatisticsHeaderColor = Color(0xffECDBFF);
const Color subjectStatisticsTextsColor = Color(0xff7F3CC7);
const Color blue25 = Color(0xffEEF3FF);
const Color blue0 = Color(0x2D2F391A);
const Color blue50 = Color(0xffF6F7F9);
const Color blue100 = Color(0xffE7E8EC);
const Color blue200 = Color(0xffC5C7D1);
const Color blue300 = Color(0xffAFB1BE);
const Color blue400 = Color(0xff999BAD);
const Color blue500 = Color(0xff81859A);
const Color blue600 = Color(0xff64687D);
const Color blue700 = Color(0xff535566);
const Color blue800 = Color(0xff40424F);
const Color blue900 = Color(0xff2D2F39);
const Color mode800 = Color(0xff43454D);
const Color mode900 = Color(0xff7F2AED);
const Color aiColor = Color(0xffC94C54);
const Color aiSecColor = Color(0x80C94C54);
//const Color aiBackgroundColor =Color(0xffFAF6FF);
const Color gPSsColor = Color(0xff1A1818);
const Color answersColor = Color(0xff4B4B4B);
const Color educationalContainer = Color(0xffEDF2FF);
const Color filesContainer = Color(0xffFFF8EC);
const Color trainingContainer = Color(0xffFFEEF0);
const Color soundWaveBackground = Color(0xffF2F3FA);
const Color rateButtonSuccess = Color(0xffE5FFED);
const Color verifyPhoneContainer = Color(0xffFFEADC);
const Color secondRedColor = Color(0xffFFE2E2);
const Color teacherBlack = Color(0xff1C1C1E);
const Color _teacherLightBlack = Color(0x261C1C1E);
const Color parentNotification = Color(0xffFFEED0);
const String defaultColor = 'F6F7F9';

Color transparentColor = const Color(0xFF5C5C5C).withValues(alpha: 0.1);
