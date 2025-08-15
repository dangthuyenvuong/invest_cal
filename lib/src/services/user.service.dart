import 'package:core/core.dart';
import 'package:core/models/auth.model.dart';
import 'package:invest_cal/src/models/user/model.dart';

class LoginResponse {
  final UserModel user;
  final TokenModel token;
  LoginResponse({required this.user, required this.token});
}

final UserSettingTable = SqlTable<UserSetting>(
  fields: [
    Field(name: 'user_id', type: 'TEXT', isPrimaryKey: true),
    Field(name: 'course_type', type: 'JSON'),
    Field(name: 'course_study', type: 'JSON'),
    Field(name: 'streak_day', type: 'INTEGER'),
    Field(name: 'longest_streak', type: 'INTEGER', defaultValue: 0),
    Field(name: 'last_study_day', type: 'DATETIME', defaultValue: 0),
    Field(name: 'last_course', type: 'TEXT'),
    Field(name: 'learning_time', type: 'DOUBLE'),
    // Field(name: 'exclude_words', type: 'JSON'),
  ],
  name: 'user_setting',
  toModel: UserSetting.fromJson,
  toJson: (UserSetting setting) => setting.toJson(),
);

class UserSettingService {
  static Future<UserSetting> getSetting() async {
    return await UserSettingTable.cache(cacheFunc: () async {
      final response = await Http.get('/app/v1/user_setting');
      return UserSetting.fromJson(response['data']);
    });
  }

  static Future<void> updateSetting(UserSetting setting) async {
    await UserSettingTable.updateOrCreate(setting);
    await Http.put('/app/v1/user_setting', body: setting.toJson());
  }

  // static Future<UserSetting> addExcludeWord(String word) async {
  //   var setting = await UserSettingTable.findOne();
  //   if (setting != null) {
  //     setting = setting.copyWith(exclude_words: {
  //       ...setting.exclude_words,
  //       word: true,
  //     });

  //     await UserSettingTable.update(setting);
  //     Http.put('/user/v1/setting', body: {
  //       'exclude_words': {word: true},
  //     });
  //   }
  //   return setting!;
  // }

  // static Future<UserSetting> removeExcludeWord(String word) async {
  //   var setting = await UserSettingTable.findOne();
  //   if (setting != null) {
  //     setting = setting.copyWith(
  //         exclude_words: Map.from(setting.exclude_words)..remove(word));

  //     await UserSettingTable.update(setting);
  //     Http.put('/user/v1/setting', body: {
  //       'move_to_review': {word: true},
  //     });
  //   }
  //   return setting!;
  // }

  static Future<void> updateStreak() async {
    var setting = await UserSettingTable.findOne();
    if (setting != null) {
      final streakDay = _updateStreak(setting.last_study_day, setting.streak_day);
      setting = setting.copyWith(
        streak_day: streakDay,
        longest_streak: streakDay > setting.longest_streak
            ? streakDay
            : setting.longest_streak,
        last_study_day: DateTime.now(),
      );
      await UserSettingTable.update(setting);
      Http.put('/app/v1/user_setting', body: setting.toJson());
    }
  }

  static Future<void> finishTopic({
    required String courseId,
    required String topicId,
    required double progress,
  }) async {
    var setting = await UserSettingTable.findOne();
    if (setting != null) {
      if (setting.course_study.containsKey(courseId)) {
        setting = setting.copyWith(
          course_study: {
            ...setting.course_study,
            courseId: CourseStudy(
              topic_finish: {
                ...setting.course_study[courseId]!.topic_finish,
                topicId: true,
              },
              is_finish: progress == 1,
              progress: progress,
            ),
          },
          last_course: courseId,
        );
      } else {
        setting = setting.copyWith(
          course_study: {
            ...setting.course_study,
            courseId: CourseStudy(
              topic_finish: {topicId: true},
              is_finish: progress == 1,
              progress: progress,
            ),
          },
          last_course: courseId,
        );
      }

      final lastStudyDay = setting.last_study_day;

      final streakDay = _updateStreak(lastStudyDay, setting.streak_day);

      setting = setting.copyWith(
        streak_day: streakDay,
        longest_streak: streakDay > setting.longest_streak
            ? streakDay
            : setting.longest_streak,
        last_study_day:  DateTime.now(),
      );

      await UserSettingTable.update(setting);
      Http.put('/app/v1/user_setting', body: setting.toJson());
    }
  }

  static Future<void> updateCourseType(List<String> course_type) async {
    final response = await Http.put('/app/v1/user_setting',
        body: {'course_type': course_type});
    return response;
  }

  static Future<LoginResponse> fakeLogin() async {
    final response = await Http.post(
      '/auth/v1/fake-login',
    );

    return LoginResponse(
      user: UserModel.fromJson(response['data']['user']),
      token: TokenModel.fromJson(response['data']['token']),
    );
  }

  static Future<void> setLastCourse(String courseId) async {
    await Http.put('/app/v1/user_setting', body: {'last_course': courseId});
    var setting = await UserSettingTable.findOne();
    setting = setting!.copyWith(last_course: courseId);
    await UserSettingTable.update(setting);
  }
}

int _updateStreak(DateTime lastStudyDate, int currentStreak) {
  final today = DateTime.now();
  final todayDate = DateTime(today.year, today.month, today.day);
  final lastDate =
      DateTime(lastStudyDate.year, lastStudyDate.month, lastStudyDate.day);

  final difference = todayDate.difference(lastDate).inDays;

  if (difference == 0) {
    // Đã học hôm nay → giữ nguyên
    return currentStreak;
  } else if (difference == 1) {
    // Học liên tiếp → tăng streak
    return currentStreak + 1;
  } else {
    // Bỏ qua >=1 ngày → reset streak
    return 1;
  }
}
