import 'package:core/core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'model.freezed.dart';
part 'model.g.dart';

enum NotificationType {
  like,
  comment,
  request,
  reject,
  accept,
  post,
  celebrate,
}

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    required NotificationType type,
    UserModel? fromUser,
    required UserModel toUser,
    // Post? post,
    required bool isRead,
    @DateTimeConverter() required DateTime createdAt,
  }) = _Notification;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  const NotificationModel._();
}
