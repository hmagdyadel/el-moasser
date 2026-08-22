import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:flutter/material.dart';

class UsageService {

  static Future<void> addUsage({required int durationSeconds,}) async {

    final now = DateTime.now();

    final monthId =
        "${now.year}-${now.month.toString().padLeft(2, '0')}";

    final day = now.day;
    if(UserUtilities().userDataForActiveAccount?.id!=null) {
      await FirebaseFirestore.instance
        .collection('user_usage')
        .doc(UserUtilities().userDataForActiveAccount!.id!)
        .collection('months')
        .doc(monthId)
        .set({
      "days": { day.toString(): FieldValue.increment(durationSeconds) }
    }, SetOptions(merge: true));
    }
  }
  static Future<Map<int, int>> getMonthUsage({
    required String userId,
    required int year,
    required int month,
  }) async {
    final monthId = "$year-${month.toString().padLeft(2, '0')}";

    final docSnapshot = await FirebaseFirestore.instance
        .collection('user_usage')
        .doc(userId)
        .collection('months')
        .doc(monthId)
        .get();

    if (!docSnapshot.exists) return {};

    final data = docSnapshot.data();
    if (data == null || !data.containsKey('days')) return {};

    final Map<String, dynamic> daysMap = Map<String, dynamic>.from(data['days']);

    // Convert string keys to int
    debugPrint("getMonthUsage $daysMap");
    return daysMap.map((key, value) => MapEntry(int.parse(key), value as int));
  }
}