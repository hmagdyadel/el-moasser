import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/custom_check_box.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/x_button.dart';
import '../../../../generated/assets.dart';
import '../../logic/bookmarks_cubit.dart';
import '../../logic/bookmarks_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class BookmarksFilterBottomSheet extends StatefulWidget {
  /// Called when the user taps "reset" so the parent screen can jump back to
  /// tab 0 in addition to clearing the filter.
  final VoidCallback? onFilterReset;

  const BookmarksFilterBottomSheet({super.key, this.onFilterReset});

  @override
  State<BookmarksFilterBottomSheet> createState() =>
      _BookmarksFilterBottomSheetState();
}

class _BookmarksFilterBottomSheetState
    extends State<BookmarksFilterBottomSheet> {
  late List<String> _tempSelectedSubjects;

  @override
  void initState() {
    super.initState();
    _tempSelectedSubjects = List.from(
      context.read<BookmarksCubit>().selectedSubjectIds,
    );
  }

  void _onApply() {
    context.read<BookmarksCubit>().applySubjectFilter(_tempSelectedSubjects);
    context.pop();
  }

  void _onReset() {
    setState(() => _tempSelectedSubjects.clear());
    context.read<BookmarksCubit>().resetSubjectFilter();
    context.pop();
    widget.onFilterReset?.call();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookmarksCubit, BookmarksStates>(
      buildWhen: (_, _) => true,
      builder: (context, state) {
        final subjects = context.read<BookmarksCubit>().availableSubjects;
        final isLoading = state is Loading;

        return SizedBox(
          height: 0.6.sh,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius * 1.5),
              topRight: Radius.circular(radius * 1.5),
            ),
            child: Container(
              color: whiteColor,
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : subjects.isEmpty
                      ? EmptyWidget(
                          iconUrl: Assets.svgsEmptySubjects,
                          title: 'no_courses_for_me'.tr(),
                          subtitle: 'no_subjects'.tr(),
                          haveButton: false,
                        )
                      : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildHeader(),
                  SizedBox(height: edge),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: Column(
                        children: subjects.map((subject) {
                          final isSelected =
                          _tempSelectedSubjects.contains(subject.id);

                          return PressScale(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  _tempSelectedSubjects.remove(subject.id);
                                } else {
                                  _tempSelectedSubjects.add(subject.id);
                                }
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: edge * 0.5),
                              padding: EdgeInsets.symmetric(
                                horizontal: edge,
                                vertical: edge * 0.9,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? whiteColor : blue50,
                                borderRadius: BorderRadius.circular(radius),
                                border: Border.all(
                                  color: isSelected ? mainBlueColor : Colors.transparent,
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      subject.name,
                                      style: TextStyle(
                                        color: blue800,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),

                                  CustomCheckBox(
                                    isChecked: isSelected,
                                    onChanged: (_) {
                                      setState(() {
                                        if (isSelected) {
                                          _tempSelectedSubjects.remove(subject.id);
                                        } else {
                                          _tempSelectedSubjects.add(subject.id);
                                        }
                                      });
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      )
                    ),
                  ),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        color: secBlueColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius * 1.5),
          topRight: Radius.circular(radius * 1.5),
        ),
      ),
      padding: EdgeInsets.all(edge),
      child: Row(
        children: [
          XButton(onTap: () => context.pop()),
          SizedBox(width: edge * 0.5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(
                  text: 'filter'.tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                  align: TextAlign.start,
                ),
                SubTitleText(
                  text: 'filter_description'.tr(),
                  color: mainBlueColor,
                  fontSize: 16,
                  align: TextAlign.start,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: EdgeInsets.all(edge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SubTitleText(
                text: 'filter_applied'.tr(
                  args: [_tempSelectedSubjects.length.toString()],
                ),
                color: blue800,
              ),
              GestureDetector(
                onTap: _onReset,
                child: TitleText(
                  text: 'filter_reset'.tr(),
                  color: mainBlueColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          SizedBox(height: edge * 0.5),
          GoButton(fun: _onApply, titleKey: 'apply_filter'.tr()),
          SizedBox(height: edge * 0.5),
        ],
      ),
    );
  }
}