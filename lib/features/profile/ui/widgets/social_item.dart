import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

// First, create model classes for your JSON data
class SocialPlatform {
  final String name;
  final List<SocialPage> pages;

  SocialPlatform({required this.name, required this.pages});

  factory SocialPlatform.fromJson(Map<String, dynamic> json) {
    return SocialPlatform(
      name: json['name'],

      pages: (json['pages'] as List)
          .map((pageJson) => SocialPage.fromJson(pageJson))
          .toList(),
    );
  }
}

class SocialPage {
  final String link;
  final String name;
  final String subtitle;

  SocialPage( {required this.link, required this.name,required this.subtitle});

  factory SocialPage.fromJson(Map<String, dynamic> json) {
    return SocialPage(
      link: json['link'],
      name: json['name'],
      subtitle: json['platform'],
    );
  }
}

class SocialItem extends StatelessWidget {
  final String platformName;
  final List<SocialPage> pages;

  const SocialItem({
    super.key,
    required this.platformName,
    required this.pages,
  });


  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        initialChildSize: 0.4,
        minChildSize: 0.3,
        maxChildSize: 0.5,
        expand: false,
        builder: (context, scrollController) {
          return Padding(
            padding: EdgeInsets.all(edge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    PressScale(
                      onTap: () {
                        context.pop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        padding: EdgeInsets.all(edge / 2),
                        child: SvgPicture.asset(
                          Assets.svgsCloseIcon,
                          colorFilter:
                          ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: edge / 2,
                    ),
                    TitleText(
                      text: platformName.tr(),
                      fontSize: 20,
                      color: mainBlueColor,
                    ),
                  ],
                ),
                SizedBox(
                  height: edge * 0.8,
                ),
                // Generate containers dynamically based on pages
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    itemCount: pages.length,
                    separatorBuilder: (context, index) => SizedBox(height: edge * 0.4),
                    itemBuilder: (context, index) {
                      final page = pages[index];
                      return PressScale(
                        onTap: () => _launchUrl(page.link),
                        child: Container(
                          padding: EdgeInsets.all(edge * 0.4),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                               index==0?Assets.imagesElMoasser: Assets.imagesElEmthan,
                                height: 72,
                                width: 72,
                              ),
                              SizedBox(
                                width: edge * 0.8,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TitleText(
                                      text: page.name,
                                      fontSize: 16,
                                      color: blue800,
                                    ),
                                    SubTitleText(
                                      text: page.subtitle,
                                      fontSize: 16,
                                      color: blue800,
                                    )
                                  ],
                                ),
                              ),
                              Transform.rotate(
                                angle: !(context.locale.languageCode=="ar") ? 3.14 : 0,
                                child: SvgPicture.asset(
                                  Assets.svgsArrowLeft,
                                  colorFilter:
                                  ColorFilter.mode(blue800, BlendMode.srcIn),
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        });
  }
}