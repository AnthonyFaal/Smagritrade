import 'package:client/src/shared/constants.dart';
import 'package:flutter/material.dart';

class MessagesPage extends StatefulWidget {
  @override
  _MessagesPageState createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  List<Message> messages = [
    Message(sender: 'Replier', text: 'Hello! How can I assist you?'),
    Message(sender: 'User', text: 'Hi! I have a question.'),
    Message(sender: 'User', text: 'Can you help me with this issue?'),
    Message(sender: 'Replier', text: 'Of course! Please provide more details.'),
  ];

  TextEditingController messageController = TextEditingController();

  void sendMessage(String message) {
    setState(() {
      messages.add(Message(sender: 'User', text: message));
    });
    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background_color,
      appBar: AppBar(
        elevation: 0,
       iconTheme: IconThemeData(color: Colors.black,size: 30),
        backgroundColor: Colors.white,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Charles',
            style: TextStyle(
             color: Colors.black
            ),),
            Row(
              children: [
                Text("Farm assistant",
                 style: TextStyle(
             color: Color.fromARGB(255, 101, 101, 101)
            ),),
                SizedBox(width: 2,),
                CircleAvatar(
                  radius: 13,
                  backgroundColor: primaryColor,
                  child: Icon(Icons.check, ))
              ],
            )
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 20,),
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (context, index) {
                Message message = messages[index];
                bool isUserMessage = message.sender == 'User';

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  alignment: isUserMessage ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(

                      color: isUserMessage ? Color.fromARGB(255, 69, 174, 71) : Color.fromARGB(255, 179, 179, 179),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      message.text,
                      style: TextStyle(
                        color: isUserMessage ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    String message = messageController.text.trim();
                    if (message.isNotEmpty) {
                      sendMessage(message);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Message {
  final String sender;
  final String text;

  Message({required this.sender, required this.text});
}