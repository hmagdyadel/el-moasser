import 'package:el_moasser_app/features/weekly_competition/data/models/missions_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/gift_subject_response.dart';
import '../data/repo/competition_repo.dart';
import '../data/models/weekly_competition_response.dart';
import 'competition_status.dart';


class CompetitionCubit extends Cubit<CompetitionStatus> {
  final CompetitionRepo _repo;

  CompetitionCubit(this._repo) : super(CompetitionStatus.initial());

  WeeklyCompetitionResponse? competitionResponse;

  CompetitionSectionModel? currentSection;

  bool missionTimeOut = false;

  // ─────────────────────────────────────────────

  Future<void> getCompetition() async {
    currentSection = null;
    competitionResponse = null;
    emit(const CompetitionStatus.loading());

    try {
      final response = await _repo.getCompetition();

      response.when(
        success: (response) {
          competitionResponse = response;
          if (isInPast(competitionResponse?.endDate ?? "")) {
            missionTimeOut = true;
          } else {
            missionTimeOut = false;
          }
          currentSection = _resolveCurrentSection();

          emit(CompetitionStatus.success(response));
        },
        failure: (error) {
          emit(CompetitionStatus.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(CompetitionStatus.error(message: e.toString()));
    }
  }

  Future<void> getSilentCompetition() async {
    currentSection = null;
    competitionResponse = null;

    try {
      final response = await _repo.getCompetition();

      response.when(
        success: (response) {
          competitionResponse = response;
          if (isInPast(competitionResponse?.endDate ?? "")) {
            missionTimeOut = true;
          } else {
            missionTimeOut = false;
          }
          currentSection = _resolveCurrentSection();

          emit(CompetitionStatus.success(competitionResponse));
        },
        failure: (error) {
          emit(CompetitionStatus.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(CompetitionStatus.error(message: e.toString()));
    }
  }

  /// Claims a section, refreshes competition data, and — when [hasSubjectGift]
  /// is true — fetches the gifted subjects and emits [claimSuccessWithSubjects]
  /// so the UI can open the MyModel bottom sheet.
  Future<void> claimSectionAndFetchSubjects(
    String sectionId, {
    required bool hasSubjectGift,
  }) async {
    try {
     if(hasSubjectGift){
       final subjectsResponse = await _repo.getGiftedSubjects();
       subjectsResponse.when(
         success: (response) {
           emit(CompetitionStatus.claimSuccessWithSubjects(
               response ?? GiftSubjectResponse()));
         },
         failure: (error) {
           // Still a successful claim – just emit plain success
           emit(const CompetitionStatus.claimSuccess());
         },
       );
     }
     else{
       final claimResponse = await _repo.claimWeeklyCompetition(sectionId);
       claimResponse.when(
           success: (response){
             getSilentCompetition();
             emit(const CompetitionStatus.claimSuccess());
           },
           failure: (error){
             emit(CompetitionStatus.error(message: error.errorMessage ?? ""));
           }
       );

     }
    } catch (e) {
      emit(CompetitionStatus.error(message: e.toString()));
    }
  }

  /// Picks the section to display: the one marked [MissionState.current], or
  /// the first section as a fallback. Returns null when there are no sections
  /// (e.g. an expired week returns `"sections": []`), so callers must not assume
  /// a section exists — avoids "Bad state: no element" from calling `.first` on
  /// an empty list.
  CompetitionSectionModel? _resolveCurrentSection() {
    final sections = competitionResponse?.competitionSections;
    if (sections == null || sections.isEmpty) return null;
    return sections.firstWhere(
      (s) => s.status == MissionState.current,
      orElse: () => sections.first,
    );
  }

  bool isInPast(String isoDate) {
    try {
      final dateTime = DateTime.parse(isoDate);
      bool x = dateTime.isBefore(DateTime.now());
      return x;
    } catch (e) {
      return false;
    }
  }

  Future<void> redeemGift({required String choice, String? subjectId}) async {
    emit(const CompetitionStatus.redeemLoading());
    try {
      final Map<String, dynamic> body = {
        "choice": choice,
      };
      if (subjectId != null) {
        body["subjectId"] = subjectId;
      }
      
      final response = await _repo.redeemGift(body);
      
      response.when(
        success: (_) {
          emit(const CompetitionStatus.redeemSuccess());
          getSilentCompetition();
        },
        failure: (error) {
          emit(CompetitionStatus.redeemError(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(CompetitionStatus.redeemError(message: e.toString()));
    }
  }
}

