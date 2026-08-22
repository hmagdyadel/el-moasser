import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/alert_model_widget.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/image_upload_widget.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../profile/logic/profile_cubit.dart';
import '../../register/logic/register_cubit.dart';
import '../../register/logic/register_state.dart';
import '../../register/ui/widgets/personal_information.dart';
import '../../register_teacher/ui/widgets/user_image.dart';
class EditPersonalInfoScreen extends StatefulWidget {
  const  EditPersonalInfoScreen({super.key});

  @override
  State<EditPersonalInfoScreen> createState() => _EditPersonalInfoScreenState();
}

class _EditPersonalInfoScreenState extends State<EditPersonalInfoScreen> {
   XFile? selectedImage;

  void _onImageSelected(XFile? image) {
    selectedImage = image;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: InnerAppBar(
          backGroundColor: whiteColor,
          backBt: true, title: "personal_information".tr()),
      body:SingleChildScrollView(
          padding: .all(edge),
        child: Column(
          children: [
            if(UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name)
            UserImage(
              currentImageUrl: UserUtilities().userDataForActiveAccount?.profileImage,
              gender: UserUtilities().userDataForActiveAccount?.gender,
              profileImage: selectedImage,
              onImageSelected: (image) {
                setState(() {
                  selectedImage = image;
                });
              },
            )
            else
            ImageUploadWidget(
              onImageSelected: _onImageSelected,
              currentImage: UserUtilities().userDataForActiveAccount?.profileImage,
              // A parent editing their own profile: the male/female presets read
              // as a student, so show the adult pair instead.
              useAdultAvatars: getType() == UserTypeEnum.parent,
            ),
            SizedBox(height: edge,),
            PersonalInformation(
              setOldData: true,
             userType: getType(),
             // userType: UserUtilities().userDataForActiveAccount.userType UserTypeEnum.student,
            )
          ],
        )
      ),
        bottomNavigationBar:  Padding(
          padding: EdgeInsets.only(left: edge,right: edge,top: edge,bottom: edge*2),
          child: BlocConsumer<RegisterCubit, RegisterStates>(
            listener: (context, state) {
              state.whenOrNull(
                error: (message, errors) {
                  context.showErrorToast(message);
                },
                successUpdate: (response) {
                  // RegisterCubit has already stored the updated user, but the
                  // menu page renders from ProfileCubit — push it there too, or
                  // the avatar stays stale until a tab switch rebuilds it.
                  context.read<ProfileCubit>().syncFromActiveAccount();
                  context.pop();
                }
              );
            },
            builder: (context, state) {


              return GoButton(
                fun: () {
                  showSaveModel(context);
                },
                titleKey: "save_changes".tr(),
                loaderColor: Colors.white,
                loading: state is Loading,
              );
            },
          ),
        ),

    );
  }
  void showSaveModel(BuildContext con){
     showModalBottomSheet(
         isScrollControlled: false,
         isDismissible: false,
         context: context,
         builder: (context){
           return AlertModelWidget(
             modalTitleKey: 'save_changes',
             modalSubtitleKey: 'want_to_save',
             modalWarningKey: '',
             firstButtonFunction: (){
               context.pop().then((value){
                 if(!con.mounted)return;
                 con.read<RegisterCubit>().editPersonalInfo(photo: selectedImage);

               });
             },
             firstButtonTextKey: 'save' ,);
         }
     );
   }
   UserTypeEnum getType(){
    switch (UserUtilities().userDataForActiveAccount!.userType){
      case 'student':return UserTypeEnum.student;
      case 'teacher':return UserTypeEnum.teacher;
      case 'parent':return UserTypeEnum.parent;
      default:return UserTypeEnum.student;
    }
   }
}
