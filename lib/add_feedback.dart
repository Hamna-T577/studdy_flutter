import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
class feedback extends StatefulWidget {
  const feedback({super.key});

  @override
  State<feedback> createState() => _feedbackState();
}

class _feedbackState extends State<feedback> {
  final feedback=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Feedback'),),
      body: Center(child: Column(children: [
        TextField(controller: feedback,
        decoration: InputDecoration(
          hintText: 'feedback',
          border: OutlineInputBorder()
        ),
        ),
        ElevatedButton(onPressed: ()async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_feedback'),

              body:{
            'uid':sh.getString('uid').toString(),
            'feedback':feedback.text,

          });
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully added feedback')));
            Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
          }
        }, child: Text('Submit'))
      ],),),
    );
  }
}
