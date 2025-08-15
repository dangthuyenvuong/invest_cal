import 'dart:math';

import 'package:core/core.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/models/notification/model.dart';
import 'package:invest_cal/src/services/notification.service.dart'
    as notiService;
import 'package:timeago/timeago.dart' as timeago;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<NotificationModel> notifications = [];

  @override
  void initState() {
    super.initState();
    notiService.NotificationService.getNotifications().then((value) {
      setState(() {
        notifications = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    return Scaffold(
      appBar: SAppBar(
        padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
        title: Text("Notification"),
        actions: [
          SIconButton(
            bgColor: onSurface.withAlpha(20),
            child: Icon(CupertinoIcons.ellipsis, size: 20),
            onTap: () {
              Modal.showBottomSheet(
                context: context,
                size: 0.3,
                builder: (context, scrollController) => Column(
                  children: [
                    SizedBox(height: Spacing.medium),
                    SMenu(
                      backgroundColor: Colors.transparent,
                      textStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      iconTheme: IconThemeData(
                        size: 16,
                        color: onSurface.withAlpha(150),
                      ),
                      children: [
                        ActionSheet(
                          title: Text(
                            "Đánh dấu tất cả là đã đọc",
                            style: TextStyle(fontSize: 14),
                          ),
                          icon: Icon(CupertinoIcons.book_fill),
                        ),
                        ActionSheet(
                          title: Text(
                            "Xóa tất cả thông báo",
                            style: TextStyle(fontSize: 14),
                          ),
                          icon: Icon(CupertinoIcons.xmark),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.delayed(Duration(seconds: 2));
            throw Exception("test");
            // await notiService.NotificationService.getNotifications();
          },
          color: Colors.red,
          triggerMode: RefreshIndicatorTriggerMode.onEdge,
          backgroundColor: bg,

          child: false
              ? Center(
                  child: Empty(
                    icon: Icon(
                      CupertinoIcons.bell_slash_fill,
                      size: 100,
                      color: onSurface.withAlpha(150),
                    ),
                    title: "No notifications",
                    description: "You don't have any notifications",
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Spacing.medium,
                          vertical: Spacing.small,
                        ),
                        child: Text(
                          "Today",
                          style: TextStyle(
                            fontSize: 16,
                            color: onSurface.withAlpha(150),
                          ),
                        ),
                      ),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: notifications.length,
                        itemBuilder: (context, index) {
                          final notification = notifications[index];
                          return NotificationItem(notification: notification);
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Spacing.medium,
                          vertical: Spacing.small,
                        ),
                        child: Text(
                          "Cũ hơn",
                          style: TextStyle(
                            fontSize: 16,
                            color: onSurface.withAlpha(150),
                          ),
                        ),
                      ),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: notifications.length,
                        itemBuilder: (context, index) {
                          final notification = notifications[index];
                          return NotificationItem(notification: notification);
                        },
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class NotificationItem extends StatefulWidget {
  const NotificationItem({super.key, required this.notification});
  final NotificationModel notification;

  @override
  State<NotificationItem> createState() => _NotificationItemState();
}

class _NotificationItemState extends State<NotificationItem> {
  bool isDismissed = false;
  double progress = 0;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    final avatar = _buildAvatar(context);
    final content = _buildContent(context);
    final iconDismissed = Container(
      color: Colors.red,
      alignment: Alignment.center,
      child: Icon(CupertinoIcons.trash, color: Colors.white),
    );

    return Dismissible(
      key: Key(widget.notification.id.toString()),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        // notiService.NotificationService.deleteNotification(notification.id);
      },
      // confirmDismiss: (direction) async {
      //   return false;
      // },
      // onUpdate: (details) {
      //   print(details.reached);
      // } ,

      // dragStartBehavior: DragStartBehavior.down,
      // resizeDuration: Duration(milliseconds: 100),
      // onResize: () {
      //   print("onResize");
      // },
      // movementDuration: Duration(milliseconds: 100),
      background: Container(
        alignment: Alignment.centerRight,
        child: isDismissed
            ? FractionallySizedBox(widthFactor: progress, child: iconDismissed)
            : AspectRatio(aspectRatio: 1, child: iconDismissed),
      ),
      // secondaryBackground: Container(
      //   alignment: Alignment.centerLeft,
      //   child: Container(
      //     color: Colors.blue,
      //     alignment: Alignment.center,
      //     child: Icon(CupertinoIcons.trash, color: Colors.white),
      //   ),
      // ),
      // confirmDismiss: (direction) async {
      //   return false;
      // },
      behavior: HitTestBehavior.opaque,
      onUpdate: (details) {
        setState(() {
          isDismissed = details.reached;
          progress = details.progress;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.medium,
          vertical: Spacing.small,
        ),
        color: widget.notification.isRead
            ? Colors.transparent
            : primaryColor.withAlpha(30),
        child: Row(
          spacing: Spacing.medium,
          children: [
            if (avatar != null) avatar,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xSmall,
                children: [
                  if (content != null) content,
                  if (widget.notification.createdAt != null)
                    Text(
                      timeago.format(widget.notification.createdAt),
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
            SIconButton(
              child: Icon(
                CupertinoIcons.ellipsis,
                size: 20,
                color: onSurface.withAlpha(150),
              ),
              onTap: () {
                Modal.showBottomSheet(
                  context: context,
                  builder: (context, scrollController) => Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: Spacing.medium,
                          horizontal: Spacing.medium,
                        ),
                        child: Row(
                          spacing: Spacing.medium,
                          children: [
                            if (avatar != null) avatar,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [if (content != null) content],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: onSurface.withAlpha(30)),
                      SMenu(
                        backgroundColor: Colors.transparent,
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        iconTheme: IconThemeData(
                          size: 16,
                          color: onSurface.withAlpha(150),
                        ),
                        children: [
                          ActionSheet(
                            title: Text(
                              "Xóa thông báo này",
                              style: TextStyle(fontSize: 14),
                            ),
                            icon: Icon(CupertinoIcons.trash),
                          ),
                          ActionSheet(
                            title: Text(
                              "Tắt thông báo về loại tin nhắn này",
                              style: TextStyle(fontSize: 14),
                            ),
                            subtitle: Text(
                              "Bạn sẽ không nhận được thông báo về loại tin nhắn này",
                              style: TextStyle(fontSize: 12),
                            ),
                            icon: Icon(CupertinoIcons.xmark),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildAvatar(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    if (widget.notification.type == NotificationType.celebrate) {
      return Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: primaryColor.withAlpha(30),
          borderRadius: BorderRadius.circular(999),
        ),
        child: HeartBeatEffect(
          // duration: kThemeAnimationDuration,
          child: Icon(CupertinoIcons.heart_fill, size: 25, color: Colors.pink),
        ),
      );
    }

    if (widget.notification.fromUser?.avatar != null) {
      return SAvatar(
        url: widget.notification.fromUser!.avatar!,
        size: 50,
        action: Container(
          padding: EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(
            CupertinoIcons.xmark,
            color: Colors.white,
            size: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return null;
  }

  Widget? _buildContent(BuildContext context) {
    if (widget.notification.type == NotificationType.request)
      return Text.rich(
        TextSpan(
          children: [
            _Bold(widget.notification.fromUser?.full_name ?? ""),
            _Text(" sent you a request"),
          ],
        ),
      );
    if (widget.notification.type == NotificationType.comment)
      return Text.rich(
        TextSpan(
          children: [
            _Bold(widget.notification.fromUser?.full_name ?? ""),
            _Text(" commented on your post"),
          ],
        ),
      );
    if (widget.notification.type == NotificationType.like)
      return Text.rich(
        TextSpan(
          children: [
            _Bold(widget.notification.fromUser?.full_name ?? ""),
            _Text(" liked your post"),
          ],
        ),
      );
    if (widget.notification.type == NotificationType.reject)
      return Text.rich(
        TextSpan(
          children: [
            _Bold(widget.notification.fromUser?.full_name ?? ""),
            _Text(" rejected your request"),
          ],
        ),
      );
    if (widget.notification.type == NotificationType.accept)
      return Text.rich(
        TextSpan(
          children: [
            _Bold(widget.notification.fromUser?.full_name ?? ""),
            _Text(" accepted your request"),
          ],
        ),
      );
    // if (widget.notification.type == NotificationType.post)
    //   return Text.rich(
    //     maxLines: 3,
    //     overflow: TextOverflow.ellipsis,
    //     TextSpan(
    //       children: [
    //         _Bold(widget.notification.fromUser?.full_name ?? ""),
    //         _Text(' posted a new post: "${widget.notification.post?.title}"'),
    //       ],
    //     ),
    //   );
    // if (widget.notification.type == NotificationType.celebrate)
    //   return Text.rich(
    //     maxLines: 3,
    //     overflow: TextOverflow.ellipsis,
    //     TextSpan(
    //       children: [
    //         _Text('Bạn có biết hôm nay là ngày gì không? '),
    //         _Bold('"${widget.notification.post?.title}"'),
    //       ],
    //     ),
    //   );
    return null;
  }
}

TextSpan _Bold(String text) {
  return TextSpan(
    text: text,
    style: TextStyle(fontWeight: FontWeight.bold),
  );
}

TextSpan _Text(String text) {
  return TextSpan(text: text);
}
