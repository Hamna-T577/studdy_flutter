import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_study_plan.dart';
class add_study_plan extends StatefulWidget {
  final String subject;
  const add_study_plan({super.key,required this.subject});

  @override
  State<add_study_plan> createState() => _add_study_planState();
}

class _add_study_planState extends State<add_study_plan> {
  final study_hours=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('add_study plan'),leading: IconButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));

    }, icon: Icon(Icons.arrow_back)),),

    body: Center(child: Column(children: [
      TextField(controller: study_hours,
      decoration: InputDecoration(
        hintText: 'study hrs',
        border: OutlineInputBorder()
      ),),
      ElevatedButton(onPressed: ()async{
        SharedPreferences sh=await SharedPreferences.getInstance();
        var data = await http.post(Uri.parse('${sh.getString('ip')}/add_study_plan'),
        body:{
          'uid':sh.getString('uid').toString(),
          'subject_id':widget.subject,
          'study_hours':study_hours.text,

        },);
        var decoded=jsonDecode(data.body);
        if (decoded['status'] == 'ok') {

          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                  content: Text('AI Study Plan Generated Successfully')
              )
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ViewStudyPlan(
                planId: decoded['plan_id'].toString(),
              ),
            ),
          );

        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('failed to add')));

        }
      }, child: Text('Add'))
    ],),),
    );
  }
}
