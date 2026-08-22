import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import '../../logic/library_states.dart';
import '../widgets/all_courses_tab.dart';
import '../widgets/parent_library_shimmer_loading.dart';

class ParentLibraryScreen extends StatefulWidget {
  const ParentLibraryScreen({super.key});

  @override
  State<ParentLibraryScreen> createState() => _ParentLibraryScreenState();
}

class _ParentLibraryScreenState extends State<ParentLibraryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LibraryCubit>().getLibraryContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, bottom: edge),
          child: TitleText(
            text: "library".tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
        ),

      ),
      body: RefreshIndicator(
        backgroundColor: whiteColor,
        color: mainBlueColor,
        notificationPredicate: (notification) =>
            notification.metrics.axis == Axis.vertical,
        onRefresh: () async {
          await context.read<LibraryCubit>().getLibraryContent();
        },
        child: BlocBuilder<LibraryCubit, LibraryStates>(
          builder: (context, state) {
            return state.when(
              initial: () => const ParentLibraryShimmerLoading(),
              loading: () => const ParentLibraryShimmerLoading(),
              empty: () => _buildEmpty(context),
              error: (_) => _buildEmpty(context),
              filtered: (data) => _buildContent(data),
              success: (data) => _buildContent(data),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(LibraryResponse data) {
    return Column(
      children: [
        Divider(color: blue100, thickness: 1),
        Expanded(
          child: AllCoursesTab(
            groups: data.allCourses ?? [],
            filters: data.filters,
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: EmptyWidget(
          iconUrl: Assets.svgsEmptySubjects,
          title: "no_added_courses".tr(),
          subtitle: "no_added_courses_hint".tr(),
        ),
      ),
    );
  }
}
