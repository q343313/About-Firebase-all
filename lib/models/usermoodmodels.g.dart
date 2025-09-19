// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usermoodmodels.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserMoodModelImpl _$$UserMoodModelImplFromJson(Map<String, dynamic> json) =>
    _$UserMoodModelImpl(
      daydescription: json['daydescription'] as String,
      daytitle: json['daytitle'] as String,
      dayimage: json['dayimage'] as String,
      daycategry: json['daycategry'] as String,
      dateTime: json['dateTime'] as String,
    );

Map<String, dynamic> _$$UserMoodModelImplToJson(_$UserMoodModelImpl instance) =>
    <String, dynamic>{
      'daydescription': instance.daydescription,
      'daytitle': instance.daytitle,
      'dayimage': instance.dayimage,
      'daycategry': instance.daycategry,
      'dateTime': instance.dateTime,
    };
