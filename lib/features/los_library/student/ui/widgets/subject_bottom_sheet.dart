import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/drag_handle.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../core/theming/widgets/title_text.dart';
import '../../../../subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Bottom sheet that lets the user pick a subject from [subjectList].
/// Pops the selected [SubjectModel] (or null if dismissed).
class SubjectBottomSheet extends StatelessWidget {
  final List<SubjectModel> subjectList;

  const SubjectBottomSheet({super.key, required this.subjectList});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.4,
      minChildSize: 0.3,
      maxChildSize: 0.7,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: edge * 0.2),
              const DragHandle(),
              SizedBox(height: edge * 0.6),
              TitleText(text: "subject".tr(), color: mainBlueColor),
              SizedBox(height: edge * 0.6),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: subjectList.length,
                  separatorBuilder: (context, index) => SizedBox(height: edge * 0.4),
                  itemBuilder: (context, index) {
                    final subject = subjectList[index];
                    return PressScale(
                      onTap: () {
                        Navigator.pop(context, subject);
                      },
                      child: Container(
                        padding: EdgeInsets.all(edge * 0.8),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        child: Row(children: [SubTitleText(text: subject.name ?? "")]),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: edge * 0.4),
            ],
          ),
        );
      },
    );
  }
}
