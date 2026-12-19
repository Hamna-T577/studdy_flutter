import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';

import 'edit_material.dart';
class view_material extends StatefulWidget {
  const view_material({super.key});

  @override
  State<view_material> createState() => _view_materialState();
}

class _view_materialState extends State<view_material> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";


  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_material"),
        body: {"uid":prefs.getString('uid')}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["subject_id"].toString(),
        joke['subject_name'].toString(),
        joke["material_name"].toString(),
        joke["material_type"].toString(),
        joke["description"].toString(),
        joke["filepath"].toString(),
        joke["date"].toString(),




      );
      jokes.add(newJoke);
    }
    return jokes;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('View material'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),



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
                    return item.material_name.toString().toLowerCase().contains(searchText) ||
                        item.material_type.toString().toLowerCase().contains(searchText)||

                        item.filepath.toString().toLowerCase().contains(searchText)||
                        item.description.toString().toLowerCase().contains(searchText)||
                        item.date.toString().toLowerCase().contains(searchText);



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
                                  "subject name:",
                                  i.subject_name.toString(),
                                ),

                                _buildRow(
                                  "Material name:",
                                  i.material_name.toString(),
                                ),

                                _buildRow(
                                  "material_type:",
                                  i.material_type.toString(),
                                ),
                                _buildRow(
                                  "filepath:",
                                  i.filepath.toString(),
                                ),
                                _buildRow(
                                  "description:",
                                  i.description.toString(),
                                ),

                                _buildRow(
                                  "date:",
                                  i.date.toString(),
                                ),

                                ElevatedButton(onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_material(material: i)));
                                }, child: Text('edit')),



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
  final String subject_id;
  final String subject_name;
  final String material_name;
  final String material_type;

  final String description;
  final String filepath;
  final String date;



  Joke(this.id,this.subject_id,this.subject_name,this.material_name,this.material_type,this.description,this.filepath,this.date);
//  print("hiiiii");

}