# Biometric Logout UI Enhancement

Enhance the logout bottom sheet by adding a password input field and a biometric authentication button (Face ID or Fingerprint) next to it.

## Proposed Changes

### Core UI Component

#### [go_button.dart](file:///C:/flutter projects/elmoasser-app/lib/core/theming/widgets/go_button.dart)

- Update `GoButton` to support "image-only" mode by handling empty `titleKey` correctly.
- Add a factory constructor `GoButton.imageOnly` for better developer experience.

```dart
  factory GoButton.imageOnly({
    required Function? fun,
    required Widget image,
    double? w,
    double? hi,
    Color? btColor,
    bool loading = false,
    bool enable = true,
  }) {
    return GoButton(
      fun: fun,
      titleKey: "",
      w: w,
      hi: hi,
      btColor: btColor,
      loading: loading,
      enable: enable,
      icon: image,
    );
  }
```

### Profile Feature Component

#### [logout_dialog.dart](file:///C:/flutter projects/elmoasser-app/lib/features/profile/ui/widgets/logout_dialog.dart)

- Convert `_LogoutBottomSheet` from `StatelessWidget` to `StatefulWidget`.
- Add a `TextEditingController` for the password field.
- Implement the UI:
    - Add an `InputText` for the password.
    - Place a `GoButton.imageOnly` next to the password field using a `Row`.
    - The button will display `Assets.svgsFaceId` or `Assets.svgsFingerprint`.
- Wrap the content in `Padding` with `viewInsets.bottom` to handle the keyboard.
- Set `isScrollControlled: true` in `showLogoutBottomSheet` to allow the keyboard to push the sheet up.

---

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure no errors.

### Manual Verification
1.  Open the App.
2.  Navigate to Profile -> Menu.
3.  Tap "Logout".
4.  Verify the bottom sheet now includes a password input field.
5.  Verify a biometric button (Face ID/Fingerprint) is visible next to the input.
6.  Verify the "Exit" and "Back" buttons are still present and functioning.
7.  Verify the keyboard correctly pushes the bottom sheet up when the password field is focused.
