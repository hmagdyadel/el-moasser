import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/networking/api_result.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../data/model/channel_response.dart';
import '../data/repo/channel_repo.dart';
import 'channel_state.dart';
import 'package:image_picker/image_picker.dart';

class ChannelCubit extends Cubit<ChannelStates> {
  final ChannelRepo _channelRepo;

  ChannelCubit(this._channelRepo) : super(const ChannelStates.initial());

  /// Fetches the full learning object by id so navigation carries complete data
  /// (chapters, seek settings, resume position) that the channel message omits.
  /// Intentionally does NOT emit — must not disturb the message list state.
  Future<LearningObjectModel?> getLoData(String id) async {
    final result = await _channelRepo.getLoData(id);
    return result.when(
      success: (data) => data,
      failure: (_) => null,
    );
  }


   List<MessageModel>? messages;
   int pageNumber=0;
   int pageSize=15;
   int totalCount=0;
   bool fromBegin=true;
  bool useMock = false;
  final TextEditingController controller = TextEditingController();
  bool hasReachedMax = false;

  bool isLoadingMore = false;

  Future<void> getChannelMessages({required String channelId ,bool isLoadMore = false}) async {
    if (isLoadingMore) return;

    if(!isLoadMore || fromBegin){
      messages?.clear();
      pageNumber=0;
      hasReachedMax = false;
      fromBegin = false;
      isLoadingMore = false;
      emit(const ChannelStates.loading());
    } else {
      isLoadingMore = true;
      emit(const ChannelStates.loaded());
    }
    pageNumber++;
    
    final result = await _channelRepo.getChannelMessages(
      useMock: useMock,
      pageNumber:pageNumber,
      channelId:channelId,
     // learningObjectId: "",
      pageSize: pageSize
    );

    result.when(
      success: (data) {
        isLoadingMore = false;
        final newMessages = data?.messages ?? [];
        if (newMessages.length < pageSize) {
          hasReachedMax = true;
        }
        
        if (isLoadMore && messages != null) {
          messages = List.of(messages!)..addAll(newMessages);
        } else {
          messages = newMessages;
        }
        totalCount = data?.totalCount ?? totalCount;
        
        emit(ChannelStates.success(messages));
      },
      failure: (error) {
        isLoadingMore = false;
        emit(ChannelStates.error(
          message: error.errorMessage ?? 'حدث خطأ ما',
        ));
      },
    );
  }
  Future<void> getChannelMessagesSilent({required String channelId}) async {
    pageNumber = 1;
    hasReachedMax = false;
    isLoadingMore = false;
    final result = await _channelRepo.getChannelMessages(
        useMock: useMock,
        pageNumber:pageNumber,
        channelId:channelId,
        // learningObjectId: "",
        pageSize: pageSize
    );

    result.when(
      success: (data) {
        messages=data?.messages??[];
        if (messages!.length < pageSize) {
          hasReachedMax = true;
        }
        totalCount = data?.totalCount ?? totalCount;
        emit(ChannelStates.success(messages));
      },
      failure: (error) {
        emit(ChannelStates.error(
          message: error.errorMessage ?? 'حدث خطأ ما',
        ));
      },
    );
  }

  Future<void> sendMessage({
    XFile? file,
    String? loId,
    required List<String> channelId,
  }) async {
    emit(const ChannelStates.loadingSendingMessage());

    final Map<String, dynamic> data = {};

    if (controller.text.isNotEmpty) {
      data['text'] = controller.text;
    }

    if (loId != null) {
      data['learningObjectId'] = loId;
    }

    final response = await _channelRepo.sendChannelMessages(
      json: data,
      file: file,
      channelId: channelId,
    );

    response.when(
      success: (result) {
        controller.clear();
        getChannelMessagesSilent(channelId: channelId.first);
      },
      failure: (error) {
        emit(ChannelStates.error(
          message: error.errorMessage ?? "",
        ));
      },
    );
  }

  Future<void> addMessageReaction(String channelId, String messageId) async {
    final result = await _channelRepo.addMessageReaction(channelId, messageId);
    result.when(
      success: (_) {
        debugPrint('Reaction added successfully to message: $messageId');
      },
      failure: (error) {
        debugPrint('Failed to add reaction: ${error.errorMessage}');
      },
    );
  }
}
