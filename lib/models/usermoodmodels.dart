import 'package:freezed_annotation/freezed_annotation.dart';

part 'usermoodmodels.freezed.dart';
part 'usermoodmodels.g.dart';

@freezed
class UserMoodModel with _$UserMoodModel {
  const factory UserMoodModel({
    required String daydescription,
    required String daytitle,
    required String dayimage,
    required String daycategry,
   required String dateTime,
  }) = _UserMoodModel;

  factory UserMoodModel.fromJson(Map<String, dynamic> json) =>
      _$UserMoodModelFromJson(json);
}
