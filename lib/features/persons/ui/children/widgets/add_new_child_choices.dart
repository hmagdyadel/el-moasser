import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/features/persons/logic/persons_cubit.dart';
import 'package:el_moasser_app/features/persons/logic/persons_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/go_button.dart';
import '../../../../../core/theming/widgets/input_text_with_action.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';




class AddNewChildChoices extends StatefulWidget {
  const AddNewChildChoices({super.key});

  @override
  State<AddNewChildChoices> createState() => _AddNewChildChoicesState();
}

class _AddNewChildChoicesState extends State<AddNewChildChoices> {
  final TextEditingController _childCodeController = TextEditingController();
  late final cubit=context.read<PersonsCubit>();

  @override
  void dispose() {
    _childCodeController.dispose();
    super.dispose();
  }


  void _addNewChild() {
    context.pop();
    context.pushNamed(Routes.createChildAccountScreen);
  }
  void _getBarcode() async {
    String result = await context.pushNamed(
      Routes.barcodeScannerView,
      arguments: "scan_qr_barcode_hint_child".tr(),
    );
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
        initialChildSize: keyboardHeight > 0 ? 0.8 : 0.45,
        minChildSize: 0.4,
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
                  text: "add_new_child".tr(),
                  color: mainBlueColor,
                  fontSize: 24,
                ),
                SizedBox(height: edge),

                // Add new child option
                PressScale(
                  onTap: _addNewChild,
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.6),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleText(
                          text: "add_new_child".tr(),
                          color: mainBlueColor,
                          fontSize: 16,
                        ),
                        SizedBox(height: edge * 0.5),
                        Row(
                          children: [
                            Expanded(
                              child: SubTitleText(
                                text: "parent_account_login_only".tr(),
                                color: blue800,
                                fontSize: 14,
                                align: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: edge * 0.4),
                BlocBuilder<PersonsCubit,PersonsState>(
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
                          TitleText(
                            text: "existing_account".tr(),
                            color: mainBlueColor,
                            fontSize: 16,
                          ),
                          SizedBox(height: edge * 0.5),
                          SubTitleText(
                            text: "link_child_account_to_parent".tr(),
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
                                  hint: "child_phone_number".tr(),
                                  actionIcon: Assets.svgsAddChildAction,
                                  onActionTap:(){
                                    context.pop();
                                    cubit.searchForPerson(searchKey: _childCodeController.text);
                                  },
                                  actionLoading: state is Loading,
                                  controller: _childCodeController,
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