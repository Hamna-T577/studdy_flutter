import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_subject.dart';
class add_subject extends StatefulWidget {
  const add_subject({super.key});

  @override
  State<add_subject> createState() => _add_subjectState();
}

class _add_subjectState extends State<add_subject> {
  final name=TextEditingController();
  final syllabus=TextEditingController();
  final exam_name=TextEditingController();
  final exam_date=TextEditingController();
  final exam_time=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add subject'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),
    body: Center(child: Column(children: [
      TextField(controller: name,
      decoration: InputDecoration(
        hintText: 'name',
        border: OutlineInputBorder(),
      ),),
      TextField(controller: syllabus,
        decoration: InputDecoration(
          hintText: 'syllabus',
          border: OutlineInputBorder(),
        ),),
      TextField(controller: exam_name,
      decoration: InputDecoration(
        hintText: 'Exam name',
        border: OutlineInputBorder()
      ),),
      TextField(controller: exam_date,
        decoration: InputDecoration(
            hintText: 'Exam date',
            border: OutlineInputBorder()
        ),),
      TextField(controller: exam_time,
        decoration: InputDecoration(
            hintText: 'Exam time',
            border: OutlineInputBorder()
        ),),


      ElevatedButton(onPressed: ()async{
        SharedPreferences sh=await SharedPreferences.getInstance();
        var data = await http.post(Uri.parse('${sh.getString('ip')}/add_subject_student'),
        body:{
          'uid':sh.getString('uid').toString(),
          'name':name.text,
        'syllabus':syllabus.text,
          'exam_name':exam_name.text,
          'exam_date':exam_date.text,
          'exam_time':exam_time.text,
        });
        var decoded=jsonDecode(data.body);
        if (decoded['status']=='ok'){

          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added Successfully')));
          Navigator.push(context, MaterialPageRoute(builder: (context)=>view_subject()));
        }
        else{
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add')));

        }


            }, child: Text('Submit'))

    ],),),

    );
  }
}
