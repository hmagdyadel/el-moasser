import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/features/dictionary/ui/widgets/bottom_sheet_details.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart' as loader;
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/models/dictionary_response.dart';
import '../../logic/dictionary_cubit.dart';
import '../../logic/dictionary_state.dart';

class HorizontalTableWidget extends StatefulWidget {
  const HorizontalTableWidget({
    required this.dictionaryDataModel,
    super.key,
  }); // 👈 remove state prop entirely

  final DictionaryDataModel dictionaryDataModel;

  @override
  State<HorizontalTableWidget> createState() => _HorizontalTableWidgetState();
}

class _HorizontalTableWidgetState extends State<HorizontalTableWidget> {
  List<String> types = [];

  @override
  void initState() {
    types.addAll(
      widget.dictionaryDataModel.assignedWordsList
          ?.map((assignWord) => assignWord.wordType ?? "")
          .toSet() ??
          [],
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DictionaryCubit, DictionaryState>(

      builder: (context, state) {

        return ListView(
          padding: EdgeInsets.zero,
          children: types.map((type) {
            return Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: edge),
                  padding: EdgeInsets.symmetric(
                    horizontal: edge * 0.5,
                    vertical: edge * 0.3,
                  ),
                  decoration: BoxDecoration(
                    color: mainBlueColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(radiusInner),
                      topRight: Radius.circular(radiusInner),
                    ),
                  ),
                  child: Row(
                    children: [
                      SubTitleText(
                        text: type,
                        fontSize: 16,
                        color: whiteColor,
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(radiusInner),
                    bottomRight: Radius.circular(radiusInner),
                  ),
                  child: Container(
                    color: blue50,
                    margin: EdgeInsets.symmetric(horizontal: edge),
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.dictionaryDataModel.assignedWordsList
                          ?.where((w) => w.wordType == type)
                          .length ??
                          0,
                      itemBuilder: (context, index) {
                        final items = widget
                            .dictionaryDataModel.assignedWordsList
                            ?.where((w) => w.wordType == type)
                            .toList() ??
                            [];
                        final item = items[index];

                        return GestureDetector(
                          onTap: () => tapBottomSheet(item),
                          child: Container(
                            color: Colors.transparent,
                            padding: EdgeInsets.symmetric(
                              horizontal: edge * 0.5,
                              vertical: edge,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TitleText(
                                  text: item.name ?? "",
                                  fontSize: 16,
                                  color: blue800,
                                  align: TextAlign.start,
                                  fontWeight: FontWeight.w500,
                                ),
                                Expanded(
                                  child: Text(
                                    item.translatedWords?.join(" - ") ?? "",
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: blue800,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    softWrap: true,
                                    overflow: TextOverflow.visible,
                                    maxLines: null,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    if (item.imagePath != null) {
                                      tapBottomSheet(item);
                                    }
                                    context
                                        .read<DictionaryCubit>()
                                        .playAudio(item);
                                  },
                                  behavior: HitTestBehavior.translucent,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: edge / 2),
                                    child: _buildAudioIcon(item, state), // 👈 pass state
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          Divider(color: blue200, height: 1),
                    ),
                  ),
                ),
                SizedBox(height: edge),
              ],
            );
          }).toList(),
        );
      },
    );
  }

  void tapBottomSheet(AssignedWordsModel item) {
    showBottomSheetDetails(
      context,
      item.name,
      item.wordType,
      item.translatedWords,
      "",
      "",
          () => context.read<DictionaryCubit>().playAudio(item), // 👈 route through cubit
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
