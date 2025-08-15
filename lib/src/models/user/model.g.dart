// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseStudyImpl _$$CourseStudyImplFromJson(Map json) =>
    $checkedCreate(r'_$CourseStudyImpl', json, ($checkedConvert) {
      final val = _$CourseStudyImpl(
        topic_finish: $checkedConvert(
          'topic_finish',
          (v) => Map<String, bool>.from(v as Map),
        ),
        is_finish: $checkedConvert('is_finish', (v) => v as bool),
        progress: $checkedConvert('progress', (v) => (v as num).toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$$CourseStudyImplToJson(_$CourseStudyImpl instance) =>
    <String, dynamic>{
      'topic_finish': instance.topic_finish,
      'is_finish': instance.is_finish,
      'progress': instance.progress,
    };

_$UserSettingImpl _$$UserSettingImplFromJson(Map json) =>
    $checkedCreate(r'_$UserSettingImpl', json, ($checkedConvert) {
      final val = _$UserSettingImpl(
        user_id: $checkedConvert('user_id', (v) => v as String),
        course_type: $checkedConvert(
          'course_type',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        course_study: $checkedConvert(
          'course_study',
          (v) => (v as Map).map(
            (k, e) => MapEntry(
              k as String,
              CourseStudy.fromJson(Map<String, dynamic>.from(e as Map)),
            ),
          ),
        ),
        streak_day: $checkedConvert('streak_day', (v) => (v as num).toInt()),
        longest_streak: $checkedConvert(
          'longest_streak',
          (v) => (v as num).toInt(),
        ),
        last_study_day: $checkedConvert(
          'last_study_day',
          (v) => const DateTimeConverter().fromJson(v as String),
        ),
        last_course: $checkedConvert('last_course', (v) => v as String?),
        learning_time: $checkedConvert(
          'learning_time',
          (v) => (v as num).toDouble(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$$UserSettingImplToJson(
  _$UserSettingImpl instance,
) => <String, dynamic>{
  'user_id': instance.user_id,
  'course_type': instance.course_type,
  'course_study': instance.course_study.map((k, e) => MapEntry(k, e.toJson())),
  'streak_day': instance.streak_day,
  'longest_streak': instance.longest_streak,
  'last_study_day': const DateTimeConverter().toJson(instance.last_study_day),
  'last_course': instance.last_course,
  'learning_time': instance.learning_time,
};
