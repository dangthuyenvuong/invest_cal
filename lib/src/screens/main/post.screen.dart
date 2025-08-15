import 'package:core/core.dart';
import 'package:core/widgets/app_bar.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SAppBar(
        leading: SIconButton(
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.chevron_left, color: Colors.white),
        ),
        title: Text("Post"),
        actions: [
          SIconButton(
            onTap: () {},
            child: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
      body: Center(child: Text('Post')),
    );
  }
}
