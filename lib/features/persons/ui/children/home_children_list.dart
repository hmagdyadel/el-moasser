import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';

import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:el_moasser_app/features/persons/logic/persons_cubit.dart';
import 'package:el_moasser_app/features/persons/logic/persons_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/theming/widgets/data_confirmation_dialog_box.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../generated/assets.dart';
import 'widgets/add_new_child_choices.dart';
import 'widgets/child_card_details.dart';

class HomeChildrenList extends StatefulWidget {
  const HomeChildrenList({super.key});

  @override
  State<HomeChildrenList> createState() => _HomeChildrenListState();
}

class _HomeChildrenListState extends State<HomeChildrenList> {
  late final cubit = context.read<PersonsCubit>();

  @override
  void initState() {
    cubit.getLinkedUsers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(edge),
      child: BlocConsumer<PersonsCubit, PersonsState>(
        builder: (context, state) {
          // Loading State
          final loadingWidget = state.whenOrNull(
            loading: () {
              return ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: 4,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => SizedBox(height: edge / 2),
                itemBuilder: (context, index) {
                  return Skeletonizer(
                    enabled: true,
                    child: ChildCardDetails(child: UserDataModel(fullName: "fullName")),
                  );
                },
              );
            },
          );

          // If loading, return it
          if (loadingWidget != null) {
            return loadingWidget;
          }

          // Empty State
          if (cubit.linkedUserList?.isEmpty ?? true) {
            return EmptyWidget(
              iconUrl: Assets.svgsEmptyChildren,
              title: "no_child_title".tr(),
              subtitle: "no_child_hint".tr(),
              customButtonLabel: "add_child".tr(),
              backToHome: false,
              onCustomButtonTap: () {
                if (context.mounted) {
                  showModalBottomSheet(context: context, isScrollControlled: true, isDismissible: false, builder: (context) => AddNewChildChoices());
                }
              },
            );
          }

          // Data State
          return ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: cubit.linkedUserList?.length ?? 0,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => SizedBox(height: edge / 2),
            itemBuilder: (context, index) {
              return ChildCardDetails(child: cubit.linkedUserList![index],innerWidget: false,);
            },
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
                  builder: (context) => DataConfirmationDialogBox(person: response, isParent: false, isLoading: state is Loading),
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
    );
  }
}
