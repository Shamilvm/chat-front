import 'package:flutter/material.dart';

class ChatDetailPage extends StatefulWidget {
  @override
  _ChatDetailPageState createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  List<ChatMessage> messages = [
    ChatMessage(
        messageContent: "Hello, How are you ?",
        messageType: "receiver",
        messageTime: "9:15 PM"),
    ChatMessage(
        messageContent: "Hey, I am fine ",
        messageType: "sender",
        messageTime: "9:32 PM"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        flexibleSpace: SafeArea(
          child: Container(
            padding: EdgeInsets.only(right: 16),
            child: Row(
              children: <Widget>[
                // IconButton(
                //   onPressed: () {
                //     Navigator.pop(context);
                //   },
                //   icon: Icon(
                //     Icons.arrow_back,
                //     color: Colors.black,
                //   ),
                // ),
                SizedBox(
                  width: 15,
                ),
                CircleAvatar(
                  // backgroundImage: NetworkImage(
                  //     "<https://x.com/AbGeorge_/status/1782416802837934264>"),
                  maxRadius: 20,
                ),
                SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Shamil",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Text(
                        "Online",
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                // Icon(
                //   Icons.phone,
                //   color: Colors.black54,
                // ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: <Widget>[
          ListView.builder(
            itemCount: messages.length,
            padding: EdgeInsets.only(top: 10, bottom: 10),
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding:
                    EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
                child: Align(
                  alignment: (messages[index].messageType == "receiver"
                      ? Alignment.topLeft
                      : Alignment.topRight),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: (messages[index].messageType == "receiver"
                          ? Colors.grey.shade200
                          : Colors.green[300]),
                    ),
                    padding: EdgeInsets.only(
                        left: 14, right: 14, top: 10, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(messages[index].messageContent,
                            style: TextStyle(fontSize: 15)),
                        SizedBox(
                          height: 2,
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.end,
                        // children: [
                        Text(
                          messages[index].messageTime,
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 10),
                        ),
                        // ],
                        // ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              padding: EdgeInsets.only(left: 10, bottom: 10, top: 10),
              height: 60,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: <Widget>[
                  // GestureDetector(
                  //   onTap: () {},
                  //   child: Icon(
                  //     Icons.tag_faces,
                  //     color: Colors.black54,
                  //     size: 30,
                  //   ),
                  // ),
                  SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                          hintText: "Message...",
                          hintStyle: TextStyle(color: Colors.black54),
                          border: InputBorder.none),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  // GestureDetector(
                  //   onTap: () {},
                  //   child: Icon(
                  //     Icons.attach_file,
                  //     color: Colors.black54,
                  //     size: 25,
                  //   ),
                  // ),
                  // SizedBox(
                  //   width: 15,
                  // ),
                  // GestureDetector(
                  //   onTap: () {},
                  //   child: Icon(
                  //     Icons.photo_camera,
                  //     color: Colors.black54,
                  //     size: 25,
                  //   ),
                  // ),
                  // SizedBox(
                  //   width: 15,
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(
                          Icons.keyboard_voice,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                    ),
                  ),
                  // FloatingActionButton(
                  //   onPressed: (){},
                  //   child: Icon(Icons.keyboard_voice,color: Colors.white,size: 18,),
                  //   backgroundColor: Colors.green,
                  //   elevation: 0,
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class ChatMessage{
  String messageContent;
  String messageType;
  String messageTime;
  ChatMessage({required this.messageContent, required this.messageType,required this.messageTime});
}
