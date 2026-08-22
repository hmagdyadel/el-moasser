# 🛠️ Build & Run Commands – El Moasser App

> Every `flutter run` / `flutter build` **must** pass the API keys.
> Copy-paste the block you need.

---

## ⚠️ Read This First

**Every command below must include:**

```
--dart-define-from-file=build_keys.json
```

Without it the chat + video API keys compile in **empty**, and the app fails at
runtime with `401`s instead of an obvious error. Debug builds print a warning
naming the missing keys (see `lib/shared_main.dart`).

| | |
|---|---|
| **Flavors** | `dev` · `staging` · `prod` |
| **Keys file** | `build_keys.json` (repo root, **gitignored**) |
| **Signing (Android)** | `android/key.properties` |

---

## 📦 One-Time Setup

```bash
cp build_keys.example.json build_keys.json
# then paste the real key values into build_keys.json
```

> 🔴 **Never commit `build_keys.json`.**

---

## 🤖 Android

### ▶️ Run (debug)

```bash
# dev
flutter run -t lib/flavors/main_dev.dart \
  --flavor dev \
  --dart-define-from-file=build_keys.json

# staging
flutter run -t lib/flavors/main_staging.dart \
  --flavor staging \
  --dart-define-from-file=build_keys.json

# prod
flutter run -t lib/flavors/main_prod.dart \
  --flavor prod \
  --dart-define-from-file=build_keys.json
```

### 📦 Build APK (release)

```bash
# dev
flutter build apk --release \
  -t lib/flavors/main_dev.dart --flavor dev \
  --dart-define-from-file=build_keys.json

# staging
flutter build apk --release \
  -t lib/flavors/main_staging.dart --flavor staging \
  --dart-define-from-file=build_keys.json

# prod
flutter build apk --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json
```

📂 **Output:** `build/app/outputs/flutter-apk/app-<flavor>-release.apk`

### 🔒 Build APK — prod + obfuscated *(recommended for release)*

```bash
flutter build apk --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json \
  --obfuscate \
  --split-debug-info=build/symbols/prod
```

> ⚠️ **Keep `build/symbols/prod/`.** Without it you cannot decode a production
> crash stack trace.
>
> ℹ️ This obfuscates Dart **code**, not **data** — the API key strings are still
> recoverable from the binary with `strings`.

### 🏪 Build App Bundle (Play Store)

```bash
flutter build appbundle --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json \
  --obfuscate \
  --split-debug-info=build/symbols/prod
```

📂 **Output:** `build/app/outputs/bundle/prodRelease/app-prod-release.aab`

---

## 🍎 iOS

**Xcode schemes:** `dev` · `staging` · `prod`
**Build configs:** `Debug-<flavor>` / `Profile-<flavor>` / `Release-<flavor>`

### ▶️ Run (debug)

```bash
# dev
flutter run -t lib/flavors/main_dev.dart \
  --flavor dev \
  --dart-define-from-file=build_keys.json

# staging
flutter run -t lib/flavors/main_staging.dart \
  --flavor staging \
  --dart-define-from-file=build_keys.json

# prod
flutter run -t lib/flavors/main_prod.dart \
  --flavor prod \
  --dart-define-from-file=build_keys.json
```

### 📦 Build (release `.app`)

```bash
flutter build ios --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json \
  --obfuscate \
  --split-debug-info=build/symbols/ios-prod
```

> 💡 Add `--no-codesign` on CI runners without signing certificates.

### ✅ Build IPA → TestFlight *(recommended)*

```bash
flutter build ipa --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json \
  --obfuscate \
  --split-debug-info=build/symbols/ios-prod
```

📂 **Output:** `build/ios/ipa/*.ipa`

Upload via **Xcode Organizer**, or:

```bash
xcrun altool --upload-app -f build/ios/ipa/*.ipa \
  -u <apple-id> -p <app-specific-password>
```

> ✅ **Prefer this path.** No Xcode UI involved, so it cannot pick up the wrong
> flavor.

---

## 🗄️ Archiving from Xcode

### How the keys reach the archive

Xcode does **not** read `build_keys.json` and does **not** accept
`--dart-define`. It reads the keys from:

```
ios/Flutter/Generated.xcconfig
```

There they live inside `DART_DEFINES` as comma-separated **base64** `KEY=value`
entries, alongside `FLUTTER_TARGET` and `FLAVOR`.

> 🔴 **`Generated.xcconfig` is written by the Flutter CLI, never by Xcode.**
> It caches whatever your last `flutter build` / `flutter run` used, and Xcode
> just consumes it. If the last thing you ran was a **staging** build, hitting
> Archive ships a **staging** app — wrong target, wrong backend URL — no matter
> which scheme you select.

### Steps

**1. Prime the config from the CLI** — run the block for the flavor you intend
to archive:

```bash
# dev
flutter build ios --release \
  -t lib/flavors/main_dev.dart --flavor dev \
  --dart-define-from-file=build_keys.json

# staging
flutter build ios --release \
  -t lib/flavors/main_staging.dart --flavor staging \
  --dart-define-from-file=build_keys.json

# prod
flutter build ios --release \
  -t lib/flavors/main_prod.dart --flavor prod \
  --dart-define-from-file=build_keys.json
```

> 💡 Add `--obfuscate --split-debug-info=build/symbols/ios-<flavor>` for a
> store-bound `prod` archive, and keep the symbols directory.

**2. Verify before archiving** — must print the flavor you just primed:

```bash
grep -E "FLUTTER_TARGET|^FLAVOR" ios/Flutter/Generated.xcconfig
```

| Archiving | `FLUTTER_TARGET` must end with | `FLAVOR` must be |
|---|---|---|
| dev | `main_dev.dart` | `dev` |
| staging | `main_staging.dart` | `staging` |
| prod | `main_prod.dart` | `prod` |

Confirm all three keys are present with non-empty values:

```bash
grep DART_DEFINES ios/Flutter/Generated.xcconfig \
  | sed 's/DART_DEFINES=//' | tr ',' '\n' \
  | while read -r l; do echo "$l" | base64 -d 2>/dev/null; echo; done \
  | grep KEY
```

> If either check is wrong, **re-run step 1**. Archiving anyway ships the wrong
> flavor or empty keys.

**3. Archive in Xcode**

Select the scheme matching the flavor you primed in step 1 — **never `Runner`**,
which has no flavor and will not match `Generated.xcconfig`:

| Flavor | Xcode scheme | Build config |
|---|---|---|
| dev | `dev` | `Release-dev` |
| staging | `staging` | `Release-staging` |
| prod | `prod` | `Release-prod` |

→ **Product → Destination → Any iOS Device (arm64)**
→ **Product → Archive** → **Distribute App**

> ⚠️ The scheme and step 1 must name the **same** flavor. Xcode does not
> cross-check them: picking `staging` here after priming `prod` produces an
> archive that is signed as staging but runs the prod target.

> 🔴 **Never commit `ios/Flutter/Generated.xcconfig`** — it contains all three
> API keys in base64, trivially reversible with `base64 -d`. Already gitignored
> via `ios/.gitignore`; keep it that way.

---

## 🔁 CI

Write `build_keys.json` from the runner's secret store at the start of the job:

```bash
echo "$BUILD_KEYS_JSON" > build_keys.json
```

Or pass the keys individually:

```bash
--dart-define=X_API_KEY_CHAT="$X_API_KEY_CHAT" \
--dart-define=X_SERVICE_KEY_VIDEOS="$X_SERVICE_KEY_VIDEOS" \
--dart-define=X_API_KEY_VIDEOS="$X_API_KEY_VIDEOS"
```

---

## 🔐 Security Note

`--dart-define` does **not** hide these values from anyone inspecting the app
binary. It only keeps them out of the source tree and out of git.

**Any secret shipped in a client app is extractable.** Anything that must stay
genuinely private has to be enforced **server-side**.

See `lib/core/constants/api_keys.dart` for details.
