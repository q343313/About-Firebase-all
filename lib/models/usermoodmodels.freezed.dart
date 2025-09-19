// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'usermoodmodels.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserMoodModel _$UserMoodModelFromJson(Map<String, dynamic> json) {
  return _UserMoodModel.fromJson(json);
}

/// @nodoc
mixin _$UserMoodModel {
  String get daydescription => throw _privateConstructorUsedError;
  String get daytitle => throw _privateConstructorUsedError;
  String get dayimage => throw _privateConstructorUsedError;
  String get daycategry => throw _privateConstructorUsedError;
  String get dateTime => throw _privateConstructorUsedError;

  /// Serializes this UserMoodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserMoodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserMoodModelCopyWith<UserMoodModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserMoodModelCopyWith<$Res> {
  factory $UserMoodModelCopyWith(
          UserMoodModel value, $Res Function(UserMoodModel) then) =
      _$UserMoodModelCopyWithImpl<$Res, UserMoodModel>;
  @useResult
  $Res call(
      {String daydescription,
      String daytitle,
      String dayimage,
      String daycategry,
      String dateTime});
}

/// @nodoc
class _$UserMoodModelCopyWithImpl<$Res, $Val extends UserMoodModel>
    implements $UserMoodModelCopyWith<$Res> {
  _$UserMoodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserMoodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? daydescription = null,
    Object? daytitle = null,
    Object? dayimage = null,
    Object? daycategry = null,
    Object? dateTime = null,
  }) {
    return _then(_value.copyWith(
      daydescription: null == daydescription
          ? _value.daydescription
          : daydescription // ignore: cast_nullable_to_non_nullable
              as String,
      daytitle: null == daytitle
          ? _value.daytitle
          : daytitle // ignore: cast_nullable_to_non_nullable
              as String,
      dayimage: null == dayimage
          ? _value.dayimage
          : dayimage // ignore: cast_nullable_to_non_nullable
              as String,
      daycategry: null == daycategry
          ? _value.daycategry
          : daycategry // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserMoodModelImplCopyWith<$Res>
    implements $UserMoodModelCopyWith<$Res> {
  factory _$$UserMoodModelImplCopyWith(
          _$UserMoodModelImpl value, $Res Function(_$UserMoodModelImpl) then) =
      __$$UserMoodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String daydescription,
      String daytitle,
      String dayimage,
      String daycategry,
      String dateTime});
}

/// @nodoc
class __$$UserMoodModelImplCopyWithImpl<$Res>
    extends _$UserMoodModelCopyWithImpl<$Res, _$UserMoodModelImpl>
    implements _$$UserMoodModelImplCopyWith<$Res> {
  __$$UserMoodModelImplCopyWithImpl(
      _$UserMoodModelImpl _value, $Res Function(_$UserMoodModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserMoodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? daydescription = null,
    Object? daytitle = null,
    Object? dayimage = null,
    Object? daycategry = null,
    Object? dateTime = null,
  }) {
    return _then(_$UserMoodModelImpl(
      daydescription: null == daydescription
          ? _value.daydescription
          : daydescription // ignore: cast_nullable_to_non_nullable
              as String,
      daytitle: null == daytitle
          ? _value.daytitle
          : daytitle // ignore: cast_nullable_to_non_nullable
              as String,
      dayimage: null == dayimage
          ? _value.dayimage
          : dayimage // ignore: cast_nullable_to_non_nullable
              as String,
      daycategry: null == daycategry
          ? _value.daycategry
          : daycategry // ignore: cast_nullable_to_non_nullable
              as String,
      dateTime: null == dateTime
          ? _value.dateTime
          : dateTime // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserMoodModelImpl implements _UserMoodModel {
  const _$UserMoodModelImpl(
      {required this.daydescription,
      required this.daytitle,
      required this.dayimage,
      required this.daycategry,
      required this.dateTime});

  factory _$UserMoodModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserMoodModelImplFromJson(json);

  @override
  final String daydescription;
  @override
  final String daytitle;
  @override
  final String dayimage;
  @override
  final String daycategry;
  @override
  final String dateTime;

  @override
  String toString() {
    return 'UserMoodModel(daydescription: $daydescription, daytitle: $daytitle, dayimage: $dayimage, daycategry: $daycategry, dateTime: $dateTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserMoodModelImpl &&
            (identical(other.daydescription, daydescription) ||
                other.daydescription == daydescription) &&
            (identical(other.daytitle, daytitle) ||
                other.daytitle == daytitle) &&
            (identical(other.dayimage, dayimage) ||
                other.dayimage == dayimage) &&
            (identical(other.daycategry, daycategry) ||
                other.daycategry == daycategry) &&
            (identical(other.dateTime, dateTime) ||
                other.dateTime == dateTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, daydescription, daytitle, dayimage, daycategry, dateTime);

  /// Create a copy of UserMoodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserMoodModelImplCopyWith<_$UserMoodModelImpl> get copyWith =>
      __$$UserMoodModelImplCopyWithImpl<_$UserMoodModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserMoodModelImplToJson(
      this,
    );
  }
}

abstract class _UserMoodModel implements UserMoodModel {
  const factory _UserMoodModel(
      {required final String daydescription,
      required final String daytitle,
      required final String dayimage,
      required final String daycategry,
      required final String dateTime}) = _$UserMoodModelImpl;

  factory _UserMoodModel.fromJson(Map<String, dynamic> json) =
      _$UserMoodModelImpl.fromJson;

  @override
  String get daydescription;
  @override
  String get daytitle;
  @override
  String get dayimage;
  @override
  String get daycategry;
  @override
  String get dateTime;

  /// Create a copy of UserMoodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserMoodModelImplCopyWith<_$UserMoodModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
