import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';

import 'package:el_moasser_app/core/theming/widgets/data_confirmation_dialog_box.dart';
import 'package:el_moasser_app/features/persons/logic/persons_cubit.dart';
import 'package:el_moasser_app/features/persons/logic/persons_state.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';

import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/inner_app_bar.dart';
import '../../../../core/theming/widgets/title_text.dart';
import 'widgets/add_parent_qr_code_dialog_box.dart';

class ParentsListScreen extends StatefulWidget {
  const ParentsListScreen({super.key});

  @override
  State<ParentsListScreen> createState() => _ParentsListScreenState();
}

class _ParentsListScreenState extends State<ParentsListScreen> {
  late final cubit = context.read<PersonsCubit>();

  @override
  void initState() {
    cubit.getLinkedUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, backBt: true, title: "parents".tr()),

      body: Padding(
        padding:  EdgeInsets.all(edge),
        child: BlocConsumer<PersonsCubit, PersonsState>(
          builder: (context, state) {
            final loadingWidget = state.whenOrNull(
              loading: () {
                return Skeletonizer(
                  enabled: true,
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      TitleText(text: "added_parents_count".tr(), fontSize: 18, color: blue800),
                      SizedBox(height: edge),
                      Expanded(
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 5,
                          separatorBuilder: (_, _) => SizedBox(height: edge / 2),
                          itemBuilder: (_, index) {
                            return Container(
                              padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.8),
                              decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  TitleText(text: "name", align: .start, color: mainBlueColor, fontSize: 16),
                                  SizedBox(height: 8),
                                  SubTitleText(text: "01111111111", align: .start, color: blue800, fontSize: 16),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
            if (loadingWidget != null) return loadingWidget;
            // Empty State
            if (cubit.linkedUserList?.isEmpty ?? true) {
              return EmptyWidget(iconUrl: Assets.svgsEmptyParents, title: "no_parents".tr(), subtitle: "start_adding_parents".tr(), haveButton: false);
            }
            int length = cubit.linkedUserList?.length ?? 0;
            return Column(
              crossAxisAlignment: .start,
              children: [
                TitleText(
                  text: "added_parents_count".tr(args: [length.toString()]),
                  fontSize: 18,
                  color: blue800,
                ),
                SizedBox(height: edge),
                Expanded(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: length,
                    separatorBuilder: (_, _) => SizedBox(height: edge / 2),
                    itemBuilder: (_, index) {
                      var parent = cubit.linkedUserList![index];
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.8),
                        decoration: BoxDecoration(color: blue50, borderRadius: .circular(radiusInput)),
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            TitleText(text: parent.fullName ?? "name", align: .start, color: mainBlueColor, fontSize: 16),
                            SizedBox(height: 8),
                            SubTitleText(text: parent.phoneNumber ?? "01111111111", align: .start, color: blue800, fontSize: 16),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
          listener: (context, state) {
            state.whenOrNull(
              successSearch: (response) async {
                response as UserDataModel?;
                if (response != null) {
                  //context.pop();
                  bool? add = await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    isDismissible: false,
                    builder: (context) => DataConfirmationDialogBox(person: response, isParent: true, isLoading: state is Loading),
                  );
                  if (add ?? false) {
                    cubit.sendAddRequest(response.id!);
                  }

                  // context.pushNamed(Routes.createChildAccountScreen);
                }
              },
              successAddRequest: (response) {
                context.showSuccessToast(response ?? "");
              },
              error: (error) {
                context.showErrorToast(error.errorMessage ?? "");
              },
            );
          },
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: edge, top: edge, right: edge, bottom: edge + MediaQuery.of(context).padding.bottom),
        child: GoButton(
          fun: () async {
            String qrOrPhone = await showScanWidget();
            if (!context.mounted) return;
            cubit.searchForPerson(searchKey: qrOrPhone);
            // UserDataModel parent = getParentData(qrOrPhone);
            // bool isConfirmed = await showDataConfirmationWidget(parent);
            // debugPrint("is confirmed $isConfirmed");
          },
          titleKey: "add_parent".tr(),
          btColor: secBlueColor,
          textColor: mainBlueColor,
        ),
      ),
    );
  }

  Future<String> showScanWidget() async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: const AddParentQrCodeDialogBox(),
        );
      },
    );
    return result;
  }

  Future<bool> showDataConfirmationWidget(UserDataModel parent) async {
    final bool? isConfirmed = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: DataConfirmationDialogBox(person: parent, isParent: true, isLoading: false),
        );
      },
    );
    return isConfirmed ?? false;
  }
}
