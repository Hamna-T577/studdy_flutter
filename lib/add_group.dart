import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_grp.dart';
class add_group extends StatefulWidget {
  const add_group({super.key});

  @override
  State<add_group> createState() => _add_groupState();
}

class _add_groupState extends State<add_group> {
  final grp_name=TextEditingController();
  final grp_description=TextEditingController();
  final grp_status=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Add group'),leading: IconButton(onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home())
      );
    }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [
        TextField(controller: grp_name,
        decoration: InputDecoration(
          hintText: 'grp name',
          border: OutlineInputBorder()
        ),),
        TextField(controller: grp_description,
          decoration: InputDecoration(
              hintText: 'grp description',
              border: OutlineInputBorder()
          ),),
        TextField(controller: grp_status,
          decoration: InputDecoration(
              hintText: 'grp_status',
              border: OutlineInputBorder()
          ),),
        ElevatedButton(onPressed: () async {
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_grp'),

          body:{
            'uid':sh.getString('uid').toString(),
            'grp_name':grp_name.text,
            'grp_description':grp_description.text,
            'status':grp_status.text

          },);
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added successfully')));
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
          }
          else{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add')));
          }

        }, child: Text('Add'))


      ],),),


    );
  }
}
