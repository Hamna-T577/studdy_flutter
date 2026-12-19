import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/main.dart';
import 'package:studdy/register.dart';
import 'package:studdy/userhome.dart';

import 'forgotpass.dart';
class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final username=TextEditingController();
  final password=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>first()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [
        TextField(controller: username,
        decoration: InputDecoration(
          hintText: 'Username',
          border: OutlineInputBorder()
        ),),
        TextField(controller: password,
          decoration: InputDecoration(
              hintText: 'Password',
              border: OutlineInputBorder()
          ),),
        ElevatedButton(onPressed: () async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/user_login'),
          body: {
            'username':username.text,
            'password':password.text,
          },);
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            SharedPreferences sh=await SharedPreferences.getInstance();
            await sh.setString('uid', decoded['uid'].toString());
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('loginned suggessfully')));
            Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));

          }

          else if(decoded['status']=='Not registered'){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Not registered')));
          }
          else if(decoded['status']=='Enter correct data'){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter correct data')));
          }

          else{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter data')));
          }


        }, child: Text('Login')),
        ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>register()));
        }, child: Text("Register")),
        ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>forgotpass()));

        }, child: Text('Forgot password'))

      ],),),
    );
  }
}
