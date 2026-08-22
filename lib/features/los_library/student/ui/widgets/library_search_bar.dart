import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/user_utilities.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/search_input.dart';
import '../../../../../generated/assets.dart';
import '../../../../grades/logic/grades_cubit.dart';
import '../../../../../core/constants/app_enums.dart';
import '../../logic/los_library_cubit.dart';
import '../../logic/los_library_state.dart';
import 'los_library_filter_bottom_sheet.dart';

/// Search field + filter button (with applied-filters badge) for the learning
/// objects library. Opens the [LosLibraryFilterBottomSheet].
class LibrarySearchBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;

  const LibrarySearchBar({super.key, required this.controller, required this.focusNode});

  void _openFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final isTeacher = UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name;
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(value: context.read<LosLibraryCubit>()),
            if (isTeacher) BlocProvider.value(value: context.read<GradesCubit>()),
          ],
          child: const LosLibraryFilterBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.1),
      child: Row(
        children: [
          Expanded(
            child: SearchInput(
              hint: "search_about_course".tr(),
              controller: controller,
              focusNode: focusNode,
            ),
          ),
          SizedBox(width: edge * 0.4),
          GestureDetector(
            onTap: () => _openFilter(context),
            child: BlocBuilder<LosLibraryCubit, LosLibraryState>(
              builder: (context, state) {
                final filterCount = context.read<LosLibraryCubit>().appliedFiltersCount;
                return Badge(
                  isLabelVisible: filterCount > 0,
                  alignment: Alignment.topRight,
                  label: Text(filterCount.toString()),
                  backgroundColor: mainRedColor,
                  child: Container(
                    padding: EdgeInsets.all(edge * 0.5),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: SvgPicture.asset(
                      Assets.svgsFilter,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
