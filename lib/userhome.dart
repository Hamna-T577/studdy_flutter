import 'package:flutter/material.dart';
import 'package:studdy/change_password.dart';
import 'package:studdy/profile.dart';
class user_home extends StatefulWidget {
  const user_home({super.key});

  @override
  State<user_home> createState() => _user_homeState();
}

class _user_homeState extends State<user_home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('User home'),),
      drawer: Drawer(
        child: Column(children: [
          ListTile(title: Text('userhome'), onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));

          },),
          ListTile(title: Text('profile'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
          },),
          ListTile(title: Text('change password'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>change_password()));
          },),

        ],),
      ),
    );

  }
}
