// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CourseStudy _$CourseStudyFromJson(Map<String, dynamic> json) {
  return _CourseStudy.fromJson(json);
}

/// @nodoc
mixin _$CourseStudy {
  Map<String, bool> get topic_finish => throw _privateConstructorUsedError;
  bool get is_finish => throw _privateConstructorUsedError;
  double get progress => throw _privateConstructorUsedError;

  /// Serializes this CourseStudy to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CourseStudy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseStudyCopyWith<CourseStudy> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseStudyCopyWith<$Res> {
  factory $CourseStudyCopyWith(
    CourseStudy value,
    $Res Function(CourseStudy) then,
  ) = _$CourseStudyCopyWithImpl<$Res, CourseStudy>;
  @useResult
  $Res call({Map<String, bool> topic_finish, bool is_finish, double progress});
}

/// @nodoc
class _$CourseStudyCopyWithImpl<$Res, $Val extends CourseStudy>
    implements $CourseStudyCopyWith<$Res> {
  _$CourseStudyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CourseStudy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topic_finish = null,
    Object? is_finish = null,
    Object? progress = null,
  }) {
    return _then(
      _value.copyWith(
            topic_finish: null == topic_finish
                ? _value.topic_finish
                : topic_finish // ignore: cast_nullable_to_non_nullable
                      as Map<String, bool>,
            is_finish: null == is_finish
                ? _value.is_finish
                : is_finish // ignore: cast_nullable_to_non_nullable
                      as bool,
            progress: null == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CourseStudyImplCopyWith<$Res>
    implements $CourseStudyCopyWith<$Res> {
  factory _$$CourseStudyImplCopyWith(
    _$CourseStudyImpl value,
    $Res Function(_$CourseStudyImpl) then,
  ) = __$$CourseStudyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<String, bool> topic_finish, bool is_finish, double progress});
}

/// @nodoc
class __$$CourseStudyImplCopyWithImpl<$Res>
    extends _$CourseStudyCopyWithImpl<$Res, _$CourseStudyImpl>
    implements _$$CourseStudyImplCopyWith<$Res> {
  __$$CourseStudyImplCopyWithImpl(
    _$CourseStudyImpl _value,
    $Res Function(_$CourseStudyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CourseStudy
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? topic_finish = null,
    Object? is_finish = null,
    Object? progress = null,
  }) {
    return _then(
      _$CourseStudyImpl(
        topic_finish: null == topic_finish
            ? _value._topic_finish
            : topic_finish // ignore: cast_nullable_to_non_nullable
                  as Map<String, bool>,
        is_finish: null == is_finish
            ? _value.is_finish
            : is_finish // ignore: cast_nullable_to_non_nullable
                  as bool,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseStudyImpl implements _CourseStudy {
  const _$CourseStudyImpl({
    required final Map<String, bool> topic_finish,
    required this.is_finish,
    required this.progress,
  }) : _topic_finish = topic_finish;

  factory _$CourseStudyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseStudyImplFromJson(json);

  final Map<String, bool> _topic_finish;
  @override
  Map<String, bool> get topic_finish {
    if (_topic_finish is EqualUnmodifiableMapView) return _topic_finish;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_topic_finish);
  }

  @override
  final bool is_finish;
  @override
  final double progress;

  @override
  String toString() {
    return 'CourseStudy(topic_finish: $topic_finish, is_finish: $is_finish, progress: $progress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseStudyImpl &&
            const DeepCollectionEquality().equals(
              other._topic_finish,
              _topic_finish,
            ) &&
            (identical(other.is_finish, is_finish) ||
                other.is_finish == is_finish) &&
            (identical(other.progress, progress) ||
                other.progress == progress));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_topic_finish),
    is_finish,
    progress,
  );

  /// Create a copy of CourseStudy
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseStudyImplCopyWith<_$CourseStudyImpl> get copyWith =>
      __$$CourseStudyImplCopyWithImpl<_$CourseStudyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseStudyImplToJson(this);
  }
}

abstract class _CourseStudy implements CourseStudy {
  const factory _CourseStudy({
    required final Map<String, bool> topic_finish,
    required final bool is_finish,
    required final double progress,
  }) = _$CourseStudyImpl;

  factory _CourseStudy.fromJson(Map<String, dynamic> json) =
      _$CourseStudyImpl.fromJson;

  @override
  Map<String, bool> get topic_finish;
  @override
  bool get is_finish;
  @override
  double get progress;

  /// Create a copy of CourseStudy
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseStudyImplCopyWith<_$CourseStudyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserSetting _$UserSettingFromJson(Map<String, dynamic> json) {
  return _UserSetting.fromJson(json);
}

/// @nodoc
mixin _$UserSetting {
  String get user_id => throw _privateConstructorUsedError;
  List<String> get course_type => throw _privateConstructorUsedError;
  Map<String, CourseStudy> get course_study =>
      throw _privateConstructorUsedError;
  int get streak_day => throw _privateConstructorUsedError;
  int get longest_streak => throw _privateConstructorUsedError;
  @DateTimeConverter()
  DateTime get last_study_day => throw _privateConstructorUsedError;
  String? get last_course => throw _privateConstructorUsedError;
  double get learning_time => throw _privateConstructorUsedError;

  /// Serializes this UserSetting to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserSettingCopyWith<UserSetting> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSettingCopyWith<$Res> {
  factory $UserSettingCopyWith(
    UserSetting value,
    $Res Function(UserSetting) then,
  ) = _$UserSettingCopyWithImpl<$Res, UserSetting>;
  @useResult
  $Res call({
    String user_id,
    List<String> course_type,
    Map<String, CourseStudy> course_study,
    int streak_day,
    int longest_streak,
    @DateTimeConverter() DateTime last_study_day,
    String? last_course,
    double learning_time,
  });
}

/// @nodoc
class _$UserSettingCopyWithImpl<$Res, $Val extends UserSetting>
    implements $UserSettingCopyWith<$Res> {
  _$UserSettingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? course_type = null,
    Object? course_study = null,
    Object? streak_day = null,
    Object? longest_streak = null,
    Object? last_study_day = null,
    Object? last_course = freezed,
    Object? learning_time = null,
  }) {
    return _then(
      _value.copyWith(
            user_id: null == user_id
                ? _value.user_id
                : user_id // ignore: cast_nullable_to_non_nullable
                      as String,
            course_type: null == course_type
                ? _value.course_type
                : course_type // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            course_study: null == course_study
                ? _value.course_study
                : course_study // ignore: cast_nullable_to_non_nullable
                      as Map<String, CourseStudy>,
            streak_day: null == streak_day
                ? _value.streak_day
                : streak_day // ignore: cast_nullable_to_non_nullable
                      as int,
            longest_streak: null == longest_streak
                ? _value.longest_streak
                : longest_streak // ignore: cast_nullable_to_non_nullable
                      as int,
            last_study_day: null == last_study_day
                ? _value.last_study_day
                : last_study_day // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            last_course: freezed == last_course
                ? _value.last_course
                : last_course // ignore: cast_nullable_to_non_nullable
                      as String?,
            learning_time: null == learning_time
                ? _value.learning_time
                : learning_time // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserSettingImplCopyWith<$Res>
    implements $UserSettingCopyWith<$Res> {
  factory _$$UserSettingImplCopyWith(
    _$UserSettingImpl value,
    $Res Function(_$UserSettingImpl) then,
  ) = __$$UserSettingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String user_id,
    List<String> course_type,
    Map<String, CourseStudy> course_study,
    int streak_day,
    int longest_streak,
    @DateTimeConverter() DateTime last_study_day,
    String? last_course,
    double learning_time,
  });
}

/// @nodoc
class __$$UserSettingImplCopyWithImpl<$Res>
    extends _$UserSettingCopyWithImpl<$Res, _$UserSettingImpl>
    implements _$$UserSettingImplCopyWith<$Res> {
  __$$UserSettingImplCopyWithImpl(
    _$UserSettingImpl _value,
    $Res Function(_$UserSettingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user_id = null,
    Object? course_type = null,
    Object? course_study = null,
    Object? streak_day = null,
    Object? longest_streak = null,
    Object? last_study_day = null,
    Object? last_course = freezed,
    Object? learning_time = null,
  }) {
    return _then(
      _$UserSettingImpl(
        user_id: null == user_id
            ? _value.user_id
            : user_id // ignore: cast_nullable_to_non_nullable
                  as String,
        course_type: null == course_type
            ? _value._course_type
            : course_type // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        course_study: null == course_study
            ? _value._course_study
            : course_study // ignore: cast_nullable_to_non_nullable
                  as Map<String, CourseStudy>,
        streak_day: null == streak_day
            ? _value.streak_day
            : streak_day // ignore: cast_nullable_to_non_nullable
                  as int,
        longest_streak: null == longest_streak
            ? _value.longest_streak
            : longest_streak // ignore: cast_nullable_to_non_nullable
                  as int,
        last_study_day: null == last_study_day
            ? _value.last_study_day
            : last_study_day // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        last_course: freezed == last_course
            ? _value.last_course
            : last_course // ignore: cast_nullable_to_non_nullable
                  as String?,
        learning_time: null == learning_time
            ? _value.learning_time
            : learning_time // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSettingImpl extends _UserSetting {
  const _$UserSettingImpl({
    required this.user_id,
    required final List<String> course_type,
    required final Map<String, CourseStudy> course_study,
    required this.streak_day,
    required this.longest_streak,
    @DateTimeConverter() required this.last_study_day,
    required this.last_course,
    required this.learning_time,
  }) : _course_type = course_type,
       _course_study = course_study,
       super._();

  factory _$UserSettingImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSettingImplFromJson(json);

  @override
  final String user_id;
  final List<String> _course_type;
  @override
  List<String> get course_type {
    if (_course_type is EqualUnmodifiableListView) return _course_type;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_course_type);
  }

  final Map<String, CourseStudy> _course_study;
  @override
  Map<String, CourseStudy> get course_study {
    if (_course_study is EqualUnmodifiableMapView) return _course_study;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_course_study);
  }

  @override
  final int streak_day;
  @override
  final int longest_streak;
  @override
  @DateTimeConverter()
  final DateTime last_study_day;
  @override
  final String? last_course;
  @override
  final double learning_time;

  @override
  String toString() {
    return 'UserSetting(user_id: $user_id, course_type: $course_type, course_study: $course_study, streak_day: $streak_day, longest_streak: $longest_streak, last_study_day: $last_study_day, last_course: $last_course, learning_time: $learning_time)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSettingImpl &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            const DeepCollectionEquality().equals(
              other._course_type,
              _course_type,
            ) &&
            const DeepCollectionEquality().equals(
              other._course_study,
              _course_study,
            ) &&
            (identical(other.streak_day, streak_day) ||
                other.streak_day == streak_day) &&
            (identical(other.longest_streak, longest_streak) ||
                other.longest_streak == longest_streak) &&
            (identical(other.last_study_day, last_study_day) ||
                other.last_study_day == last_study_day) &&
            (identical(other.last_course, last_course) ||
                other.last_course == last_course) &&
            (identical(other.learning_time, learning_time) ||
                other.learning_time == learning_time));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    user_id,
    const DeepCollectionEquality().hash(_course_type),
    const DeepCollectionEquality().hash(_course_study),
    streak_day,
    longest_streak,
    last_study_day,
    last_course,
    learning_time,
  );

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSettingImplCopyWith<_$UserSettingImpl> get copyWith =>
      __$$UserSettingImplCopyWithImpl<_$UserSettingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSettingImplToJson(this);
  }
}

abstract class _UserSetting extends UserSetting {
  const factory _UserSetting({
    required final String user_id,
    required final List<String> course_type,
    required final Map<String, CourseStudy> course_study,
    required final int streak_day,
    required final int longest_streak,
    @DateTimeConverter() required final DateTime last_study_day,
    required final String? last_course,
    required final double learning_time,
  }) = _$UserSettingImpl;
  const _UserSetting._() : super._();

  factory _UserSetting.fromJson(Map<String, dynamic> json) =
      _$UserSettingImpl.fromJson;

  @override
  String get user_id;
  @override
  List<String> get course_type;
  @override
  Map<String, CourseStudy> get course_study;
  @override
  int get streak_day;
  @override
  int get longest_streak;
  @override
  @DateTimeConverter()
  DateTime get last_study_day;
  @override
  String? get last_course;
  @override
  double get learning_time;

  /// Create a copy of UserSetting
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserSettingImplCopyWith<_$UserSettingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
