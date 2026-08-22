import 'package:flutter_bloc/flutter_bloc.dart';

class CompletionProgressCubit extends Cubit<int> {
  CompletionProgressCubit() : super(0);

  void update({
    required bool hasGov,
    required bool hasDir,
    required bool hasSchool,
    bool hasPhone = false,
  }) {
    int value = 0;
    if (hasGov) value += 5;
    if (hasDir) value += 5;
    if (hasSchool) value += 5;
    if (hasPhone) value += 5;
    emit(value);
  }

}
