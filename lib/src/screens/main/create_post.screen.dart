import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invest_cal/src/widgets/icon_back.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: SAppBar(
        // height: 40,
        leading: IconBack(icon: CupertinoIcons.xmark),
        title: Text("Tạo bài viết"),
        actions: [
          SButton(
            width: 100,
            disabled: true,
            icon: CupertinoIcons.paperplane_fill,
            child: Text("Post"),
            onTap: () {},
          ),
        ],
        borderBottom: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(Spacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: Spacing.small,
                  children: [
                    SAvatar(url: 'https://i.pravatar.cc/300', size: 32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dang Thuyen Vuong",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          spacing: Spacing.xSmall,
                          children: [
                            Text(
                              "Bài viết công khai",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            Icon(
                              CupertinoIcons.globe,
                              size: 16,
                              color: onSurface.withAlpha(100),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: Spacing.medium),
                TextField(
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    hint: Text(
                      "Tiêu đề bài viết",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                    border: InputBorder.none,
                  ),
                ),
                TextField(
                  autocorrect: false,
                  maxLines: 999,
                  minLines: 5,
                  decoration: InputDecoration(
                    hint: Text(
                      "Nhập nội dung bài viết",
                      style: TextStyle(
                        fontSize: 14,
                        color: onSurface.withAlpha(100),
                      ),
                    ),
                    border: InputBorder.none,
                  ),
                ),
                Wrap(
                  spacing: Spacing.xSmall,
                  runSpacing: Spacing.xSmall,
                  children: [
                    SButton(
                      color: ButtonColor.grey,
                      // size: SSize.small,
                      icon: CupertinoIcons.photo,
                      child: Text("Thêm ảnh / video"),
                      onTap: () {},
                    ),
                    SButton(
                      color: ButtonColor.grey,
                      // size: SSize.small,
                      icon: CupertinoIcons.location,
                      child: Text("Gắn địa điểm"),
                      onTap: () {},
                    ),
                    SButton(
                      color: ButtonColor.grey,
                      // size: SSize.small,
                      icon: CupertinoIcons.heart,
                      child: Text("Cảm xúc"),
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
