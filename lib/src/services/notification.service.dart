import 'package:core/core.dart';
import 'package:invest_cal/src/models/notification/model.dart';


class NotificationService {
  static Future<List<NotificationModel>> getNotifications() async {
    return [
      NotificationModel(
        id: "1",
        type: NotificationType.like,
        fromUser: UserModel(
          id: "1",
          full_name: "John Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: true,
        createdAt: DateTime.now(),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.comment,
        fromUser: UserModel(
          id: "1",
          full_name: "John Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: false,
        createdAt: DateTime.now(),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.accept,
        fromUser: UserModel(
          id: "1",
          full_name: "John Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: true,
        createdAt: DateTime.now(),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.request,
        fromUser: UserModel(
          id: "1",
          full_name: "John Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: false,
        createdAt: DateTime.now(),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.reject,
        fromUser: UserModel(
          id: "1",
          full_name: "John Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: false,
        createdAt: DateTime.now(),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.post,
        fromUser: UserModel(
          id: "1",
          full_name: "Ngô Thanh Thanh",
          avatar: "https://i.pravatar.cc/100",
        ),
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: false,
        createdAt: DateTime.now(),
        // post: Post(
        //   id: "1",
        //   title:
        //       "Thư gửi ngày chúng mình về chung một nhà, cảm ơn anh vì đã lo lắng cho em, em cũng rất lo lắng cho anh, em cũng rất yêu anh",
        //   content:
        //       "Cảm ơn anh vì đã lo lắng cho em, em cũng rất lo lắng cho anh, em cũng rất yêu anh",
        //   createdAt: DateTime.now(),
        // ),
      ),
      NotificationModel(
        id: "1",
        type: NotificationType.celebrate,
        toUser: UserModel(
          id: "2",
          full_name: "Jane Doe",
          avatar: "https://i.pravatar.cc/300",
        ),
        isRead: false,
        createdAt: DateTime.now(),
        // post: Post(
        //   id: "1",
        //   title:
        //       "Ngày kỷ niệm về chung 1 nhà",
        //   content:
        //       "Cảm ơn anh vì đã lo lắng cho em, em cũng rất lo lắng cho anh, em cũng rất yêu anh",
        //   createdAt: DateTime.now(),
        // ),
      ),
    ];
  }
}
