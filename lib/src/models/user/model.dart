import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'model.freezed.dart';
part 'model.g.dart';

@freezed
class CourseStudy with _$CourseStudy {
  const factory CourseStudy({
    required Map<String, bool> topic_finish,
    required bool is_finish,
    required double progress,
  }) = _CourseStudy;

  factory CourseStudy.fromJson(Map<String, dynamic> json) =>
      _$CourseStudyFromJson(json);
}

@freezed
class UserSetting with _$UserSetting {
  const factory UserSetting({
    required String user_id,
    required List<String> course_type,
    required Map<String, CourseStudy> course_study,
    required int streak_day,
    required int longest_streak,
    @DateTimeConverter() required DateTime last_study_day,
    required String? last_course,
    required double learning_time,
    // required Map<String, bool> exclude_words,
  }) = _UserSetting;

  factory UserSetting.fromJson(Map<String, dynamic> json) =>
      _$UserSettingFromJson(json);

  const UserSetting._();

  bool checkTopicFinish({
    required String courseId,
    required String topicId,
  }) {
    return course_study[courseId]?.topic_finish[topicId] ?? false;
  }

  int getCountTopicFinish({
    required String courseId,
  }) {
    return course_study[courseId]?.topic_finish.length ?? 0;
  }

  double getProgress({
    required String courseId,
  }) {
    return course_study[courseId]?.progress ?? 0;
  }

  bool isStart({
    required String courseId,
  }) {
    return course_study.containsKey(courseId);
  }

  bool isFinish({
    required String courseId,
  }) {
    return course_study[courseId]?.is_finish ?? false;
  }

  bool isFinishTopic({
    required String courseId,
    required String topicId,
  }) {
    return course_study[courseId]?.topic_finish[topicId] ?? false;
  }

  // bool isExcludeWord({
  //   required String word,
  // }) {
  //   return exclude_words.containsKey(word);
  // }
}
