import 'package:chatapps/app/service/auth.dart';
import 'package:chatapps/app/service/chat.dart';
import 'package:chatapps/app/widgets/myChatBubble.dart';
import 'package:chatapps/app/widgets/myTextfieldChat.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/chat_page_controller.dart';

class ChatPageView extends StatefulWidget {
  final String receiverEmail;
  final String receiverID;

  ChatPageView({required this.receiverEmail, required this.receiverID});

  @override
  State<ChatPageView> createState() => _ChatPageViewState();
}

class _ChatPageViewState extends State<ChatPageView> {
  TextEditingController messageC = TextEditingController();

  final ChatService chatService = ChatService();

  final AuthService authService = AuthService();

  // for textfield nodee
  ScrollController scrollC = ScrollController();

  FocusNode myFocusNode = FocusNode();

  @override
  void initState() {
    myFocusNode.addListener(() {
      if (myFocusNode.hasFocus) {
        // delay keyboard show
        // them amount of remaining
        // then scroll down

        Future.delayed(
          const Duration(milliseconds: 500),
          () => scrollDown(),
        );
      }
    });
    Future.delayed(
      Duration(milliseconds: 500),
      () => scrollDown(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    myFocusNode.dispose();
    messageC.dispose();
  }

  void scrollDown() {
    scrollC.animateTo(
      scrollC.position.maxScrollExtent,
      duration: Duration(seconds: 1),
      curve: Curves.fastOutSlowIn,
    );
  }

  // send message
  void sendMessage() async {
    // if there something inside the text field
    if (messageC.text.isNotEmpty) {
      // send messages
      await chatService.sendMessage(widget.receiverID, messageC.text);

      // clear text
      messageC.clear();
      scrollDown();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      appBar: AppBar(
        title: Text(widget.receiverEmail),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // display all messages
          Expanded(
            child: _buildMessageList(),
          ),

          // user input
          _buildUserInput(context),
        ],
      ),
    );
  }

  // build messages list
  Widget _buildMessageList() {
    String senderID = authService.getCurrentUser()!.uid;
    return StreamBuilder(
      stream: chatService.getMessage(widget.receiverID, senderID),
      builder: (context, snapshot) {
        // if error
        if (snapshot.hasError) {
          return Text("Error..");
        }
        // loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading....");
        }
        // return listview
        return ListView(
          controller: scrollC,
          children:
              snapshot.data!.docs.map((doc) => _buildMessageItem(doc)).toList(),
        );
      },
    );
  }

  // build message item
  Widget _buildMessageItem(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

    // is current user
    bool isCurrentUser = data["senderID"] == authService.getCurrentUser()!.uid;

    // align message to the right is curren user, otherwise left
    var aligment = isCurrentUser ? Alignment.centerRight : Alignment.centerLeft;

    return Container(
      alignment: aligment,
      child: Column(
        crossAxisAlignment:
            isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          MyBubbleChat(message: data["message"], isCurrentUser: isCurrentUser)
        ],
      ),
    );
  }

  // build user input
  Widget _buildUserInput(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        children: [
          // textfield
          Expanded(
            child: MyTextFieldChat(
              focusNode: myFocusNode,
              title: "type a messages",
              obs: false,
              controller: messageC,
            ),
          ),

          // send button
          Container(
            margin: EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: sendMessage,
              icon: Icon(
                Icons.arrow_upward,
                color: Theme.of(context).colorScheme.tertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
