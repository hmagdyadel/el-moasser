# Deep Linking Setup Guide

This guide explains exactly what files you need and where to place them to ensure deep linking works across **all flavors** (dev, staging, prod) and **all build types** (debug, release) for `gps-eg.org`, `api.gps.com.eg` and `gps.com.eg`.

## 1. Create the Android File (`assetlinks.json`)

Android relies on `assetlinks.json`. This file must include all package name variants you use across flavors, and for each, it must include both the **debug** and **release** SHA-256 fingerprints.

Copy the exact content below and save it as `assetlinks.json`.

```json
[
  {
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "eg.com.gps.app",
      "sha256_cert_fingerprints": [
        "D8:A8:20:9A:5D:51:90:BB:EF:17:4B:56:B9:38:F5:9C:9B:8C:53:F3:77:0B:A2:A3:8C:E9:F1:9F:5A:36:44:9B",
        "25:85:6A:1B:11:7A:FA:22:19:BD:86:43:C1:28:F1:B2:E5:65:F3:B0:1F:5B:B4:12:B3:C4:4F:B0:2E:02:8A:B6"
      ]
    }
  },
  {
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "eg.com.gps.app.dev",
      "sha256_cert_fingerprints": [
        "D8:A8:20:9A:5D:51:90:BB:EF:17:4B:56:B9:38:F5:9C:9B:8C:53:F3:77:0B:A2:A3:8C:E9:F1:9F:5A:36:44:9B",
        "25:85:6A:1B:11:7A:FA:22:19:BD:86:43:C1:28:F1:B2:E5:65:F3:B0:1F:5B:B4:12:B3:C4:4F:B0:2E:02:8A:B6"
      ]
    }
  },
  {
    "relation": ["delegate_permission/common.handle_all_urls"],
    "target": {
      "namespace": "android_app",
      "package_name": "eg.com.gps.app.staging",
      "sha256_cert_fingerprints": [
        "D8:A8:20:9A:5D:51:90:BB:EF:17:4B:56:B9:38:F5:9C:9B:8C:53:F3:77:0B:A2:A3:8C:E9:F1:9F:5A:36:44:9B",
        "25:85:6A:1B:11:7A:FA:22:19:BD:86:43:C1:28:F1:B2:E5:65:F3:B0:1F:5B:B4:12:B3:C4:4F:B0:2E:02:8A:B6"
      ]
    }
  }
]
```

> [!NOTE]
> The two SHA-256 fingerprints above correspond to your local debug keystore and your production release keystore.

## 2. Create the iOS File (`apple-app-site-association`)

iOS uses `apple-app-site-association`. Because your iOS project uses the single bundle identifier `eg.com.gps.app` across all environments, this file is much simpler.

Copy the exact content below and save it as `apple-app-site-association`. **Ensure there is no file extension (do NOT name it `.json`).**

```json
{
  "applinks": {
    "apps": [],
    "details": [
      {
        "appID": "88Z67Z4763.eg.com.gps.app",
        "paths": ["*"]
      }
    ]
  }
}
```

## 3. Upload to Your Servers

You must upload both files to **every domain** inside a folder named `.well-known`. 

Verify that your servers are hosting them by checking these exactly 6 URLs in a browser. They should all return valid JSON:

### For `gps-eg.org`:
- `https://gps-eg.org/.well-known/assetlinks.json`
- `https://gps-eg.org/.well-known/apple-app-site-association`

### For `api.gps.com.eg`:
- `https://api.gps.com.eg/.well-known/assetlinks.json`
- `https://api.gps.com.eg/.well-known/apple-app-site-association` 

### For `gps.com.eg`:
- `https://gps.com.eg/.well-known/assetlinks.json`
- `https://gps.com.eg/.well-known/apple-app-site-association`

> [!NOTE]
> `gps.com.eg` and `api.gps.com.eg` are separate hosts as far as the OS is
> concerned. Hosting the files on the API subdomain does **not** cover the
> apex domain — it needs its own copies.

> [!WARNING]
> Currently, the `apple-app-site-association` file on `api.gps.com.eg` returns a **404 Not Found**. You MUST upload the file to that server.

> [!IMPORTANT]
> Make sure your server serves these files with the `Content-Type: application/json` HTTP header.

## 4. Test the App

Because mobile operating systems (especially Android) aggressively cache failed deep link verifications, you should completely reinstall the app after the server files have been updated.

1. Uninstall the app from your test device.
2. Ensure the files are live and correct on your server.
3. Reinstall the app (either via `flutter run` or `adb install`).
4. Attempt to open a link like `https://gps-eg.org/test`, `https://api.gps.com.eg/test` or `https://gps.com.eg/test`. The operating system should now verify the domain immediately upon installation and route the links to your app.
