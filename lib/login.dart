import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/main.dart';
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

          Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));

        }, child: Text('Login'))
      ],),),
    );
  }
}
