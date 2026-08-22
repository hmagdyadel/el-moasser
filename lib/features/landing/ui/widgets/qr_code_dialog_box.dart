import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/di/dependency_injection.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/features/deep_link/logic/deep_link_cubit.dart';
import 'package:el_moasser_app/features/deep_link/logic/deep_link_handler.dart';
import 'package:el_moasser_app/features/deep_link/logic/deep_link_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/input_text.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../subjects/logic/scan_subject_cubit.dart';
import '../../../subjects/logic/scan_subject_states.dart';
import '../../../subjects/ui/widgets/subject_warning_widget.dart';
import '../../../vision_detector_views/barcode_scanner_view.dart';

class QrCodeDialogBox extends StatefulWidget {
  const QrCodeDialogBox({super.key});

  @override
  State<QrCodeDialogBox> createState() => _QrCodeDialogBoxState();
}

class _QrCodeDialogBoxState extends State<QrCodeDialogBox> {
  String? writtenBarcode;

  /// Which control started the in-flight scan, so only that button shows the
  /// loader. Both stay disabled meanwhile — two concurrent scans is never right.
  bool? _lastPressedIsScan;

  /// The QR code scanned for the parent deep-link flow, kept so the web-view
  /// fallback can rebuild the original link.
  String? _deepLinkCode;

  /// Handles the outcome of [ScanSubjectCubit] here rather than in the screen
  /// behind the sheet. This dialog is opened from ~10 places (teacher home,
  /// library, profile, courses, student home…) and only the student home used
  /// to carry a listener — everywhere else "apply" fired the request into the
  /// void, so the button looked dead.
  void _onScanState(BuildContext context, ScanSubjectStates state) {
    state.whenOrNull(
      success: (_) {
        context.showSuccessToast('added_successfully'.tr());
        context.pop(writtenBarcode);
      },
      error: (error) {
        // 409 means the subject is already owned; the warning widget offers to
        // re-add it with forceAdd = 1.
        if (error.status == 409 && error.errorMessage != null) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => Dialog(
              backgroundColor: Colors.transparent,
              child: SubjectWarningWidget(code: error.errorMessage!),
            ),
          );
        } else {
          context.showErrorToast(error.errorMessage ?? "");
        }
      },
    );
  }

  /// Shared state listener — interprets every [DeepLinkState] through
  /// [DeepLinkHandler.resultOf] so the in-app QR button resolves exactly like
  /// the OS camera scan, then applies this sheet's own policy: it sits on top
  /// of a real screen, so it pops on success and toasts on failure instead of
  /// navigating anywhere.
  Future<void> _onDeepLinkState(BuildContext context, DeepLinkState state) async {
    // initial / loading carry no outcome to act on yet.
    if (state is! Success && state is! Empty && state is! Error) return;

    final result = DeepLinkHandler.resultOf(state, _deepLinkCode);

    switch (result) {
      case DeepLinkLearningObject(:final learningObject):
        await DeepLinkHandler.openLearningObjectHelper(context, learningObject);
        if (context.mounted) context.pop();


      case DeepLinkWeb(:final url):
        await DeepLinkHandler.openInWebView(context, url);
        if (context.mounted) context.pop();

      case DeepLinkInvalidCode():
        context.showErrorToast("invalid_qr_code".tr());

      case DeepLinkFailure(:final message):
        context.showErrorToast(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocConsumer<ScanSubjectCubit, ScanSubjectStates>(
      listener: _onScanState,
      builder: (context, scanState) {
        final isScanning = scanState.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return Padding(
      padding: EdgeInsets.only(left: edge, right: edge, top: 5, bottom: bottomInset + edge),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DragHandle(),

            SizedBox(height: edge ),

            Container(
              padding: .all(edge),
              decoration: BoxDecoration(
                color: blue50,
                borderRadius: .circular(radiusInput)
              ),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  TitleText(text: "scan_barcode_title".tr(), color: mainBlueColor,fontSize: 16),

                  SizedBox(height: edge * 0.5),

                  SubTitleText(text: "open_subject_freely_hint".tr(), align: TextAlign.start),

                  SizedBox(height: edge /2),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(radiusInput),
                    child: Lottie.asset(Assets.lottieScanBarcode, fit: BoxFit.cover,),
                  ),

                  SizedBox(height: edge * 1.2),

                  GoButton(
                    fun: () async {
                      if (isScanning) return;
                      final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const BarcodeScannerView()));

                      if (!context.mounted||result==null) return;

                      // No pop here: the sheet closes from the success branch of
                      // [_onScanState]. Popping straight away used to hide the
                      // outcome, and would now collide with that pop.
                      writtenBarcode = result;
                      setState(() => _lastPressedIsScan = true);
                      context.read<ScanSubjectCubit>().addScannedSubject(result,0);
                    },
                    titleKey: "scan_barcode".tr(),
                    loading: isScanning && _lastPressedIsScan == true,
                    enable: !isScanning,
                  ),

                  SizedBox(height: edge * 0.4),

                  Row(
                    children: [
                      Expanded(child: Divider(thickness: 1, color: blue300)),
                      SizedBox(width: edge / 5),
                      SubTitleText(text: "or".tr()),
                      SizedBox(width: edge / 5),
                      Expanded(child: Divider(thickness: 1, color: blue300)),
                    ],
                  ),

                  SizedBox(height: edge * 0.5),

                  SubTitleText(text: "enter_barcode".tr(), align: TextAlign.start),

                  SizedBox(height: edge * 0.7),

                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: InputText(
                          hint: "enter_barcode_hint".tr(),
                          keyboardType:TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          onChanged: (v) {
                            writtenBarcode = v;
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: GoButton(
                          fun: () {
                            if (isScanning) return;
                            if (writtenBarcode?.isNotEmpty ?? false) {
                              setState(() => _lastPressedIsScan = false);
                              context.read<ScanSubjectCubit>().addScannedSubject(writtenBarcode!,0);
                            }
                            else{
                              context.showErrorToast("enter_barcode".tr());
                            }
                          },
                          titleKey: "apply".tr(),
                          btColor: secBlueColor,
                          loading: isScanning && _lastPressedIsScan == false,
                          enable: !isScanning,
                          textColor: mainBlueColor,
                          hi: 50,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: edge/2),
            BlocProvider(
              create: (_) => getIt<DeepLinkCubit>(),
              child: BlocConsumer<DeepLinkCubit, DeepLinkState>(
                listener: _onDeepLinkState,
                builder: (context, deepLinkState) {
                  final isDeepLinkLoading = deepLinkState is Loading;
                  return InkWell(
                    onTap: () async {
                      if (isScanning || isDeepLinkLoading) return;
                      final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const BarcodeScannerView()));
                      if (!context.mounted || result == null) return;

                      // Resolve through the shared handler so the in-app button
                      // behaves exactly like the OS camera scan.
                      final code = DeepLinkHandler.resolve(context, result);
                      if (code == null) {
                        context.showErrorToast("invalid_qr_code".tr());
                        return;
                      }
                      _deepLinkCode = code;
                    },
                    child: Container(
                      padding: .all(edge),
                      decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: .circular(radiusInput)
                      ),
                      child: Row(
                        crossAxisAlignment: .center,
                        mainAxisAlignment: .center,
                        children: [
                          SvgPicture.asset(Assets.svgsQrIcon),
                          SizedBox(width: edge * 0.5),
                          Expanded(child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              TitleText(text: "scan_qr_parent_hint".tr(), color: mainBlueColor,fontSize: 16,),
                              SubTitleText(text: "scan_qr_parent_line".tr(), align: TextAlign.start),
                            ],
                          ),),

                          Transform.rotate(
                            angle: !(context.locale.languageCode == "ar") ? 3.14 : 0,
                            child: SvgPicture.asset(Assets.svgsGoArrow,colorFilter: .mode(mainBlueColor, .srcIn),),
                          ),

                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: edge),
          ],
            ),
          ),
        );
      },
    );
  }
}