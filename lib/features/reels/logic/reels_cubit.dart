import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/reels_repo.dart';
import '../data/reels_response.dart';
import 'reels_states.dart';

class ReelsCubit extends Cubit<ReelsStatus> {
  final ReelsRepo _reelsRepo;

  ReelsCubit(this._reelsRepo) : super(const ReelsStatus.initial());

  List<ReelsModel> reels = [];
  int _currentPage = 1;
  bool hasMore = true;
  bool _isLoadingMore = false;
  static const int pageSize = 8;

  final useMockData=false;

  Future<void> getReels() async {
    _currentPage = 1; // ✅ reset to 1
    reels = [];
    hasMore = true;

    emit(const ReelsStatus.loading());

    final response = await _reelsRepo.getReels(
      useMock: useMockData,
      currentPage: _currentPage,
      perPage: pageSize,
    );

    response.when(
      success: (response) {
        reels = response?.items ?? [];
        hasMore = (response?.items?.length ?? 0) >= pageSize;
        _currentPage++; // ✅ now becomes 2
        sortReelsByViewed(); // 👈 HERE
        if(reels.isEmpty){
          emit(ReelsStatus.empty());

        }
        else{
          emit(ReelsStatus.success(reels));
        }

      },
      failure: (error) {
        emit(ReelsStatus.error(error: error));
      },
    );
  }


  Future<void> loadMoreReels() async {
    if (_isLoadingMore || !hasMore) return;

    _isLoadingMore = true;
    emit(const ReelsStatus.loadingMore());

    final response = await _reelsRepo.getReels(
      useMock: useMockData,
      currentPage: _currentPage,
      perPage: pageSize,
    );

    response.when(
      success: (response) {
        final newItems = response?.items ?? [];

        if (newItems.isNotEmpty) {
          reels.addAll(newItems);
          hasMore = newItems.length >= pageSize;
          _currentPage++; // ✅ increment ONLY after success
        } else {
          hasMore = false;
        }
        sortReelsByViewed(); // 👈 HERE
        _isLoadingMore = false;
        emit(ReelsStatus.success(List.from(reels)));
      },
      failure: (error) {
        _isLoadingMore = false;
        emit(ReelsStatus.error(error: error));
      },
    );
  }


  /// Mark a reel as read by its index
  void markAsRead(int index) {
    if (index >= 0 && index < reels.length) {
      // Just update the model, don't emit state to avoid rebuilding UI during playback
      reels[index].isViewed = true;
      saveAsReed(  reels[index].id!);
    }
  }
  void saveAsReed(String reeId)async{

    final response = await _reelsRepo.makeReelsAsViewed(
      reelId: reeId
    );

    response.when(
      success: (response) {
        debugPrint("✅✅ SUCCESS ✅✅\nsuccessfully make $reeId reed");

      },
      failure: (error) {
        debugPrint("❌❌ ERROR ❌❌\nmake $reeId reed failed\n${error.toJson()}");

      },
    );
  }

  /// Reorders the reels list so that all read reels are moved to the end
  /// Preserves the relative order of unread reels and read reels respectively
  void reorderReels() {
    emit(const ReelsStatus.loading());
    
    final unreadReels = reels.where((r) => r.isViewed != true).toList();
    final readReels = reels.where((r) => r.isViewed == true).toList();
    
    reels = [...unreadReels, ...readReels];
    
    emit(ReelsStatus.success(List.from(reels)));
  }


  void sortReelsByViewed() {
    reels.sort((a, b) {
      final aViewed = a.isViewed == true;
      final bViewed = b.isViewed == true;

      if (aViewed == bViewed) return 0; // keep relative order
      if (!aViewed && bViewed) return -1; // unread first
      return 1; // viewed last
    });
  }
}

