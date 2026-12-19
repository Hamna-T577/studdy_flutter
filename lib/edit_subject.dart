import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_subject.dart';
class edit_subject extends StatefulWidget {
  final Joke subject;
  const edit_subject({super.key,required this.subject});


  @override
  State<edit_subject> createState() => _edit_subjectState();
}

class _edit_subjectState extends State<edit_subject> {
  final name=TextEditingController();
  final syllabus=TextEditingController();
  final exam_name=TextEditingController();
  final exam_date=TextEditingController();
  final exam_time=TextEditingController();
@override
  void initState(){
    super.initState();
    name.text=widget.subject.name;
    syllabus.text=widget.subject.syllabus;
    exam_name.text=widget.subject.exam_name;
    exam_date.text=widget.subject.exam_date;
    exam_time.text=widget.subject.exam_time;



  }
  @override
  void dispose(){
    name.dispose();
    syllabus.dispose();
    exam_name.dispose();
    exam_date.dispose();
    exam_time.dispose();
    super.dispose();
  }
  @override
  void editsubject()async{
    SharedPreferences sh=await SharedPreferences.getInstance();
    var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_subject_student'),

        body:{
      'uid':widget.subject.id,
    'name':name.text,
    'syllabus':syllabus.text,
          'exam_name':exam_name.text,
          'exam_date':exam_date.text,
          'exam_time':exam_time.text,

    },);
    var decoded=jsonDecode(data.body);
    if (decoded['status']=='ok'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully edited')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>view_subject()));

    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('failed to edit')));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('edit subject'), leading: IconButton(onPressed: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => user_home()));
      }
        , icon: Icon(Icons.arrow_back),),
      ),

      body: Center(child: Column(children: [
        TextField(controller: name,
        decoration: InputDecoration(
          hintText: "name",
          border: OutlineInputBorder(),
        ),),
        TextField(controller: syllabus,
          decoration: InputDecoration(
            hintText: "syllabus",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: exam_name,
          decoration: InputDecoration(
            hintText: "exam_name",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: exam_date,
          decoration: InputDecoration(
            hintText: "exam_date",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: exam_time,
          decoration: InputDecoration(
            hintText: "exam_time",
            border: OutlineInputBorder(),
          ),),
        ElevatedButton(onPressed: editsubject, child: Text('Edit'))


      ],),),
    );
  }
}
