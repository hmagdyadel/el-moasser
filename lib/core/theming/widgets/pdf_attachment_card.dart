import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/extensions.dart';
import '../../routing/routes.dart';
import '../../../generated/assets.dart';
import '../managers/color_manager.dart';
import 'subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

/// Assignments and their solutions can be uploaded as a PDF as well as an
/// image. Feeding one to an image widget only ever fails and falls back to a
/// placeholder, so every attachment surface has to tell the two apart first.
bool isPdfAttachment(String? attachmentUrl) {
  final url = attachmentUrl?.trim() ?? '';
  if (url.isEmpty) return false;
  // Match on the path so a signed URL's query string can't hide the suffix.
  final path = Uri.tryParse(url)?.path ?? url;
  return path.toLowerCase().endsWith('.pdf');
}

String attachmentFileName(String attachmentUrl) {
  final segments = Uri.tryParse(attachmentUrl)?.pathSegments.where((s) => s.isNotEmpty).toList() ?? const [];
  if (segments.isEmpty) return attachmentUrl;
  return Uri.decodeComponent(segments.last);
}

/// Tappable row standing in for a PDF attachment, opening the real document in
/// the app's PDF viewer.
class PdfAttachmentCard extends StatelessWidget {
  const PdfAttachmentCard({super.key, required this.url, this.backgroundColor});

  final String url;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final fileName = attachmentFileName(url);

    return PressScale(
      onTap: () {
        // pdfViewerScreen unpacks a map; passing a bare model makes the
        // router's `arguments as Map` cast throw.
        context.pushNamed(
          Routes.pdfViewerScreen,
          arguments: {
            'learningObject': LearningObjectModel(mediaFile: url, name: fileName),
            'isRTL': context.locale.languageCode == 'ar',
          },
        );
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.6),
        decoration: BoxDecoration(
          color: backgroundColor ?? blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          children: [
            SvgPicture.asset(Assets.svgsPdf, width: 30, height: 30),
            SizedBox(width: edge * 0.5),
            Expanded(
              child: SubTitleText(
                text: fileName,
                color: blue800,
                fontSize: 14,
                align: TextAlign.start,
                maxLines: 2,
                textOverflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.open_in_new, size: 18, color: blue600),
          ],
        ),
      ),
    );
  }
}
