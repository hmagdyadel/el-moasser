import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../../generated/assets.dart';
import '../../profile/ui/widgets/social_item.dart';
import '../data/models/contact_us_response.dart' hide SocialPage;
import '../logic/contact_us_cubit.dart';
import '../logic/contact_us_state.dart';
import 'widgets/contact_card.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  void initState() {
    context.read<ContactUsCubit>().getContactUs();
    super.initState();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _launchEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch email');
    }
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch phone');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(
        centerTitle: false,
        backGroundColor: whiteColor,
        backBt: true,
        title: "contact_us".tr(),
      ),
      body: BlocBuilder<ContactUsCubit, ContactUsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const Center(child: CircularProgressIndicator()),
            emptyInput: () => const SizedBox.shrink(),
            success: (contactUsResponse) =>
                _buildContent(context, contactUsResponse),
            error: (message) => Center(child: Text(message)),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, ContactUsResponse data) {
    final socialPlatforms = data.socialData ?? [];

    return Padding(
      padding: EdgeInsets.all(edge),
      child: Column(
        children: [
          if (data.location != null && data.location!.isNotEmpty)
            ContactCard(
              icon: Assets.svgsContactLocation,
              title: "contact_location".tr(),
              subtitle:"location".tr(),
              onTap: () => _launchUrl(data.location!),
            ),
          SizedBox(height: edge * 0.4),
          if (data.email != null && data.email!.isNotEmpty)
            ContactCard(
              icon: Assets.svgsContactEmail,
              title: "email".tr(),
              subtitle: data.email??"",
              onTap: () => _launchEmail(data.email!),
            ),
          SizedBox(height: edge * 0.4),
          if (data.phone != null && data.phone!.isNotEmpty)
            ContactCard(
              icon: Assets.svgsContactPhone,
              title: "hot_line".tr(),
              title2: "hot_line_hint".tr(),
              isPhone: true,
              subtitle: data.phone??"",
              onTap: () => _launchPhone(data.phone!),
            ),
          SizedBox(height: edge * 1.7),
          if (socialPlatforms.isNotEmpty) ...[
            TitleText(
              text: "follow_us_on_social_media".tr(),
              color: blue700,
              fontSize: 16,
            ),
            SizedBox(height: edge * 0.7),
            Row(
              spacing: edge * 0.8,
              mainAxisAlignment: MainAxisAlignment.center,
              children: socialPlatforms.map((platform) {
                return PressScale(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (context) => SocialItem(
                        platformName: platform.name ?? '',
                        pages: platform.pages
                            ?.map((p) => SocialPage(
                          link: p.link ?? '',
                          name: p.name ?? '',
                          subtitle: p.platform ?? '',
                        ))
                            .toList() ??
                            [],
                      ),
                    );
                  },
                  child: SvgPicture.asset(
                    _getPlatformIcon(platform.name ?? ''),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

String _getPlatformIcon(String platformName) {
  switch (platformName.toLowerCase()) {
    case 'facebook':
      return Assets.svgsFacebook;
    case 'telegram':
      return Assets.svgsTelegram;
    case 'whatsapp':
      return Assets.svgsWhatsapp;
    case 'tiktok':
      return Assets.svgsTiktok;
    case 'instagram':
      return Assets.svgsInstgram;
    default:
      return Assets.svgsFacebook;
  }
}