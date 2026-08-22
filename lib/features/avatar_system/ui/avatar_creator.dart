  import 'dart:io';
  import 'package:easy_localization/easy_localization.dart';
  import 'package:el_moasser_app/core/helpers/extensions.dart';
  import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
  import 'package:el_moasser_app/features/avatar_system/logic/avatar_cubit.dart';
  import 'package:el_moasser_app/features/avatar_system/logic/avatar_state.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
  import '../../../core/constants/dimensions_constants.dart';
  import '../../../core/constants/string_constants.dart';
  import '../../../core/theming/managers/color_manager.dart';
  import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';


  class AvatarCreatorScreen extends StatefulWidget {
    const AvatarCreatorScreen({super.key});

    @override
    State<AvatarCreatorScreen> createState() => _AvatarCreatorScreenState();
  }

  class _AvatarCreatorScreenState extends State<AvatarCreatorScreen> {
    late final AvatarCubit avatarCubit;

    @override
    void initState() {
      super.initState();
      avatarCubit=context.read<AvatarCubit>();
      avatarCubit.getAvatarAssets();
    }

    @override
    Widget build(BuildContext context) {
      return BlocListener<AvatarCubit, AvatarState>(
        listener: (context, state) {
          state.whenOrNull(
            success: (data) {
              if (data is File) {
                context.pop(data.path);
              }
            },
            error: (message) {
              context.showErrorToast(message);
            },
          );
        },
        child: Scaffold(
          backgroundColor: mainBlueColor,
          body: Stack(
            children: [
              Container(
                width: width.w,
                height: 390.h,
  
                padding: EdgeInsets.all(edge),
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.imagesLoginBackground),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: edge * 2),
                    Row(
                      children: [
                        PressScale(
                          onTap: () {
                            context.pop();
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: blue50,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_back_ios_new_outlined,
                              color: mainBlueColor,
                              size: 24,
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        TitleText(
                          text: "edit_personality".tr(),
                          fontSize: 20,
                          color: whiteColor,
                        ),
                      ],
                    ),
                    SizedBox(height: edge * 0.8),
                    BlocBuilder<AvatarCubit,AvatarState>(
                        builder: (context,state){
                          return Container(
                            width: 250.h,
                            height: 250.h,
                            padding: EdgeInsets.all(20),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child:state.whenOrNull(
                              loading: (){
                                return Skeletonizer(
                                  enabled: true ,
                                  child: ClipOval(
                                    child: Icon(Icons.person,size: 200.h,color: blue100,),
                                  ),
                                );
                              },
                              success: (response){
                                return Stack(
                                  children: [

                                    //skin
                                    if (avatarCubit.selectedSkin?.avatarPath != null)
                                      Center(child: SvgPicture.network(
                                        avatarCubit.selectedSkin!.avatarPath!,
                                        width: 200.h,
                                        height: 200.h,
                                      ),)
                                    else SizedBox.shrink(),

                                    //hair
                                    if (avatarCubit.selectedHair?.avatarPath != null)
                                      Center(
                                        child: SvgPicture.network(
                                          avatarCubit.selectedHair!.avatarPath!,
                                          width: 200.h,
                                          height: 200.h,
                                        ),
                                      ) else SizedBox.shrink(),


                                    //face
                                    if (avatarCubit.selectedFace?.avatarPath != null)
                                     Center(
                                       child:  SvgPicture.network(
                                         avatarCubit.selectedFace!.avatarPath!,
                                         width: 200.h,
                                         height: 200.h,
                                       ),
                                     ) else SizedBox.shrink(),

                                    //cloth
                                    if (avatarCubit.selectedCloth?.avatarPath != null)
                                      Center(
                                        child: SvgPicture.network(
                                          avatarCubit.selectedCloth!.avatarPath!,
                                          width: 200.h,
                                          height: 200.h,
                                        ),
                                      ) else SizedBox.shrink(),

                                    //accessories
                                    if (avatarCubit.selectedAccessories?.avatarPath != null)
                                      Center(
                                        child: SvgPicture.network(
                                          avatarCubit.selectedAccessories!.avatarPath!,
                                          width: 220.h,
                                          height: 220.h,
                                        ),
                                      ) else SizedBox.shrink()

                                  ],
                                );
                              }
                            )??SizedBox.shrink()
                          );
  
  
                        }
                    )
  
  
  
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  height: (height-390.h).h,
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height * 0.45,
                  ),
                  padding: EdgeInsets.all(edge),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(radiusInput * 2),
                      topRight: Radius.circular(radiusInput * 2),
                    ),
                  ),
                  child:BlocBuilder<AvatarCubit,AvatarState>(
                      builder: (context,state){
                        return Skeletonizer(
                            enabled: state is LoadedAvatarState,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildTabBar(),
                                SizedBox(height: edge),
                                Expanded(
                                  child: _buildGridView(),
                                ),
                                if (avatarCubit.isSaving)
                                  Padding(
                                    padding: EdgeInsets.symmetric(vertical: edge),
                                    child: CircularProgressIndicator(color: mainBlueColor),
                                  )
                                else
                                  GoButton(
                                    fun: () => avatarCubit.saveAvatarAsSvg(),
                                    titleKey: "continue".tr(),
                                    loading: state is LoadingAvatarState,
                                  ),
                                SizedBox(height: edge),
  
                              ],
                            ),
                          );
  
  
                      }
                  )
                ),
              ),
            ],
          ),
        ),
      );
    }


    Widget _buildTabBar() {
      return Container(
        height: 50.h,
        width: width.w,
        // padding: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: blue100,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
           mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildTabButton("skinsTap", "skin_icon.svg"),
            _buildTabButton("faceTap", "face_icon.svg"),
            _buildTabButton("hairTap", "hair_icon.svg"),
            _buildTabButton("clothesTap", "clothes_icon.svg"),
            _buildTabButton("accessoriesTap", "accessories_icon.svg"),
          ],
        ),
      );
    }
    Widget _buildTabButton(String tapName, String iconName) {
      final isSelected = avatarCubit.selectedTap == tapName;
      final isLoading = avatarCubit.state is! SuccessAvatarState;

      return Expanded(
        child: PressScale(
          onTap: () =>isLoading?null:avatarCubit.changeSelectedTap(tapName),
          child: Container(
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? mainBlueColor : blue100,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: SvgPicture.asset(
              "$svgsUrl/avatar/$iconName",
              colorFilter: ColorFilter.mode(
                isSelected ? whiteColor : blue200,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      );
    }

    Widget _buildGridView() {
      return GridView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: avatarCubit.getCurrentList().length,
        padding: EdgeInsets.symmetric(vertical: edge),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final item = avatarCubit.getCurrentList().elementAt(index);
          final isSelected = avatarCubit.isSelected(item);

          return PressScale(
            onTap: () => avatarCubit.onItemSelected(item),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: blue50,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? mainBlueColor : blue50,
                  width: 2,
                ),
              ),
              child: SvgPicture.network(
                item.avatarPath??'',
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      );
    }





  }