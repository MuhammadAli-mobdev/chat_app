import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:chat_app/widgets/text_buble.dart';
import 'package:chat_app/widgets/text_buble_from_friend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ChatView extends StatelessWidget {
  ChatView({super.key});
  static String id = 'ChatView';
  final _listVeiwController = ScrollController();
  final TextEditingController _controller = TextEditingController();
  var messagesCollection = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );
  @override
  Widget build(BuildContext context) {
    String email = ModalRoute.of(context)!.settings.arguments as String;
    return StreamBuilder(
      stream: messagesCollection
          .orderBy(kMessagesCollectionCreatedAtField, descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messages = [];
          for (var i = 0; i < snapshot.data!.docs.length; i++) {
            messages.add(Message.fromjson(snapshot.data!.docs[i]));
          }

          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kLogoPath, height: 50),
                  Text(
                    'Chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Pacifico',
                    ),
                  ),
                ],
              ),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: _listVeiwController,
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      return messages[index].id == email
                          ? TextBuble(message: messages[index])
                          : TextBubleFromFriend(message: messages[index]);
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (value) {
                      FocusScope.of(context).unfocus();
                      messagesCollection.add({
                        kMessagesCollectionMessageField: value,
                        kMessagesCollectionCreatedAtField: DateTime.now(),
                        kMessagesCollectionIDField: email,
                      });
                      _listVeiwController.animateTo(
                        _listVeiwController.position.minScrollExtent,
                        duration: Duration(seconds: 1),
                        curve: Curves.easeIn,
                      );
                      _controller.clear();
                    },
                    cursorColor: kPrimaryColor,
                    decoration: InputDecoration(
                      hint: Text('Message...'),
                      suffixIcon: IconButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                          messagesCollection.add({
                            kMessagesCollectionMessageField: _controller.text,
                            kMessagesCollectionCreatedAtField: DateTime.now(),
                            kMessagesCollectionIDField: email,
                          });
                          _listVeiwController.animateTo(
                            _listVeiwController.position.minScrollExtent,
                            duration: Duration(seconds: 1),
                            curve: Curves.easeIn,
                          );
                          _controller.clear();
                        },
                        icon: Icon(Icons.send_rounded),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Text("loading");
        }
      },
    );
  }
}
