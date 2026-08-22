import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/error_line.dart';
import '../../../../core/theming/widgets/gender_selection_button.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/validators/name_validator.dart';
import '../../../../core/constants/app_enums.dart';
import '../../logic/register_cubit.dart';
import '../../logic/register_state.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key,required this.setOldData,required this.userType});
  final bool setOldData;
  final UserTypeEnum userType;

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  final oldData = UserUtilities().userDataForActiveAccount;
  late final RegisterCubit registerCubit = context.read<RegisterCubit>();
  late final bool isStudent;
  late final bool isGoogleRegister;

  @override
  void initState() {
    super.initState();
    isStudent=widget.userType==UserTypeEnum.student;
    isGoogleRegister = registerCubit.isSocialRegister;
    final dataToUse = (isStudent &&
            UserUtilities().loginData?.userData.userType == 'parent')
        ? UserUtilities().activeChildForParent
        : UserUtilities().userDataForActiveAccount;

    if (dataToUse != null && (widget.setOldData)) {
      registerCubit.fullName.text =
          "${dataToUse.firstName ?? ''} ${dataToUse.lastName ?? ''}";

      registerCubit.birthDate.text = dataToUse.dateOfBirth?.split("T")[0] ?? '';

      registerCubit.gender =
          dataToUse.gender?.toUpperCase() ?? GenderTypeEnum.male.name;
    }
  }

  @override
  Widget build(BuildContext context) {



    return BlocBuilder<RegisterCubit, RegisterStates>(
      buildWhen: (previous, current) {
        return current is EmptyInput ||
            current is ValidationErrors ||
            current is Error ||
            current is Loading ||
            current is Loaded;
      },
      builder: (context, current) {
        // Extract name error if exists
        String? nameError;
        if (current is ValidationErrors) {
          final nameErrors = current.errors.where((e) => e.contains("name"));
          if (nameErrors.isNotEmpty) {
            nameError = nameErrors.first.tr();
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: edge * 0.5),
            InputText(
              title: "name".tr(),
              hint: "name_hint".tr(),
              maxLength: 30,
              controller: registerCubit.fullName,
              keyboardType: TextInputType.name,
              inputFormatters: [
                FilteringTextInputFormatter.allow(NameValidator.nameInputRegex),
              ],
              onChanged: (value) => registerCubit.onNameChanged(value),
              errorMessage: nameError,
              isError: nameError != null,
              enable: !isGoogleRegister,
              isReadOnly: isGoogleRegister,
            ),
            SizedBox(height: edge * 0.8),
            Row(
              children: [
                GenderSelectionButton(
                 // title: widget.isStudent ? "male" : "father",
                  selectedGender: registerCubit.gender,
                  widgetType: GenderTypeEnum.male,
                 // iconAsset:  widget.isStudent ? Assets.svgsMale : Assets.svgsFather,
                  onTap: () {
                    // registerCubit.changeGender(registerCubit.userType == 'parent' ? "father" : "male");
                    registerCubit.changeGender("male");
                    setState(() {});
                  },
                  userType: widget.userType,
                ),
                SizedBox(width: edge * 0.5),

                GenderSelectionButton(
                 // title:  widget.isStudent ? "female" : "mother",
                  selectedGender: registerCubit.gender,
                  userType: widget.userType,
                  widgetType: GenderTypeEnum.female,
                 // iconAsset:  widget.isStudent ? Assets.svgsFemale : Assets.svgsMother,
                  onTap: () {
                    //registerCubit.changeGender(registerCubit.userType == 'parent' ? "mother" : "female");
                    registerCubit.changeGender("female");
                    setState(() {});
                  },
                ),
              ],
            ),
            SizedBox(height: edge * 0.6),
            InputText(
              title: "date_of_birth".tr(),
              hint: "date_of_birth_hint".tr(),
              keyboardType: TextInputType.datetime,
              onTap: () {
                registerCubit.pickDate(context,  isStudent? 3 : 20);
              },
              enable: true,
              isReadOnly: true,
              controller: registerCubit.birthDate,
              suffixIcon: IconButton(
                onPressed: () {
                  registerCubit.pickDate(context,  isStudent ? 3 : 20);
                },
                icon: SvgPicture.asset(Assets.svgsDate),
              ),
            ),
            if (current is ValidationErrors)
              ...current.errors
                  .where((e) => e.contains("date_of_birth"))
                  .map((e) => ErrorLine(text: e.tr())),
          ],
        );
      },
    );
  }
}
