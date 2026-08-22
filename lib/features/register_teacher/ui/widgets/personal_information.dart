 import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/register_teacher/logic/register_teacher_cubit.dart';
import 'package:el_moasser_app/features/register_teacher/logic/register_teacher_state.dart';
import 'package:el_moasser_app/features/register_teacher/ui/widgets/user_image.dart';
// import 'package:el_moasser_app/core/helpers/user_utilities.dart';
 import 'package:el_moasser_app/generated/assets.dart';
 import 'package:flutter/material.dart';
 import 'package:flutter/services.dart';
 import 'package:flutter_bloc/flutter_bloc.dart';
 import 'package:flutter_svg/svg.dart';
 import 'package:image_picker/image_picker.dart';

 import '../../../../core/constants/dimensions_constants.dart';
 import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/theming/widgets/error_line.dart';
 import '../../../../core/theming/widgets/gender_selection_button.dart';
 import '../../../../core/theming/widgets/input_text.dart';
 import '../../../../core/validators/name_validator.dart';
import '../../../../core/constants/app_enums.dart';
// import '../../domain/validators/name_validator.dart';
// import '../../logic/register_cubit.dart';
// import '../../logic/register_state.dart';
//
 class PersonalInformation extends StatefulWidget {
   const PersonalInformation({super.key,required this.setOldData,});
   final bool setOldData;

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

 class _PersonalInformationState extends State<PersonalInformation> {
   final oldData = UserUtilities().userDataForActiveAccount;
   late final registerCubit = context.read<RegisterTeacherCubit>();

  @override
  void initState() {
    super.initState();

    final dataToUse = UserUtilities().userDataForActiveAccount;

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
    return BlocBuilder<RegisterTeacherCubit, RegisterTeacherState>(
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [


            SizedBox(height: edge * 0.5),

            UserImage(
              profileImage: registerCubit.profileImage,
              gender: registerCubit.gender,
              showError: current is EmptyInput && registerCubit.profileImage == null,
              onCameraTapped: () => registerCubit.getImage(ImageSource.camera),
              onGalleryTapped: () => registerCubit.getImage(ImageSource.gallery),
              color: teacherBlack,
            ),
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
            ),
            SizedBox(height: edge * 0.3),

            Row(
              children: [
                GenderSelectionButton(
                  //title: "m_teacher",
                  selectedGender: registerCubit.gender,
                  widgetType: GenderTypeEnum.male,
                 userType: UserTypeEnum.teacher,
                 selectedItemColor: teacherBlack,
                 // iconAsset:  Assets.svgsFather,
                  onTap: () {
                    registerCubit.changeGender(GenderTypeEnum.male.name);
                    //setState(() {});
                  },
                ),
                SizedBox(width: edge * 0.5),

                GenderSelectionButton(
                 // title:  "f_teacher",
                  selectedGender: registerCubit.gender,
                  widgetType: GenderTypeEnum.female,
                  userType: UserTypeEnum.teacher,

                  //iconAsset:  Assets.svgsMother,
                  selectedItemColor: teacherBlack,
                  onTap: () {
                    //registerCubit.changeGender(registerCubit.userType == 'parent' ? "mother" : "female");
                    registerCubit.changeGender(GenderTypeEnum.female.name);
                    //setState(() {});
                  },
                ),
              ],
            ),
              SizedBox(height: edge ),
            InputText(
              title: "date_of_birth".tr(),
              hint: "date_of_birth_hint".tr(),
              keyboardType: TextInputType.datetime,
              onTap: () {
                registerCubit.pickDate(context,  20);
              },
              enable: true,
              isReadOnly: true,
              controller: registerCubit.birthDate,
              suffixIcon: IconButton(
                onPressed: () {
                  registerCubit.pickDate(context,  20);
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
