import 'package:json_annotation/json_annotation.dart';

enum MissionState {
  @JsonValue('Redeemed')
  redeemed,
  @JsonValue('Completed')
  completed,
  @JsonValue('Current')
  current,
  @JsonValue('Coming')
  coming,
}
