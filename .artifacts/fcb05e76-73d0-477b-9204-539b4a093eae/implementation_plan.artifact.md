# Clipboard & Logging Security Best Practices

Enhance app security by preventing sensitive data (passwords, tokens) from being copied to the clipboard and stripping logs in release builds.

## Proposed Changes

### Core UI Components

#### [MODIFY] [input_text.dart](file:///C:/flutter projects/elmoasser-app/lib/core/theming/widgets/input_text.dart)
Update the `InputText` widget to disable interactive selection when `isPassword` or `obscureText` is true. This prevents users from copying passwords to the clipboard.

### App Initialization

#### [MODIFY] [shared_main.dart](file:///C:/flutter projects/elmoasser-app/lib/shared_main.dart)
Override `debugPrint` in release mode to ensure no logs are printed in production builds.

## Verification Plan

### Manual Verification
1.  **Clipboard Check**:
    *   Navigate to the password field (e.g., in `PasswordVerifyScreen`).
    *   Try to long-press or select the text. Selection should be disabled, and no "Copy" menu should appear.
2.  **Logging Check**:
    *   Run the app in debug mode; verify that logs are visible in the console.
    *   Build and run the app in release mode; verify that no logs are printed to the console/logcat.
