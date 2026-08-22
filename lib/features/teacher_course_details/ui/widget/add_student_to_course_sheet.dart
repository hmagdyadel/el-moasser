import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/data_confirmation_dialog_box.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/input_text_with_action.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../../login/data/models/login_response.dart';
import '../../../persons/logic/persons_cubit.dart';
import '../../../persons/logic/persons_state.dart';
class AddStudentToCourseSheet extends StatefulWidget {
  final String courseId;
  const AddStudentToCourseSheet({super.key, required this.courseId});

  @override
  State<AddStudentToCourseSheet> createState() => _AddStudentToCourseSheetState();
}

class _AddStudentToCourseSheetState extends State<AddStudentToCourseSheet> {
  final TextEditingController _studentCodeController = TextEditingController();
  late final cubit=context.read<PersonsCubit>();

  @override
  void dispose() {
    _studentCodeController.dispose();
    super.dispose();
  }

  void _getBarcode()async{
    String result=await context.pushNamed(Routes.barcodeScannerView,arguments: "scan_qr_barcode_hint_course".tr());
    cubit.searchForPerson(searchKey: result);
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: DraggableScrollableSheet(
        initialChildSize: keyboardHeight > 0 ? 0.8 : 0.30,
        minChildSize: 0.30,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                XButton(
                  onTap: () {
                    context.pop();
                  },
                ),
                SizedBox(height: edge * 0.6),


                TitleText(
                  text: "add_new_student".tr(),
                  color: mainBlueColor,
                  fontSize: 24,
                ),
                SizedBox(height: edge),
                BlocConsumer<PersonsCubit,PersonsState>(
                  listener:(context,state){
                    state.whenOrNull(
                      successSearch: (response) async {

                        response as UserDataModel?;
                        if (response != null) {
                          //context.pop();
                          bool? add = await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            isDismissible: false,
                            builder: (context) => DataConfirmationDialogBox(
                              person: response,
                              isParent: false,
                              isLoading: state is Loading,
                              courseId: widget.courseId,
                            ),
                          );
                          if (add ?? false) {
                            if(!context.mounted)return;
                            context.pop(true);
                          }

                        }
                      },
                      successAddRequest: (response) {
                        context.showSuccessToast(response ?? "");
                      },
                      error: (error) {
                        context.showErrorToast(error.errorMessage ?? "");
                      },
                    );
                  }
                  ,
                  builder: (context,state){
                    return  Container(
                      padding: EdgeInsets.all(edge * 0.6),
                      decoration: BoxDecoration(
                        color: blue50,
                        borderRadius: BorderRadius.circular(radiusInput),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SubTitleText(
                            text: "add_students_by_phone_or_email".tr(),
                            color: blue800,
                            fontSize: 14,
                            align: TextAlign.start,
                          ),
                          SizedBox(height: edge * 0.6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: InputTextWithAction(
                                  hint: "phone_or_email".tr(),
                                  actionIcon: Assets.svgsAddChildAction,
                                  onActionTap:(){
                                   // context.pop();
                                    cubit.searchForPerson(searchKey: _studentCodeController.text);
                                  },
                                  fillColor: whiteColor,
                                  actionLoading: state is Loading,
                                  controller: _studentCodeController,
                                  errorMessage: cubit.errorMessage,
                                  isError:state is Error,
                                  enable:  state is! Loading,
                                  keyboardType: TextInputType.number,
                                  maxLength: 11,

                                  onChanged: (value) {

                                  },
                                ),
                              ),
                              SizedBox(width: edge * 0.5),
                              GoButton.imageOnly(
                                fun: state is Loading ? null : _getBarcode,
                                image: SvgPicture.asset(
                                  Assets.svgsAddNewChildChoices,
                                  width: 24,
                                  height: 24,
                                ),
                                w: 50,
                                hi: 50,
                                btColor: secBlueColor,
                                enable: state is! Loading,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },

                ),

                // Link existing account option

              ],
            ),
          );
        },
      ),
    );
  }
}