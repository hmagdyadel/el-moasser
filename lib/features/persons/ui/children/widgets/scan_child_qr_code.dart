import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/data_confirmation_dialog_box.dart';
import '../../../../login/data/models/login_response.dart';
import '../../../logic/persons_cubit.dart';
import '../../../logic/persons_state.dart';

/// Opens the camera, then turns a scanned child QR code into a link request.
///
/// The QR twin of the phone-number field in `AddNewChildChoices`: both end at
/// the same confirmation sheet and the same `sendAddRequest`.
///
/// Takes the navigator rather than a [BuildContext] because every caller so far
/// closes its own sheet before starting the scan, which leaves the context that
/// launched the flow unmounted for the rest of it.
///
/// Runs on its own [PersonsCubit] instead of the app-wide one. The parent home
/// children list listens to that shared instance and answers `successSearch`
/// with a confirmation sheet of its own, so sharing it would raise two sheets
/// while the home tab is up — and go nowhere at all on the other tabs, which
/// build no listener, since the landing screen builds one tab at a time.
Future<void> scanChildQrCode(NavigatorState navigator) async {
  final scanned = await navigator.pushNamed(
    Routes.barcodeScannerView,
    arguments: "scan_qr_barcode_hint_child".tr(),
  );

  // Backing out of the camera pops nothing, and an unreadable code is not worth
  // a lookup.
  final searchKey = scanned is String ? scanned.trim() : '';
  if (searchKey.isEmpty) return;

  final cubit = getIt<PersonsCubit>();
  try {
    final found = await _whileLoading(navigator, () {
      return _settled(cubit, () => cubit.searchForPerson(searchKey: searchKey));
    });

    // The navigator goes down if the session ends mid-scan, e.g. a forced
    // logout landing on the login screen.
    if (!navigator.mounted) return;

    final person = found.whenOrNull(successSearch: (data) => data as UserDataModel?);
    if (person?.id == null) {
      navigator.context.showErrorToast(
        found.whenOrNull(error: (error) => error.errorMessage) ??
            "no_person_found_with_entered_data".tr(),
      );
      return;
    }

    final confirmed = await showModalBottomSheet<bool>(
      context: navigator.context,
      isScrollControlled: true,
      isDismissible: false,
      builder: (_) => DataConfirmationDialogBox(
        person: person!,
        isParent: false,
        // The sheet only collects the decision here; the request goes out after
        // it closes, so it has no in-flight state of its own to show.
        isLoading: false,
      ),
    );
    if (confirmed != true) return;

    final sent = await _whileLoading(navigator, () {
      return _settled(cubit, () => cubit.sendAddRequest(person!.id!));
    });

    if (!navigator.mounted) return;

    sent.whenOrNull(
      successAddRequest: (message) => navigator.context.showSuccessToast(message as String? ?? ""),
      error: (error) => navigator.context.showErrorToast(error.errorMessage ?? ""),
    );
  } finally {
    await cubit.close();
  }
}

/// Runs [request] and waits for the state it settles on.
///
/// The cubit reports through states rather than return values, so the listener
/// is attached before the call goes out: `loading` is emitted synchronously and
/// would otherwise be the state we waited on.
Future<PersonsState> _settled(PersonsCubit cubit, void Function() request) {
  final settled = cubit.stream.firstWhere((state) => state is! Loading);
  request();
  return settled;
}

/// Holds a blocking spinner over the app for the length of [action].
///
/// Nothing else can open above it while it is up — the flow that calls this is
/// waiting on [action] — so popping the top route is always popping this one.
Future<T> _whileLoading<T>(NavigatorState navigator, Future<T> Function() action) async {
  showDialog(
    context: navigator.context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: Center(child: CircularProgressIndicator(color: mainBlueColor)),
    ),
  );
  try {
    return await action();
  } finally {
    navigator.pop();
  }
}
