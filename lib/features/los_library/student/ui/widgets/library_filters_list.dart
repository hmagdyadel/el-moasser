import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../logic/los_library_cubit.dart';
import '../../logic/los_library_state.dart';
import 'package:el_moasser_app/core/theming/widgets/safe_image_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Learning-object type ids (fixed backend seed values). Used by the filter
/// chips so each one sends the correct `typeId` to the API.
class LoTypeIds {
  const LoTypeIds._();

  static const String pdf = '08acff52-5e78-11f1-828b-0a44ef65cd1f';
  static const String quiz = '08ad022d-5e78-11f1-828b-0a44ef65cd1f';
  static const String video = '08ad01ca-5e78-11f1-828b-0a44ef65cd1f';
  static const String interactiveGame2D = '08ad0395-5e78-11f1-828b-0a44ef65cd1f';

  // Other available types (not currently mapped to a chip):
  // dictionary        08ad028c-5e78-11f1-828b-0a44ef65cd1f
  // html5             08ad015b-5e78-11f1-828b-0a44ef65cd1f
  // interactive 3D    08ad03e9-5e78-11f1-828b-0a44ef65cd1f
  // unity             08ad02e9-5e78-11f1-828b-0a44ef65cd1f
  // web quiz          08ad033d-5e78-11f1-828b-0a44ef65cd1f
}

class LibraryFiltersList extends StatefulWidget {
  /// Emits the selected chip's `typeId` (null for the "All" chip).
  final ValueChanged<String?>? onFilterSelected;

  const LibraryFiltersList({super.key, this.onFilterSelected});

  @override
  State<LibraryFiltersList> createState() => _LibraryFiltersListState();
}

class _LibraryFiltersListState extends State<LibraryFiltersList> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LosLibraryCubit, LosLibraryState>(
      builder: (context, state) {
        final cubit = context.read<LosLibraryCubit>();

        // Selection is derived from the cubit's actual applied type so the
        // highlighted chip always matches the data being shown. Applying a
        // grade/term/subject filter clears the type, which correctly snaps the
        // selection back to "All" instead of leaving a stale chip highlighted.
        final String? selectedTypeId = cubit.currentTypeId;

        // Types from the current response when available, otherwise the cached
        // list from previous responses. Falling back to the cache lets the chips
        // stay put while a filtered re-fetch is loading.
        final List<LosType> apiTypes = state.maybeWhen(
          success: (_, _, types, _, _) => types,
          orElse: () => cubit.cachedTypes,
        );

        // Only show the skeleton on the very first load, when no types are known
        // yet. Once the chips exist, a type-change reload keeps them visible (and
        // the selected chip highlighted) so the row doesn't collapse and scroll
        // back to "All".
        final bool isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            ) &&
            apiTypes.isEmpty;

        final List<Map<String, dynamic>> filters = [];

        if (isLoading) {
          for (int i = 0; i < 5; i++) {
            filters.add({
              "icon": Assets.svgsAllItems,
              "label": "Loading...",
              "typeId": null,
              "isNetworkIcon": false,
            });
          }
        } else {
          filters.add({"icon": Assets.svgsAllItems, "label": "all".tr(), "typeId": null, "isNetworkIcon": false});

          for (final type in apiTypes) {
            if (type.key == '0') continue;

            filters.add({
              "icon": type.icon,
              "label": type.name ?? '',
              "typeId": type.id,
              "isNetworkIcon": true,
            });
          }
        }

        return Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: blue50,
            highlightColor: blue100,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: Row(
              spacing: edge * 0.4,
              children: List.generate(filters.length, (index) {
                final filter = filters[index];
                final isSelected =
                    !isLoading && (filter["typeId"] as String?) == selectedTypeId;
                final isNetwork = filter["isNetworkIcon"] == true;

              return PressScale(
                onTap: () {
                  widget.onFilterSelected?.call(filter["typeId"] as String?);
                },
                child: Container(
                  width: 90,
                  padding: EdgeInsets.symmetric(vertical: edge * 0.6),
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInput),
                    border: isSelected ? Border.all(color: mainBlueColor) : null,
                  ),
                  child: Column(
                    children: [
                      if (isLoading)
                        Container(height: 32, width: 32, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)))
                      else if (isNetwork && filter["icon"] != null)
                        SafeImageWidget(
                          imageUrl: filter["icon"],
                          width: 32,
                          height: 32,
                          fallbackWidget: SvgPicture.asset(Assets.svgsAllItems, height: 32, width: 32),
                        )
                      else
                        SvgPicture.asset(filter["icon"], height: 32, width: 32),
                      SizedBox(height: edge * 0.45),
                      isSelected
                          ? TitleText(text: filter["label"], fontSize: 16, color: mainBlueColor)
                          : SubTitleText(text: filter["label"], fontSize: 14, color: blue400),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}
