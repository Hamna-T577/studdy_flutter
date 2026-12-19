import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_grp.dart';
class edit_grp extends StatefulWidget {
  final Joke grp;
  const edit_grp({super.key,required this.grp});

  @override
  State<edit_grp> createState() => _edit_grpState();
}


class _edit_grpState extends State<edit_grp> {
  final grp_name=TextEditingController();
  final grp_description=TextEditingController();
  final date=TextEditingController();
  final status=TextEditingController();
@override
void initState() {
    // TODO: implement initState
    super.initState();
    grp_name.text=widget.grp.grp_name;
    grp_description.text=widget.grp.grp_description;
    date.text=widget.grp.date;
    status.text=widget.grp.status;


  }
  @override
  void dispose(){
  grp_name.dispose();
    grp_description.dispose();
    date.dispose();
    status.dispose();
  }
  void editgrp()async{
    SharedPreferences sh=await SharedPreferences.getInstance();
    var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_grp'),

      body:{
        'uid':sh.getString('uid').toString(),
        'grp_name':grp_name.text,
        'grp_description':grp_description.text,
        'date':date.text,
        'status':status.text,

      },);
    var decoded=jsonDecode(data.body);
    if (decoded['status']=='ok'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edited successfully')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Editing failed')));
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("edit grp"),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [
        TextField(controller: grp_name,
        decoration: InputDecoration(
          hintText: 'grp name',
          border: OutlineInputBorder(),
        ),),
        TextField(controller: grp_description,
          decoration: InputDecoration(
            hintText: 'grp_description',
            border: OutlineInputBorder(),
          ),),
        TextField(controller: date,
          decoration: InputDecoration(
            hintText: 'date',
            border: OutlineInputBorder(),
          ),),
        TextField(controller: status,
          decoration: InputDecoration(
            hintText: 'status',
            border: OutlineInputBorder(),
          ),),
        ElevatedButton(onPressed: editgrp

        , child: Text('Edit'))


      ],),),

    );
  }
}
