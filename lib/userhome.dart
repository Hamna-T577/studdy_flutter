import 'package:flutter/material.dart';
import 'package:studdy/add_feedback.dart';
import 'package:studdy/add_group.dart';
import 'package:studdy/add_study_plan.dart';
import 'package:studdy/change_password.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/view_grp.dart';
import 'package:studdy/view_material.dart';
import 'package:studdy/view_study_plan.dart';
import 'package:studdy/view_subject.dart';
import 'package:studdy/view_tips.dart';

import 'ViewStudyPlan_all.dart';
import 'add_subject.dart';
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
          ListTile(title: Text('view tips'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_tips()));
          },),
          ListTile(title: Text('add subject'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_subject()));
          },),
          ListTile(title: Text('view subject'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_subject()));
          },),
          ListTile(title: Text('view material'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
          },),
          ListTile(title: Text('add grp'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>add_group()));
          },),
          ListTile(title: Text('view grp'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
          },),
          ListTile(title: Text('view all study plan'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewStudyPlan_all()));
          },),





          ListTile(title: Text('Add Feedback'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>feedback()));
          },),
          ListTile(title: Text('change password'),onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>change_password()));
          },),

        ],),
      ),
    );

  }
}
