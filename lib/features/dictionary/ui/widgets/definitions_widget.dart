import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' as loader;
import 'package:flutter_svg/svg.dart';

import '../../../../core/theming/widgets/line.dart';
import '../../data/models/dictionary_response.dart';
import '../../logic/dictionary_cubit.dart';
import '../../logic/dictionary_state.dart';
import 'bottom_sheet_details.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class DefinitionsWidget extends StatelessWidget {
  const DefinitionsWidget({required this.dictionaryDataModel, super.key});

  final DictionaryDataModel dictionaryDataModel;

  @override
  Widget build(BuildContext context) {
    final words = dictionaryDataModel.assignedWordsList ?? [];


    return ListView(
      padding: EdgeInsets.all(edge),
      children: [
        // Header
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: edge * 0.5,
            vertical: edge * 0.2,
          ),
          decoration: BoxDecoration(
            color: mainBlueColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radiusInner),
              topRight: Radius.circular(radiusInner),
            ),
          ),
          child: SubTitleText(
            text: dictionaryDataModel.sectionName ?? "definitions".tr(),
            fontSize: 16,
            color: whiteColor,
          ),
        ),

        // Words list
        BlocBuilder<DictionaryCubit, DictionaryState>(
          builder: (context, state) {
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: edge * 0.5,
                vertical: edge * 0.5,
              ),
              decoration: BoxDecoration(
                color: blue50,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(radiusInner),
                  bottomRight: Radius.circular(radiusInner),
                ),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: words.length,
                itemBuilder: (context, index) {
                  final item = words[index];
                  return PressScale(
                    onTap: () => _tapBottomSheet(context, item),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Word name
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  TitleText(
                                    text: item.name ?? "",
                                    fontSize: 16,
                                    color: blue800,
                                  ),
                                  if (item.translatedWords != null &&
                                      item.translatedWords!.isNotEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: edge / 4,
                                      ),
                                      child: SubTitleText(
                                        text: item.translatedWords!.join(
                                          " - ",
                                        ),
                                        align: TextAlign.start,
                                        color: blue600,
                                        fontSize: 14,
                                      ),
                                    ),
                                ],
                              ),
                            ),

                            // Audio icon
                            PressScale(
                              onTap: () => context
                                  .read<DictionaryCubit>()
                                  .playAudio(item),
                              behavior: HitTestBehavior.translucent,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: edge / 2,
                                ),
                                child: _buildAudioIcon(item, state),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: edge / 2),
                        if (index != words.length - 1) ...[
                          Line(),
                          SizedBox(height: edge / 2),
                        ],
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  void _tapBottomSheet(BuildContext context, AssignedWordsModel item) {
    showBottomSheetDetails(
      context,
      item.name,
      item.wordType,
      item.translatedWords,
      "",
      "",
      () => context.read<DictionaryCubit>().playAudio(item),
      item.imagePath,
    );
  }

  Widget _buildAudioIcon(AssignedWordsModel item, DictionaryState state) {
    if (state is LoadingVoiceDictionary && item.soundLoading == true) {
      return loader.SpinKitRing(color: mainBlueColor, size: 24, lineWidth: 3);
    }
    if (item.isPlaying == true) {
      return SvgPicture.asset(Assets.svgsPauseVoice, width: 24, height: 24);
    }
    return SvgPicture.asset(Assets.svgsVolume, width: 24, height: 24);
  }
}
