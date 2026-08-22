import 'user_utilities.dart';
import '../helpers/storage_utilities.dart';

class AppSettings {
  // Storage Keys
  static const String _videoAutoPlayKey = 'video_auto_play';
  static const String _videoQualityKey = 'video_quality';

  // Default Values
  static const bool defaultVideoAutoPlay = true;
  static const String defaultVideoQuality = 'auto';

  static String get _autoPlayKey {
    final userId = UserUtilities().userDataForActiveAccount?.id ?? 'guest';
    return '${_videoAutoPlayKey}_$userId';
  }

  static String get _qualityKey {
    final userId = UserUtilities().userDataForActiveAccount?.id ?? 'guest';
    return '${_videoQualityKey}_$userId';
  }

  // ── Video Auto Play ────────────────────────────────────────
  static Future<bool> getVideoAutoPlay() async {
    try {
      final value = await StorageUtilities.getString(_autoPlayKey);
      if (value == null) return defaultVideoAutoPlay;
      return value.toLowerCase() == 'true';
    } catch (e) {
      return defaultVideoAutoPlay;
    }
  }

  static Future<void> setVideoAutoPlay(bool value) async {
    await StorageUtilities.setBool(_autoPlayKey, value);
  }

  // ── Video Quality ──────────────────────────────────────────
  static Future<String> getVideoQuality() async {
    try {
      final value = await StorageUtilities.getString(_qualityKey);
      return value ?? defaultVideoQuality;
    } catch (e) {
      return defaultVideoQuality;
    }
  }

  static Future<void> setVideoQuality(String value) async {
    await StorageUtilities.setString(_qualityKey, value);
  }

  // ── Clear All Settings ─────────────────────────────────────
  static Future<void> clearAllSettings() async {
    await StorageUtilities.remove(_autoPlayKey);
    await StorageUtilities.remove(_qualityKey);
  }
}
