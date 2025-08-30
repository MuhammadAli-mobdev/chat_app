import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TextBuble extends StatefulWidget {
  const TextBuble({super.key, required this.message});
  final Message message;

  @override
  State<TextBuble> createState() => _TextBubleState();
}

class _TextBubleState extends State<TextBuble> {
  bool showDate = false;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                showDate = !showDate;
              });
            },
            child: Container(
              margin: EdgeInsets.only(left: 12, right: 64, top: 16),
              padding: EdgeInsets.only(
                left: 12,
                top: 12,
                bottom: 12,
                right: 18,
              ),
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16),
                  topLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),

              child: Text(
                widget.message.text,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          if (showDate) ...[
            Text(DateFormat('   hh:mm a').format(widget.message.createdAt)),
          ],
        ],
      ),
    );
  }
}

