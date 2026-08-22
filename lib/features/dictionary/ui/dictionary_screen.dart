import 'package:easy_localization/easy_localization.dart' as easy_localization;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/audio_text.dart';
import '../../../core/theming/widgets/empty_widget.dart';
import '../../../core/theming/widgets/loader.dart';
import '../../../core/theming/widgets/public_tab_bar.dart';
import '../../../generated/assets.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../data/models/dictionary_response.dart';
import '../logic/dictionary_cubit.dart';
import '../logic/dictionary_state.dart';
import 'widgets/definitions_widget.dart';
import 'widgets/dictionary_appbar.dart';
import 'widgets/grid_table.dart';
import 'widgets/horizontal_table_widget.dart';

class DictionaryScreen extends StatefulWidget {
  const DictionaryScreen({required this.learningObject, super.key,});

  final LearningObjectModel learningObject;

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  late final cubit = context.read<DictionaryCubit>();

  @override
  void initState() {
    cubit.getDictionaryData(widget.learningObject.id!);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: widget.learningObject.lang=='ar'?TextDirection.rtl:.ltr,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, t) {
            if (didPop) return;
            context.pop(true);
          },
          child: Scaffold(
            appBar: DictionaryAppBar(

              losModel: widget.learningObject,
            ),
            body: Directionality(
              textDirection: TextDirection.ltr,
              child: BlocBuilder<DictionaryCubit, DictionaryState>(
                builder: (context, state) {
                  final isLoading = state is LoadingDictionary;

                  if (isLoading) {
                    return Center(child: Loader(color: mainBlueColor));
                  }

                  final sections =
                      state.whenOrNull(vocabulary: (items, _) => items) ??
                          cubit.dictionarySections ??
                          [];

                  if (sections.isEmpty) {
                    return EmptyWidget(
                      iconUrl: Assets.svgsEmptySubjects,
                      title: "no_dictionary_words".tr(),
                      subtitle: "no_dictionary_words_description".tr(),
                      backToHome: false,
                      customButtonLabel: "back_lesson".tr(),
                      onCustomButtonTap: (){
                        context.pop(true);
                      },
                    );
                  }

                  // ✅ No more SingleChildScrollView + SizedBox(height: height)
                  return RefreshIndicator(
                    color: mainBlueColor,
                    onRefresh: () async {
                      cubit.getDictionaryData(widget.learningObject.id!);
                      await cubit.stream.firstWhere(
                            (state) => state is! LoadingDictionary,
                      );
                    },
                    // ✅ TabBar fills the body — each tab scrolls independently
                    child: buildPublicTabBar(sections, state),
                  );
                },
              ),
            ),
          ),
        )
    );
  }

  PublicTabBar buildPublicTabBar(
      List<DictionaryDataModel> sections,
      DictionaryState state,
      ) {
    return PublicTabBar(
      tabs: sections
          .map((tap) => (tap.sectionName ?? "").trim())
          .toList(),
      widgets: sections.map((tap) {
        // Check if this section has displayable data
        final bool hasData = _sectionHasData(tap);

        if (!hasData) {
          return EmptyWidget(
            iconUrl: Assets.svgsEmptySubjects,
            title: "no_dictionary_words".tr(),
            subtitle: "no_dictionary_words_description".tr(),
            customButtonLabel: "back_lesson".tr(),
            onCustomButtonTap: (){
              context.pop(true);
            },
          );
        }

        switch (tap.sectionDrawType) {
          case 'horizontal_table':
            return HorizontalTableWidget(dictionaryDataModel: tap);
          case 'vertical_table':
            return DefinitionsWidget(dictionaryDataModel: tap);
          case 'grid_table':
            return GridTableWidget(dictionaryDataModel: tap);
          case 'listening':
          case 'listening_reading':
            return AudioSubtitleScreen(
              listeningModels:
                  tap.listening == null ? const [] : [tap.listening!],
            );
          default:
            return EmptyWidget(
              iconUrl: Assets.svgsEmptySubjects,
              title: "no_dictionary_words".tr(),
              subtitle: "no_dictionary_words_description".tr(),
              customButtonLabel: "back_lesson".tr(),
              onCustomButtonTap: (){
                context.pop(true);
              },
            );
        }
      }).toList(),
    );
  }
  bool _sectionHasData(DictionaryDataModel tap) {
    switch (tap.sectionDrawType) {
      case 'grid_table':
        debugPrint('🔍 grid_table [${tap.sectionName}] gridDataList: ${tap.gridDataList?.length}');
        return tap.gridDataList != null && tap.gridDataList!.isNotEmpty;
      case 'vertical_table':
      case 'horizontal_table':
        return tap.assignedWordsList != null && tap.assignedWordsList!.isNotEmpty;
      case 'listening':
      case 'listening_reading':
        return tap.listening != null;
      default:
        return false;
    }
  }
}
