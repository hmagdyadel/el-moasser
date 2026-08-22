import 'dart:async';
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../features/login/data/models/apple_user.dart';
import '../../features/login/data/models/google_user.dart';
import '../../features/login/data/models/login_response.dart';
import 'crypto_helper.dart';
import 'file_utilities.dart';
import 'storage_utilities.dart';

class UserUtilities {
  static final UserUtilities _instance = UserUtilities._internal();
  factory UserUtilities() => _instance;
  UserUtilities._internal();

  /// All accounts logged on this device
  final List<LoginDataModel> _accounts = [];

  String? registrationUserType;
  GoogleUser? registrationGoogleUser;
  AppleUser? registrationAppleUser;

  String? firebaseToken;

  UserDataModel? get activeChildForParent {
     if (_activeAccount == null||_activeAccount!.childUserData==null){
       return null;
     }
    return _activeAccount!.childUserData;
   }
  set activeChildForParent(UserDataModel? child) {
    if (child == null) {
      _activeAccount?.actAsChild = false;
    }
    _activeAccount?.childUserData = child;
    activeChildNotifier.value = child;

    // Sync points notifier if we are currently acting as child
    if (isActingAsChild) {
      pointsNotifier.value = child?.points ?? 0;
    }

    // Acting as a child swaps the effective role (parent → student), so the
    // role-based palette changes too.
    _syncActiveAccountNotifier();

    _persist();
  }





  /// Currently active account
  LoginDataModel? _activeAccount;

  /// ValueNotifier for points - allows widgets to listen to changes
  final ValueNotifier<int> pointsNotifier = ValueNotifier<int>(0);

  /// ValueNotifier for the currently selected child for a parent
  final ValueNotifier<UserDataModel?> activeChildNotifier = ValueNotifier<UserDataModel?>(null);

  /// ValueNotifier for phone verification status
  final ValueNotifier<bool?> phoneVerificationNotifier = ValueNotifier<bool?>(null);

  /// ValueNotifier carrying the active account's id.
  ///
  /// Role-based colours are derived from the active account, and the app-root
  /// [MaterialApp] listens to this so its ThemeData is rebuilt when the account
  /// (and therefore the role) changes. Without it the theme would keep whatever
  /// role was active when the app first built, for the whole session.
  final ValueNotifier<String?> activeAccountNotifier = ValueNotifier<String?>(null);

  /// Publishes the current active account id to [activeAccountNotifier].
  void _syncActiveAccountNotifier() {
    activeAccountNotifier.value = userDataForActiveAccount?.id;
  }

  // ================= INIT =================

  Future<void> init() async {
    await _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    try {
      // Try loading encrypted first
      String? accountsJson = await StorageUtilities.getEncryptedString(
        'accounts',
        decryptor: CryptoHelper.decrypt,
      );
      
      final activeUserId = await StorageUtilities.getString('activeUserId');

      // Plaintext fallback, for accounts stored before AES-GCM was introduced.
      // The re-encrypt deliberately does NOT happen here: _persist() serialises
      // _accounts, which is still empty at this point, so writing now would
      // replace the stored accounts with "[]" and log the user out on the next
      // launch. It runs once the list has actually been parsed, below.
      var needsEncryptionMigration = false;
      if (accountsJson == null) {
        accountsJson = await StorageUtilities.getString('accounts');
        needsEncryptionMigration = accountsJson != null && accountsJson.isNotEmpty;
      }

      if (accountsJson == null || accountsJson.isEmpty) {
        _accounts.clear();
        _activeAccount = null;
        pointsNotifier.value = 0;
        _syncActiveAccountNotifier();
        return;
      }

      final decoded = jsonDecode(accountsJson) as List;
      _accounts
        ..clear()
        ..addAll(decoded.map((e) => LoginDataModel.fromJson(e)));

      // Safe to re-encrypt now that _accounts holds the real data. The
      // isNotEmpty guard is a second line of defence: an empty list here would
      // mean the decode produced nothing, and overwriting storage with "[]"
      // would discard whatever the plaintext key still holds.
      if (needsEncryptionMigration && _accounts.isNotEmpty) {
        debugPrint('🔐 Migrating accounts to AES-GCM encryption...');
        await _persist();
      }

      if (_accounts.isEmpty) {
        _activeAccount = null;
        pointsNotifier.value = 0;
        _syncActiveAccountNotifier();
        return;
      }

      _activeAccount = _accounts.firstWhere(
            (e) => e.userData.id == activeUserId,
        orElse: () => _accounts.first, // ✅ always LoginDataModel
      );
      _syncActiveAccountNotifier();

      phoneVerificationNotifier.value = _activeAccount?.userData.isPhoneVerified;
      
      // Clear stuck child data if not actively acting as a child
      if (_activeAccount?.actAsChild != true) {
        _activeAccount?.childUserData = null;
      }
      
      // Update notifier with current points
      pointsNotifier.value = userDataForActiveAccount?.points ?? 0;
    } catch (_) {
      _accounts.clear();
      _activeAccount = null;
      pointsNotifier.value = 0; // Update notifier
      _syncActiveAccountNotifier();
    }
  }


  // ================= GETTERS =================

  /// All stored accounts (for bottom sheet)
  List<LoginDataModel> get accounts => List.unmodifiable(_accounts);

  /// Active login data
  LoginDataModel? get loginData => _activeAccount;

  /// Check if the parent is actively acting as a child
  bool get isActingAsChild => _activeAccount?.actAsChild == true && _activeAccount?.childUserData != null;

  /// Active user data (USED EVERYWHERE)
  UserDataModel? get userDataForActiveAccount {
    if (isActingAsChild) {
      return _activeAccount!.childUserData;
    }
    // //todo :for test
    // _activeAccount=_activeAccount?.copyWith(
    //     accessToken: _activeAccount?.accessToken,
    //     refreshToken: _activeAccount?.refreshToken,
    //     userData: _activeAccount?.userData.copyWith(
    //         firstName: "mr",
    //         profileImage: "https://www.ashurst.com/-/media/Ashurst/Images/People-Profile-Synced-Images/Mr-Con-Tzerefos_210979/Mr-Con-Tzerefos_210979_Thumbnail.jpg?h=591&w=493&rev=2eed022cb3a84afbb0c7e48db37a43da&hash=2766A62BDE5580A291709CFDA540699F",
    //         isProfileCompleted: false,
    //         isPhoneVerified: false,
    //         userType: "teacher",
    //         fullName:  "mr lolo"
    //     )
    // );
    return _activeAccount?.userData;
  }

  bool get isAuthenticated => _activeAccount?.accessToken != null && _activeAccount?.userData.userType != "guest";
  Future<void> setActAsChild(bool value) async {
    if (_activeAccount == null) return;

    _activeAccount!.actAsChild = value;

    debugPrint("✅ actAsChild saved = $value");

    // Sync points notifier when switching modes
    pointsNotifier.value = userDataForActiveAccount?.points ?? 0;
    _syncActiveAccountNotifier();

    await _persist();
  }

  bool get isCurrentGuest => _activeAccount?.userData.userType == "guest";

 // bool get isStudent => userDataForActiveAccount?.userType == UserTypeEnum.student;

  String get displayName {
    if (isCurrentGuest) {
      return "welcome".tr();
    }
    return formatName(
      userDataForActiveAccount?.firstName,
      userDataForActiveAccount?.lastName,
      fullName: userDataForActiveAccount?.fullName,
    );
  }

  static String formatName(
    String? firstName,
    String? lastName, {
    String? fullName,
  }) {
    final name = (firstName != null && lastName != null)
        ? "$firstName $lastName"
        : (fullName ?? firstName ?? lastName ?? "");
    final trimmedName = name.trim();
    return trimmedName.length > 14
        ? trimmedName.substring(0, 15)
        : trimmedName;
  }

  String? get serverToken {
    final token = _activeAccount?.accessToken;
    if (token == null || token.isEmpty) return null;
    return "Bearer $token";
  }
  String? get serverTokenWithoutBearer {
    final token = _activeAccount?.accessToken;
    if (token == null || token.isEmpty) return null;
    return token;
  }

  String? get refreshToken => _activeAccount?.refreshToken;

  // ================= SAVE / UPDATE LOGIN =================

  /// Called after ANY successful login
  Future<void> saveLogin(LoginDataModel data, {bool isGuest = false,}) async {

    final userId = data.userData.id;

    // Guest mode: only activate, no persistence
    if (isGuest) {
      _activeAccount = data;
      pointsNotifier.value = data.userData.points ?? 0; // Update notifier
      return;
    }


    if (userId == null) return;

    // Clear tokens from all other accounts
    for (final account in _accounts) {
      if (account.userData.id != userId) {
        _clearTokens(account);
      }
    }

    final index = _accounts.indexWhere(
          (e) => e.userData.id == userId,
    );

    if (index == -1) {
      _accounts.add(data);
    } else {
      _accounts[index] = data; // refresh tokens
    }

    _activeAccount = data;
    pointsNotifier.value = userDataForActiveAccount?.points ?? 0; // Update notifier
    _syncActiveAccountNotifier();

    await _persist();
    await StorageUtilities.setString(
      'activeUserId',
      userId,
    );
  }

  void _clearTokens(LoginDataModel account) {
    account.accessToken = '';
    account.refreshToken = '';
  }

  // ================= UPDATE USER DATA =================

  set userDataForActiveAccount(UserDataModel data) {
    if (_activeAccount == null) return;

    if (isActingAsChild) {
      // If acting as child, we expect to update child data
      if (_activeAccount!.childUserData?.id == data.id) {
        _activeAccount!.childUserData = data;
        activeChildNotifier.value = data;
      }
    } else {
      // If NOT acting as child, we might be updating parent info
      if (_activeAccount!.userData.id == data.id) {
        // Sticky verification: Don't let server overwrite true with false
        if (_activeAccount!.userData.isPhoneVerified == true && data.isPhoneVerified == false) {
           data.isPhoneVerified = true;
        }
        _activeAccount!.userData = data;
      } 
      // OR we might be editing a child while in parent context (e.g., from ChildDetails)
      else if (_activeAccount!.childUserData?.id == data.id) {
        _activeAccount!.childUserData = data;
        activeChildNotifier.value = data;
      }
    }

    // Only update points and verification if the data belongs to the currently "active" persona
    if (userDataForActiveAccount?.id == data.id) {
      // While a claim animation is pending, keep the counter frozen and let
      // the incoming total be revealed by flushPendingPoints() instead.
      if (_pendingPoints != null) {
        _pendingPoints = data.points ?? 0;
      } else {
        pointsNotifier.value = data.points ?? 0;
      }
      phoneVerificationNotifier.value = data.isPhoneVerified;
    }

    _persist();
  }

  /// Update points for the active account
  /// Returns the new total points or null if no active account
  /*Future<int?> addPoints(int pointsToAdd) async {
    if (_activeAccount == null) return null;

    
    // Get current points (default to 0 if null)
    final currentPoints = isActingAsChild 
        ? (_activeAccount!.childUserData!.points ?? 0) 
        : (_activeAccount!.userData.points ?? 0);

    // Calculate new points
    final newPoints = currentPoints + pointsToAdd;

    // Update the points in the correct data model
    if (isActingAsChild) {
      _activeAccount!.childUserData!.points = newPoints;
    } else {
      _activeAccount!.userData.points = newPoints;
    }

    // Update the notifier to trigger UI updates
    pointsNotifier.value = newPoints;

    // Persist to storage
    await _persist();

    return newPoints;
  }*/
  /// Points that were awarded and stored, but not yet published to
  /// [pointsNotifier] because a claim animation is expected to reveal them.
  /// See [updatePoints] / [flushPendingPoints].
  int? _pendingPoints;

  /// Watchdog that releases [_pendingPoints] if no reveal animation claims it.
  Timer? _pendingPointsTimer;

  /// How long points may stay hidden while waiting for a claim dialog to appear.
  /// The dialog is opened in the same frame as the award, so this only needs to
  /// cover the trip through the API/route stack — but any screen we might land
  /// on is covered, including ones with no `ClaimPointListener`.
  static const Duration _pendingPointsTimeout = Duration(seconds: 3);

  /// Whether an awarded points value is being held back from the UI.
  bool get hasPendingPoints => _pendingPoints != null;

  /// Marks the reveal animation as started, so the watchdog stops competing
  /// with it. The caller becomes responsible for calling [flushPendingPoints].
  void beginPointsReveal() {
    _pendingPointsTimer?.cancel();
    _pendingPointsTimer = null;
  }

  /// Publishes any points held back by `updatePoints(deferNotify: true)`.
  ///
  /// Safe to call multiple times; a no-op when nothing is pending. Callers that
  /// defer MUST make sure this runs in every path (animation finished, dialog
  /// dismissed, screen disposed) so the user never loses sight of their points.
  void flushPendingPoints() {
    _pendingPointsTimer?.cancel();
    _pendingPointsTimer = null;
    final pending = _pendingPoints;
    if (pending == null) return;
    _pendingPoints = null;
    pointsNotifier.value = pending;
  }

  /// Updates the stored points total.
  ///
  /// When [deferNotify] is true the new total is persisted immediately but
  /// [pointsNotifier] keeps showing the old value until [flushPendingPoints]
  /// is called — used so the coin animation lands *before* the counter grows.
  Future<int?> updatePoints({required int totalPoint, bool deferNotify = false}) async {
    if (_activeAccount == null) return null;


    // // Get current points (default to 0 if null)
    // final currentPoints = isActingAsChild
    //     ? (_activeAccount!.childUserData!.points ?? 0)
    //     : (_activeAccount!.userData.points ?? 0);

    // Calculate new points
    final newPoints = totalPoint;

    // Update the points in the correct data model
    if (isActingAsChild) {
      _activeAccount!.childUserData!.points = newPoints;
    } else {
      _activeAccount!.userData.points = newPoints;
    }

    // Update the notifier to trigger UI updates, unless the caller wants to
    // reveal the new total itself (after the coin animation).
    if (deferNotify) {
      _pendingPoints = newPoints;
      // Never let the hold outlive the flow that created it: if no reveal
      // animation starts in time (user navigated away, no listener on the
      // screen they landed on), publish the points anyway.
      _pendingPointsTimer?.cancel();
      _pendingPointsTimer = Timer(_pendingPointsTimeout, flushPendingPoints);
    } else {
      _pendingPointsTimer?.cancel();
      _pendingPointsTimer = null;
      _pendingPoints = null;
      pointsNotifier.value = newPoints;
    }

    // Persist to storage
    await _persist();

    return newPoints;
  }

  Future<int?> removePoints(int pointsToRemove) async {
    if (_activeAccount == null) return null;


    // Get current points (default to 0 if null)
    final currentPoints = isActingAsChild 
        ? (_activeAccount!.childUserData!.points ?? 0) 
        : (_activeAccount!.userData.points ?? 0);

    // Calculate new points
    final newPoints = currentPoints - pointsToRemove;

    // Update the points in the correct data model
    if (isActingAsChild) {
      _activeAccount!.childUserData!.points = newPoints;
    } else {
      _activeAccount!.userData.points = newPoints;
    }

    // Update the notifier to trigger UI updates
    pointsNotifier.value = newPoints;

    // Persist to storage
    await _persist();

    return newPoints;
  }

  // ================= REMOVE ACCOUNT =================

  Future<void> removeAccount(String userId) async {
    _accounts.removeWhere(
          (e) => e.userData.id == userId,
    );

    if (_activeAccount?.userData.id == userId) {
      _activeAccount =
      _accounts.isNotEmpty ? _accounts.first : null;

      if (_activeAccount != null) {
        await StorageUtilities.setString(
          'activeUserId',
          _activeAccount!.userData.id!,
        );
        pointsNotifier.value = userDataForActiveAccount?.points ?? 0; // Update notifier
      } else {
        await StorageUtilities.remove('activeUserId');
        pointsNotifier.value = 0; // Update notifier
      }
      _syncActiveAccountNotifier();
    }

    await _persist();
  }

  // ================= CLEAR ALL =================

  Future<void> deleteAllAccountLoginData() async {
    _accounts.clear();
    _activeAccount = null;
    pointsNotifier.value = 0; // Update notifier
    _syncActiveAccountNotifier();

    await StorageUtilities.remove('accounts');
    await StorageUtilities.remove('activeUserId');
    await FileUtilities.clearTempDirectory();
  }

  // ================= DISPOSE =================

  void dispose() {
    pointsNotifier.dispose();
    activeChildNotifier.dispose();
    phoneVerificationNotifier.dispose();
  }

  // ================= PRIVATE =================

  Future<void> _persist() async {
    await StorageUtilities.setEncryptedString(
      'accounts',
      jsonEncode(_accounts.map((e) => e.toJson()).toList()),
      encryptor: CryptoHelper.encrypt,
    );
  }
}