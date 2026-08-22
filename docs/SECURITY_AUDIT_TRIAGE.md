# Security Audit Triage — MobSF Report (2 Aug 2026)

> Triage of the MobSF static analysis report for `app-prod-release.apk` (v2.0.0, `eg.com.gps.app`),
> verified line-by-line against the actual source tree. Each finding is classified **FIX** or **SKIP**
> with the evidence that decided it.
>
> **Reported score:** 54/100 (Grade B, MEDIUM risk) — see [Note on the score](#note-on-the-score) before
> treating that number as a target.

---

## Table of Contents

1. [Summary](#summary)
2. [Issues to Fix](#issues-to-fix)
3. [Issues to Skip](#issues-to-skip)
4. [Already Handled](#already-handled)
5. [Corrections to the Report](#corrections-to-the-report)
6. [Note on the Score](#note-on-the-score)

---

## Summary

| # | Issue | Report severity | Verdict | Effort | Owner |
|---|---|---|---|---|---|
| 1 | Cleartext (HTTP) traffic enabled | HIGH | **FIX** | Low | Android |
| 2 | No SSL certificate pinning on our API | *(reported as SECURE — wrong)* | **FIX / DECIDE** | Medium | Flutter |
| 3 | Video streaming keys grant access without a user token | *(not in report)* | **FIX** | Medium | Backend + Flutter |
| 4 | CBC/PKCS5 encryption in `c8/x.java` | HIGH | **INVESTIGATE → likely SKIP** | Low | Android |
| 5 | minSdk = 26 | MEDIUM | **DECIDE** (product call) | Low | Product + Eng |
| 6 | Temp file cleanup after camera/scanner | LOW | **FIX** (small) | Low | Flutter |
| 7 | Release logging / clipboard on secret fields | INFO | **FIX** (small) | Low | Flutter |
| 8 | Raw SQL / SQL injection | MEDIUM | **SKIP** | — | — |
| 9 | Weak hashes (MD5 / SHA-1) | MEDIUM | **SKIP** | — | — |
| 10 | Insecure RNG | MEDIUM | **SKIP** | — | — |
| 11 | External storage read/write | MEDIUM | **SKIP** (already handled) | — | — |
| 12 | Hardcoded secrets | MEDIUM | **SKIP** (already handled) | — | — |
| 13 | Exported components | MEDIUM | **SKIP** | — | — |
| 14 | IP address disclosure (Huawei HMS) | LOW | **SKIP** (optional flavor work) | — | — |
| 15 | Root privilege request (`X8/a.java`) | LOW | **SKIP** | — | — |

**Bottom line:** 3 items genuinely matter (#1, #2, #3). Two of them are not what the report ranked
highest, and one of them the report does not mention at all.

---

## Issues to Fix

### 1. Cleartext traffic enabled — HIGH ✅ FIX

**Evidence:** [`android/app/src/main/AndroidManifest.xml:71`](../android/app/src/main/AndroidManifest.xml#L71)

```xml
android:usesCleartextTraffic="true"
```

**What the audit actually found.** The report recommends auditing every `http://` URL in the codebase.
That audit comes back **clean**:

| Location | What it is |
|---|---|
| `lib/flavors/main_staging.dart:7` | LAN dev URL — **commented out** |
| `lib/features/avatar_system/...`, `lib/features/chat_bot/...` | `xmlns="http://www.w3.org/2000/svg"` — XML namespaces, not network calls |

All three flavors already target HTTPS:

- `main_prod.dart` → `https://api.elmoasser.gps.com.eg/`
- `main_dev.dart` → `https://api.elmoasser.gps.com.eg/`
- `main_staging.dart` → `https://api.elmoasser.gps.com.eg/stg/`

So nothing in our own code needs cleartext.

**Why the report's fix is not quite right.** It suggests setting the attribute to `false`. That is
fragile: a plugin's manifest can re-declare `usesCleartextTraffic="true"` and win the manifest merge.
Use a network security config instead — the base config cannot be overridden by a merged manifest.

```xml
<!-- android/app/src/main/res/xml/network_security_config.xml -->
<network-security-config>
    <base-config cleartextTrafficPermitted="false" />
</network-security-config>
```

```xml
<application
    android:networkSecurityConfig="@xml/network_security_config"
    android:usesCleartextTraffic="false"
    tools:replace="android:usesCleartextTraffic"
    ... >
```

**⚠️ Blocker to check first.** The video/audio CDN is the one path that could break. We hit a staging
audio URL that did not resolve publicly on 2 Aug — confirm the media host is HTTPS **before** shipping
this, or playback dies in production.

---

### 2. No SSL certificate pinning on our API ✅ FIX / DECIDE

**This contradicts the report.** MobSF lists certificate pinning as an implemented positive finding
(MSTG-NETWORK-4). It is not implemented in this app.

**Evidence:** searching `lib/` for `badCertificateCallback`, `SecurityContext`, `CertificatePinning`,
and `sha256/` pin literals returns **zero matches**. [`dio_factory.dart`](../lib/core/networking/dio_factory.dart)
configures interceptors only — no `IOHttpClientAdapter`, no custom `HttpClient`, no pin validation.

MobSF almost certainly detected an OkHttp `CertificatePinner` inside a bundled SDK (Huawei HMS or
Facebook). That protects *their* traffic, not ours.

**Consequence.** The report tells us to "maintain a pin-rotation plan." There is nothing to rotate.
Our API traffic is protected by standard CA validation only, which a user-installed root CA defeats
on a rooted or MDM-managed device.

**Decision needed — pick one:**

- **Implement pinning** on the Dio client for `api.elmoasser.gps.com.eg`, pinning to the intermediate
  CA (not the leaf) and shipping a backup pin, so certificate renewal cannot brick the app.
- **Accept and document** the risk, and delete the false "pinning implemented" line from the report so
  it does not get re-reported as done.

Do not leave this ambiguous — the current report states the opposite of reality.

---

### 3. Video streaming keys grant access without a user token ✅ FIX (highest real risk)

**Not in the MobSF report.** Static APK analysis cannot see it. Already documented in-tree at
[`lib/core/constants/api_keys.dart:22-28`](../lib/core/constants/api_keys.dart#L22-L28):

> ⚠️ The video requests send *only* this key and `videoApiKey` — no user token — so possession of these
> two is sufficient to stream content. Once extracted from the binary they can be replayed from anywhere.

`--dart-define` keeps these values out of git, but they are compiled into the binary and recoverable
with `strings` on the APK. Anyone who extracts them can stream the entire content library from
anywhere, with no account.

**Fix (backend-led):** short-lived signed playback URLs minted per request by the backend, authorized
against the user's session token. A longer or rotated client key does not solve this.

This is a larger business risk than every HIGH finding in the MobSF report combined.

---

### 4. CBC/PKCS5 encryption — HIGH ⚠️ INVESTIGATE FIRST

**Do not write the migration code the report suggests.** It proposes building a `SecureCrypto`
AES-GCM class — for code we do not have.

**Evidence:**
- `pubspec.yaml` contains **no `encrypt` package**.
- No `AESMode`, no `Encrypter`, no AES usage anywhere in `lib/`.
- The flagged file `c8/x.java` is an R8-obfuscated class name — third-party SDK output, not our code.

**Action:** identify which SDK owns `c8/x.java` (unzip the APK, map it back via the R8 mapping file for
the prod release). Then either upgrade that SDK or document it as accepted third-party risk.
Writing first-party crypto here would add attack surface without touching the flagged code.

---

### 5. minSdk = 26 ⚖️ PRODUCT DECISION

**Evidence:** [`android/app/build.gradle:44`](../android/app/build.gradle#L44) — `minSdk 26`.

Android 8.0/8.1 no longer receive security updates. Raising to 29 is technically trivial; the question
is purely how many active Egyptian users are on Android 8–9.

**Action:** pull Play Console device stats. If the 8–9 cohort is material, keep 26 as a documented
business decision and revisit quarterly. This is a product call, not an engineering fix.

---

### 6. Temp file cleanup ✅ FIX (small)

Camera / image-picker / document-scanner flows leave temp files behind. Low risk, cheap to fix:

```dart
if (await capturedFile.exists()) await capturedFile.delete();
```

Plus a temp-directory sweep on logout. Worth doing as housekeeping alongside the other work.

---

### 7. Release logging & clipboard on secret fields ✅ FIX (small)

- Gate `debugPrint` behind `kDebugMode` so release builds do not log.
- Set `enableInteractiveSelection: false` on password / OTP fields to block copy.

---

## Issues to Skip

All of the following are flagged inside **obfuscated third-party classes**. `c8/x.java`, `Y0/n.java`,
`a9/d.java`, `X8/a.java` are R8 output names from bundled SDKs — none of them are ours.

### 8. Raw SQL / SQL injection (CWE-89) — SKIP

Searching `lib/` for `rawQuery`, `rawInsert`, `rawUpdate`, `rawDelete` returns **zero matches**. We do
not use sqflite directly. The flagged SQL belongs to a plugin's internal cache database.

### 9. Weak hashes MD5 / SHA-1 (CWE-327) — SKIP

No `md5` or `sha1` usage in `lib/`. Third-party only, and almost certainly cache-key hashing rather
than anything security-relevant. **Accepted risk.**

### 10. Insecure RNG (CWE-330) — SKIP

All seven `Random()` call sites are cosmetic:

| File | Use |
|---|---|
| `lib/core/theming/widgets/audio_player_widget.dart:39` | waveform bar heights |
| `lib/core/theming/widgets/audio_text.dart:197` | animation |
| `lib/core/theming/widgets/.../animated_star_cluster.dart:46,57` | star positions |
| `lib/features/video_player/ui/widgets/voice_only_widget.dart:28` | waveform bar heights |
| `lib/features/video_player/logic/video_player_cubit.dart:783` | animation |
| `lib/features/technical_support_and_complaints/ui/widgets/complaints.dart:22` | UI placeholder |

No tokens, keys, nonces, or IDs are generated from `Random()`. Replacing these with `Random.secure()`
would slow down animations for zero security benefit.

> 🐛 **Separate non-security bug:** [`complaints.dart:22`](../lib/features/technical_support_and_complaints/ui/widgets/complaints.dart#L22)
> uses `Random().nextInt(10) % 2 == 0` to decide whether to show the empty state. That is leftover mock
> code and should be ticketed independently of this audit.

### 11. External storage read/write (CWE-276) — SKIP (already handled)

Both permissions are already scoped in the manifest:

```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"
    android:maxSdkVersion="32" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
    android:maxSdkVersion="32" tools:replace="android:maxSdkVersion" />
```

They are no-ops from API 33 up. Nothing further to do unless minSdk moves (see #5).

### 12. Hardcoded secrets (CWE-312) — SKIP (already handled)

[`lib/core/constants/api_keys.dart`](../lib/core/constants/api_keys.dart) already uses
`String.fromEnvironment` with `--dart-define`, including a `missing` getter for a fail-fast startup
check. Runtime secrets go to `flutter_secure_storage` via
[`lib/core/helpers/storage_utilities.dart`](../lib/core/helpers/storage_utilities.dart), not
SharedPreferences.

The *residual* risk from these keys is tracked as issue **#3**, which is the part that actually needs
work.

### 13. Exported components — SKIP

1 exported Activity (`com.facebook.CustomTabActivity`) + 2 services + 4 receivers, all behind
system/signature-level permissions (`c2dm.SEND`, `BIND_JOB_SERVICE`, `DUMP`, GMS sign-in revocation).
Standard Firebase / WorkManager / GMS / Facebook Login SDK components. **Accepted risk.**

Optional 10-minute verification: confirm `CustomTabActivity`'s intent filter only accepts our registered
`fb<APP_ID>://` scheme in the merged manifest.

### 14. IP address disclosure — SKIP (optional)

Raw IPs are Huawei HMS HTTPDNS (`139.9.99.99`), which is also why MobSF flags a China/OFAC connection.
Isolating HMS to an AppGallery-only flavor is reasonable cleanup but is a build-config project, not a
security fix. **Defer.**

### 15. Root privilege request — SKIP

`X8/a.java` is the RootBeer *detection* library checking for `su`, which is the intended defensive
behavior. No code path in the app invokes `su`. **False positive.**

---

## Already Handled

Confirmed in source, no action needed:

- ✅ **Secrets via `--dart-define`** — `lib/core/constants/api_keys.dart`
- ✅ **Runtime secrets in secure storage** — `lib/core/helpers/storage_utilities.dart` (`FlutterSecureStorage`, Keychain `first_unlock` on iOS)
- ✅ **Storage permissions capped at API 32** — `AndroidManifest.xml:12-19`
- ✅ **`allowBackup="false"`** — `AndroidManifest.xml:68`
- ✅ **All flavor base URLs on HTTPS** — `lib/flavors/`
- ✅ **Root detection** via RootBeer
- ✅ **Native libraries hardened** — NX, PIE, stack canaries, stripped symbols
- ✅ **v2 APK signature scheme**, certificate valid 2025–2053

---

## Corrections to the Report

Three things in the MobSF report should not be carried forward as written:

1. **"SSL certificate pinning implemented"** — it is not. Detected in a bundled SDK, not our traffic.
   See issue #2.
2. **The AES-GCM migration section** writes a `SecureCrypto` class for code that does not exist in this
   codebase. See issue #4.
3. **The prioritized action plan** ranks CBC encryption #2 and raw SQL #3. Both are third-party. The
   actual #2 and #3 are cert pinning and video key exposure.

---

## Note on the Score

The report suggests targeting "above 70/100" after remediation. That is a poor goal here.

Most of what drags the score down lives in Facebook, Huawei HMS, and Firebase code we do not control.
Moving the number meaningfully would mean removing SDKs, not fixing bugs. Conversely, the three fixes
that matter most — cleartext off, cert pinning, signed playback URLs — will barely move the MobSF
score at all, because two of them are runtime/backend concerns that static APK analysis does not
measure.

**Measure remediation by the issue list above, not by the MobSF score.**

---

*Triage performed 2 August 2026 against branch `teacher-sprint`. Findings verified against source;
third-party classifications based on R8-obfuscated class naming. A dynamic analysis / backend
penetration test is still recommended — static APK analysis does not cover server-side security,
which is where issue #3 lives.*
