import 'package:flutter/material.dart';

class SettingBottomSheet extends StatelessWidget {
  const SettingBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            "DCA Calculator Setting",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Divider(height: 1, color: Colors.grey),
          
        ],
      ),
    );
  }
}
