import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/features/technical_support_and_complaints/ui/widgets/technical_support_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/search_input.dart';
import '../../../generated/assets.dart';
import '../data/models/faqs_response.dart';
import '../logic/technical_support_and_complaints_cubit.dart';
import '../logic/technical_support_and_complaints_state.dart';

// Your FAQ data model
class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});
}

class TechnicalSupportAndComplaintsScreen extends StatefulWidget {
  const TechnicalSupportAndComplaintsScreen({super.key});

  @override
  State<TechnicalSupportAndComplaintsScreen> createState() =>
      _TechnicalSupportAndComplaintsScreenState();
}

class _TechnicalSupportAndComplaintsScreenState
    extends State<TechnicalSupportAndComplaintsScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<TechnicalSupportAndComplaintsCubit>().getFaqs();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.trim());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  String _normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '');
  }

  List<FaqItem> _toFaqItems(List<FaqsResponse> faqs, String languageCode) {
    final normalizedQuery = _normalizeArabic(_searchQuery.toLowerCase());
    return faqs
        .map(
          (f) => FaqItem(
            question: f.question(languageCode),
            answer: f.answer(languageCode),
          ),
        )
        .where((item) {
          if (normalizedQuery.isEmpty) return true;
          return _normalizeArabic(
                item.question.toLowerCase(),
              ).contains(normalizedQuery) ||
              _normalizeArabic(
                item.answer.toLowerCase(),
              ).contains(normalizedQuery);
        })
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;

    return Scaffold(
      appBar: InnerAppBar(
        centerTitle: false,
        backGroundColor: whiteColor,
        backBt: true,
        title: "technical_support_and_complaints".tr(),
      ),
      body:
          BlocBuilder<
            TechnicalSupportAndComplaintsCubit,
            TechnicalSupportAndComplaintsState
          >(
            builder: (context, state) {
              return state.when(
                initial: () => const SizedBox.shrink(),
                loading: () => const Center(child: CircularProgressIndicator()),
                emptyInput: () => EmptyWidget(
                  iconUrl:  Assets.svgsNoSearchResult,
                  title: "no_faqs_title".tr(),
                  subtitle: "no_faqs_subtitle".tr(),
                  haveButton: false,
                ),
                error: (message) => Center(child: Text(message)),
                success: (faqs) {
                  final items = _toFaqItems(faqs, languageCode);
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: edge * 0.5),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: edge),
                          child: SearchInput(
                            hint: "search_help_topic".tr(),
                            controller: _searchController,
                            focusNode: _searchFocusNode,
                          ),
                        ),
                        Divider(color: blue100),
                        TechnicalSupportList(
                          items: items,
                          searchQuery: _searchQuery,
                          normalizeArabic: _normalizeArabic,
                          onClearSearch: () {
                            _searchController.clear();
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
    );
  }
}
