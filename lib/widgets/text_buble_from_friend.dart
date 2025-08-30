import 'package:chat_app/models/message.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TextBubleFromFriend extends StatefulWidget {
  const TextBubleFromFriend({super.key, required this.message});
  final Message message;

  @override
  State<TextBubleFromFriend> createState() => _TextBubleFromFriendState();
}

class _TextBubleFromFriendState extends State<TextBubleFromFriend> {
  bool showDate = false;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                showDate = !showDate;
              });
            },
            child: Container(
              margin: EdgeInsets.only(left: 64, right: 12, top: 16),
              padding: EdgeInsets.only(
                left: 12,
                top: 12,
                bottom: 12,
                right: 18,
              ),
              decoration: BoxDecoration(
                color: Color(0xffc7ede6),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16),
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),

              child: Text(
                widget.message.text,
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),

          if (showDate) ...[
            Text(DateFormat('hh:mm a   ').format(widget.message.createdAt)),
          ],
        ],
      ),
    );
  }
}
