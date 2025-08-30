import 'package:chat_app/constants.dart';

class Message {
  final String text;
  final DateTime createdAt;
  final String id;

  Message({required this.id, required this.text, required this.createdAt});

  factory Message.fromjson(jsonData) {
    return Message(
      text: jsonData[kMessagesCollectionMessageField],
      createdAt: jsonData[kMessagesCollectionCreatedAtField].toDate(),
      id: jsonData[kMessagesCollectionIDField]
    );
  }
}
