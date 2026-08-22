import 'package:flutter/material.dart';
import '../../../core/helpers/user_utilities.dart';
import 'parents_profile_screen.dart';
import 'profile_as_guest.dart';
import 'profile_screen.dart';
import 'teacher_profile_screen.dart';

class GeneralProfile extends StatelessWidget {
  const GeneralProfile({super.key});

  @override
  Widget build(BuildContext context) {
    //return const TeacherProfileScreen();

    final userType = UserUtilities().userDataForActiveAccount?.userType;

    return switch (userType) {
      'guest' => ProfileAsGuest(),
      'parent' => ParentsProfileScreen(),
      'teacher' => TeacherProfileScreen(),
      _ => ProfileScreen(),
    };

  }
}
