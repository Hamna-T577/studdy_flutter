import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/view_joined_grps.dart';

import 'userhome.dart';



class MyChatPage extends StatefulWidget {
  final String group_table_id;
  final String owner_id;
  const MyChatPage({super.key, required this.title,required this.group_table_id,required this.owner_id});



  final String title;

  @override
  State<MyChatPage> createState() => _MyChatPageState();
}

class ChatMessage {
  String messageContent;
  String messageType;

  ChatMessage({required this.messageContent, required this.messageType});
}

class _MyChatPageState extends State<MyChatPage> {
  int _counter = 0;
  String name = "";
  bool _isD = false;

  @override
  void dispose() {
    // TODO: implement dispose
    _isD = true;
    super.dispose();
  }
  _MyChatPageState() {
      Timer.periodic(Duration(seconds: 2), (_) {
        if(_isD==false){
        view_message();
    }
      });
  }

  List<ChatMessage> messages = [];

  void _incrementCounter() {
    setState(() {

      _counter++;
    });
  }

  TextEditingController te_message = TextEditingController();

  List<String> from_id_ = <String>[];
  List<String> to_id_ = <String>[];
  List<String> message_ = <String>[];
  List<String> date_ = <String>[];
  // List<String> time_ = <String>[];

  Future<void> view_message() async {
    final pref = await SharedPreferences.getInstance();
    name = "Hello" ;pref.getString("name").toString();


    List<String> from_id = <String>[];
    List<String> to_id = <String>[];
    List<String> message = <String>[];
    List<String> date = <String>[];
    // List<String> time = <String>[];

    try {
      final pref = await SharedPreferences.getInstance();
      var data = await http.post(Uri.parse('${pref.getString('ip')}/user_viewchat'),

      //     String urls = pref.getString('url').toString();
      // String url = '$urls/user_viewchat/';

       body: {
        'group_table_id':widget.group_table_id,
        'from_id': pref.getString("uid").toString(),
        'to_id': pref.getString("owner_id").toString()
      });
      var jsondata = json.decode(data.body);
      String status = jsondata['status'];
      print(status);

      var arr = jsondata["data"];
      print(arr);


      messages.clear();


      for (int i = 0; i < arr.length; i++) {
        from_id.add(arr[i]['from'].toString());
        to_id.add(arr[i]['to'].toString());
        message.add(arr[i]['msg']);
        date.add(arr[i]['date'].toString());
        // time.add(arr[i]['date'].toString());

        if (pref.getString("uid").toString() == arr[i]['from'].toString()) {
          messages.add(ChatMessage(
              messageContent: arr[i]['msg'], messageType: "sender"));
        } else {
          messages.add(ChatMessage(
              messageContent: arr[i]['msg'], messageType: "receiver"));
        }
      }


      setState(() {
        from_id_ = from_id;
        to_id_ = to_id;
        message_ = message;
        date_ = date;
        // time_ = time;

        messages = messages;
      });

      print(status);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {

    return WillPopScope(
      onWillPop: () async{
        Navigator.push(context, MaterialPageRoute(builder: (context) =>user_home(),));
        return true;
      },
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 228, 213, 231),

        appBar: AppBar(title: Text('chat'),leading: IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>view_joined_grp()));
        }, icon: Icon(Icons.arrow_back)),
          ),
        body: Stack(
          children: <Widget>[
            ListView.builder(
              itemCount: messages.length,
              shrinkWrap: true,
              padding: EdgeInsets.only(top: 10, bottom: 50),
              physics: ScrollPhysics(),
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
                            : Colors.blue[200]),
                      ),
                      padding: EdgeInsets.all(16),
                      child: Text(
                        messages[index].messageContent,
                        style: TextStyle(fontSize: 15),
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
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: Colors.cyan,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      child: TextField(
                        controller: te_message,
                        decoration: InputDecoration(
                            hintText: "Write message...",
                            hintStyle: TextStyle(color: Colors.black54),
                            border: InputBorder.none),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    FloatingActionButton(
                      onPressed: () async {
                        String fid = "";
                        String toid = "";
                        String message = te_message.text.toString();

                        /////
                        try {
                          final pref = await SharedPreferences.getInstance();
                          var data = await http.post(Uri.parse('${pref.getString('ip')}/user_sendchat'),

                          //     String ip = pref.getString("url").toString();
                          //
                          // String url = ip + "/user_sendchat/";

                           body: {
                            'message': message,
                            'group_table_id':widget.group_table_id,
                            'from_id': pref.getString("uid").toString(),
                            'to_id': widget.owner_id,
                          });
                          print("SEND STATUS CODE: ${data.statusCode}");
                          print("SEND RESPONSE BODY: ${data.body}");
                          var jsondata = json.decode(data.body);
                          String status = jsondata['status'];
                          if (status == 'ok') {
                            te_message.clear();
                            await view_message();
                          } else {
                            print(jsondata);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Message sending failed')),
                            );
                          }

                          print("");
                        } catch (e) {
                          print("Error ------------------- " + e.toString());
                          //there is error during converting file image to base64 encoding.
                        }
                        ////

                        // print("Hiiiiii");
                        //
                        // setState(() {
                        //
                        //   List<ChatMessage> messages1= messages;
                        //   messages1.add(ChatMessage(messageContent: "Hello, Fadhil", messageType: "receiver"));
                        //   setState(() {
                        //
                        //     messages=messages1;
                        //   });
                        //
                        // });
                      },
                      child: Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 18,
                      ),
                      backgroundColor: Colors.cyan,
                      elevation: 0,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // This trailing comma makes auto-formatting nicer for build methods.
      ),
    );
  }
}
