import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
class change_password extends StatefulWidget {
  const change_password({super.key});

  @override
  State<change_password> createState() => _change_passwordState();
}

class _change_passwordState extends State<change_password> {
  final current_password=TextEditingController();
  final new_password=TextEditingController();
  final confirm_password=TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('change password'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),

      body: Center(child: Column(children: [
        TextField(controller: current_password,
        decoration: InputDecoration(
          hintText: "current password",
          border: OutlineInputBorder()
        ),),
        TextField(controller: new_password,
          decoration: InputDecoration(
              hintText: " new_password",
              border: OutlineInputBorder()
          ),),
        TextField(controller: confirm_password,
          decoration: InputDecoration(
              hintText: " confirm_password",
              border: OutlineInputBorder()
          ),),
        ElevatedButton(onPressed: () async {
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/change_password_user'),
              body:{
            'uid':sh.getString('uid').toString(),
            'current_password':current_password.text,
                'new_password':new_password.text,
                'confirm_password':confirm_password.text,
          },);
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
          }
          else{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("not changed")));
          }
        }, child: Text('Change')),


      ],),),



    );
  }
}
