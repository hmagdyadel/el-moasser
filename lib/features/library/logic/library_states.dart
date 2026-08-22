import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_states.freezed.dart';

@Freezed()
class LibraryStates<T> with _$LibraryStates<T> {
  const factory LibraryStates.initial() = _Initial;
  const factory LibraryStates.loading() = Loading;
  const factory LibraryStates.empty() = Empty;
  const factory LibraryStates.success(T data) = Success<T>;
  const factory LibraryStates.error({required String message}) = Error;
  const factory LibraryStates.filtered(T data) = Filtered<T>;
}



