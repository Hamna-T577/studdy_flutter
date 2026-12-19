import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_material.dart';
class add_material extends StatefulWidget {
  final String subject;
  const add_material({super.key,required this.subject});

  @override
  State<add_material> createState() => _add_materialState();
}

class _add_materialState extends State<add_material> {
  final material_name=TextEditingController();
  final material_type=TextEditingController();
  final description=TextEditingController();
  final file_path=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text('Add material'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [
        TextField(controller: material_name,
          decoration: InputDecoration(
            hintText: 'material_name',
            border: OutlineInputBorder(),
          ),),
        TextField(controller: material_type,
          decoration: InputDecoration(
            hintText: 'material type',
            border: OutlineInputBorder(),
          ),),
        TextField(controller: file_path,
          decoration: InputDecoration(
              hintText: 'file_path',
              border: OutlineInputBorder()
          ),),
        TextField(controller: description,
          decoration: InputDecoration(
              hintText: ' description',
              border: OutlineInputBorder()
          ),),



        ElevatedButton(onPressed: ()async{
          SharedPreferences sh=await SharedPreferences.getInstance();
          var data = await http.post(Uri.parse('${sh.getString('ip')}/add_material'),
              body:{
                'uid':sh.getString('uid').toString(),
                'subject_id':widget.subject,
                'material_name':material_name.text,
                'material_type':material_type.text,
                'description':description.text,
                'filepath':file_path.text,
              });
          var decoded=jsonDecode(data.body);
          if (decoded['status']=='ok'){

            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added Successfully')));
            Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
          }
          else{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add')));

          }


        }, child: Text('Submit'))

      ],),),

    );

  }
}
