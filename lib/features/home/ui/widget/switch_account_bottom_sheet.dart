import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:el_moasser_app/features/login/ui/widgets/add_new_account.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/profile_image_with_border.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../login/data/models/login_response.dart';
import '../../../login/ui/widgets/switch_account_password.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


class SwitchAccountBottomSheet extends StatefulWidget {
  const SwitchAccountBottomSheet({super.key});

  @override
  State<SwitchAccountBottomSheet> createState() =>
      _SwitchAccountBottomSheetState();
}

class _SwitchAccountBottomSheetState extends State<SwitchAccountBottomSheet> {
  //String? selectedUserId;
  LoginDataModel? selectedUser;

  @override
  void initState() {
    super.initState();
    selectedUser = UserUtilities().loginData;
  }

  @override
  Widget build(BuildContext context) {
    final accounts = UserUtilities().accounts;

    return DraggableScrollableSheet(
      initialChildSize: accounts.length > 2 ? 0.6 : 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.only(right: edge, left: edge, bottom: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: edge * 0.2),
              DragHandle(),
              SizedBox(height: edge * 0.6),
              TitleText(
                text: "switch_account".tr(),
                color: mainBlueColor,
                fontSize: 18,
              ),
              SizedBox(height: edge * 0.6),


              Expanded(
                child: RadioGroup<String?>(
                  groupValue: selectedUser?.userData.id,
                  onChanged: (id) {
                    final account = accounts.firstWhere(
                      (e) => e.userData.id == id,
                    );
                    _handleSwitchAccount(account);
                  },
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: accounts.length,
                    itemBuilder: (context, index) {
                      final account = accounts[index];
                      final bool isActive = account.userData.id ==
                          UserUtilities().loginData?.userData.id;
                      final String displayName = UserUtilities.formatName(
                        account.userData.firstName,
                        account.userData.lastName,
                        fullName: account.userData.fullName,
                      );

                      return PressScale(
                        onTap: () {
                          _handleSwitchAccount(account);
                        },
                        child: Container(
                          margin: EdgeInsets.only(bottom: edge * 0.4),
                          padding: EdgeInsets.all(edge * 0.8),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                            border: isActive
                                ? Border.all(color: mainBlueColor, width: 2)
                                : null,
                          ),
                          child: Row(
                            children: [
                              Radio<String?>(
                                value: account.userData.id,
                                activeColor: mainBlueColor,
                              ),
                              SizedBox(width: edge * 0.3),
                              SizedBox(
                                width: 50,
                                height: 50,
                                child: ProfileImageWithBorder(
                                  imageUrl: account.userData.profileImage ?? '',
                                  gender: account.userData.gender,
                                  userType: account.userData.userType,
                                ),
                              ),
                              SizedBox(width: edge * 0.5),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TitleText(
                                    text: displayName,
                                    fontSize: 18,
                                    color: mainBlueColor,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SubTitleText(
                                    text: account.userData.userType ==
                                            UserTypeEnum.student.name
                                        ? account.userData.grade?.descriptions
                                                ?.getNameByContext(context) ??
                                            ''
                                        :account.userData.userType ==
                                        UserTypeEnum.teacher.name
                                        ? "teacher_account".tr(): "parent_account".tr(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),



              GoButton(
                fun: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: false,
                    builder: (context) => AddNewAccount(),
                  );
                },
                titleKey: "add_new_account".tr(),
                btColor: secBlueColor,
                textColor: mainBlueColor,
              ),
              SizedBox(height: edge),
            ],
          ),
        );
      },
    );
  }
  void _handleSwitchAccount(LoginDataModel account){
    final activeUserId = UserUtilities().userDataForActiveAccount?.id;
    // Update radio selection
    setState(() => selectedUser = account);
    // CASE 1: user selected the SAME active account
    if (account.userData.id == activeUserId) {
      Navigator.pop(
        context,
      ); // just close this bottom sheet
      return;
    }
    // CASE 2: user selected a DIFFERENT account
    if (context.mounted) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: false,
        builder: (context) => SwitchAccountPassword(
          accountToBeSwitched: account.userData,
        ),
      );
    }
  }
}
