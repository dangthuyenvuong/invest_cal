// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationImpl _$$NotificationImplFromJson(Map json) =>
    $checkedCreate(r'_$NotificationImpl', json, ($checkedConvert) {
      final val = _$NotificationImpl(
        id: $checkedConvert('id', (v) => v as String),
        type: $checkedConvert(
          'type',
          (v) => $enumDecode(_$NotificationTypeEnumMap, v),
        ),
        fromUser: $checkedConvert(
          'fromUser',
          (v) => v == null
              ? null
              : UserModel.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        toUser: $checkedConvert(
          'toUser',
          (v) => UserModel.fromJson(Map<String, dynamic>.from(v as Map)),
        ),
        isRead: $checkedConvert('isRead', (v) => v as bool),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => const DateTimeConverter().fromJson(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$$NotificationImplToJson(_$NotificationImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'fromUser': instance.fromUser?.toJson(),
      'toUser': instance.toUser.toJson(),
      'isRead': instance.isRead,
      'createdAt': const DateTimeConverter().toJson(instance.createdAt),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.like: 'like',
  NotificationType.comment: 'comment',
  NotificationType.request: 'request',
  NotificationType.reject: 'reject',
  NotificationType.accept: 'accept',
  NotificationType.post: 'post',
  NotificationType.celebrate: 'celebrate',
};
