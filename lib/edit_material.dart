import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_material.dart';
class edit_material extends StatefulWidget {
  // final Joke subject;
  final Joke material;
  const edit_material({super.key,required this.material});

  @override
  State<edit_material> createState() => _edit_materialState();
}

class _edit_materialState extends State<edit_material> {
  final material_name=TextEditingController();
  final material_type=TextEditingController();
  final description=TextEditingController();
  final filepath=TextEditingController();
  final date=TextEditingController();
  @override
  void initState(){
    super.initState();
    material_name.text=widget.material.material_name;
    material_type.text=widget.material.material_type;
    description.text=widget.material.description;
    filepath.text=widget.material.filepath;
    date.text=widget.material.date;


  }
  @override
  void dispose(){
    material_name.dispose();
    material_type.dispose();
    description.dispose();
    filepath.dispose();
    date.dispose();
    super.dispose();

  }

  void editmaterial()async{
    SharedPreferences sh=await SharedPreferences.getInstance();
    var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_material'),

        body:{
      'uid':sh.getString('uid').toString(),
          'material_id':widget.material.id,
          'material_name':material_name.text,
          'material_type':material_type.text,
          'filepath':filepath.text,
          'description':description.text,
          'date':date.text,


    },);
    var decoded=jsonDecode(data.body);
    if(decoded['status']=='ok'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edited successfully')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("editing failed")));
    }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit material'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),
      body: Center(child: Column(children: [
        TextField(controller: material_name,
        decoration: InputDecoration(
          hintText: "material name",
          border: OutlineInputBorder()
        ),),
        TextField(controller: material_type,
          decoration: InputDecoration(
              hintText: "material_type ",
              border: OutlineInputBorder()
          ),),
        TextField(controller: description,
          decoration: InputDecoration(
              hintText: "description ",
              border: OutlineInputBorder()
          ),),
        TextField(controller: filepath,
          decoration: InputDecoration(
              hintText: "filepath ",
              border: OutlineInputBorder()
          ),),
        TextField(controller: date,
          decoration: InputDecoration(
              hintText: "date ",
              border: OutlineInputBorder()
          ),),
        ElevatedButton(onPressed: editmaterial
        , child: Text("edit"))






      ],),),


    );
  }
}
