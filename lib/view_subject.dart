import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/add_study_plan.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/userhome.dart';

import 'ViewStudyPlan_all.dart';
import 'add_material.dart';
import 'edit_subject.dart';
class view_subject extends StatefulWidget {
  const view_subject({super.key});

  @override
  State<view_subject> createState() => _view_subjectState();
}

class _view_subjectState extends State<view_subject> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";


  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_subject_student"),
        body: {"uid":prefs.getString('uid')}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["name"].toString(),
        joke["syllabus"].toString(),
        joke["subject_id"].toString(),

        joke["exam_name"].toString(),
        joke["exam_date"].toString(),
        joke["exam_time"].toString(),



      );
      jokes.add(newJoke);
    }
    return jokes;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('view subject'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back),),

      ),




      body:

      Column(
        children: [



          Expanded(
            child: FutureBuilder(
              future: _getJokes(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {

                if (snapshot.data == null) {
                  return Container(
                    child: Center(
                      child: Text("Loading..."),
                    ),
                  );
                } else {

                  var filteredData = snapshot.data.where((item) {
                    return item.name.toString().toLowerCase().contains(searchText) ||
                        item.syllabus.toString().toLowerCase().contains(searchText)||

                    item.exam_name.toString().toLowerCase().contains(searchText)||
                    item.exam_date.toString().toLowerCase().contains(searchText)||
                    item.exam_time.toString().toLowerCase().contains(searchText);


                  }).toList();



                  return ListView.builder(
                    itemCount: filteredData.length,
                    itemBuilder: (BuildContext context, int index) {

                      var i = filteredData[index];

                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                // Display Profile Picture


                                SizedBox(height: 10),

                                _buildRow(
                                  "name:",
                                  i.name.toString(),
                                ),

                                _buildRow(
                                  "syllabus:",
                                  i.syllabus.toString(),
                                ),
                                _buildRow(
                                  "exam name:",
                                  i.exam_name.toString(),
                                ), _buildRow(
                                  "exam date:",
                                  i.exam_date.toString(),
                                ), _buildRow(
                                  "exam time:",
                                  i.exam_time.toString(),
                                ),
                                ElevatedButton(onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_subject(subject: i)));
                                }, child: Text('edit')),
ElevatedButton(onPressed: () async {
  // SharedPreferences sh=await SharedPreferences.getInstance();
  // await sh.setString('uid', decoded['uid']).toString();
  Navigator.push(context, MaterialPageRoute(builder: (context)=>add_material(subject:i.subject_id)));
}, child: Text('Add material')),

                                ElevatedButton(onPressed: () async {
                                  // SharedPreferences sh=await SharedPreferences.getInstance();
                                  // await sh.setString('uid', decoded['uid']).toString();
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>add_study_plan(subject:i.subject_id)));
                                }, child: Text('Add study hrs')),





                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),





    );
  }


  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 5),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Joke {
  final String id;
  final String name;
  final String syllabus;
 final String subject_id;
  final String exam_name;
  final String exam_date;
  final String exam_time;

  Joke(this.id,this.name,this.syllabus,this.subject_id,this.exam_name,this.exam_date,this.exam_time);
//  print("hiiiii");

}