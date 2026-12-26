import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
class ViewStudyPlan_all extends StatefulWidget {
  const ViewStudyPlan_all({super.key});

  @override
  State<ViewStudyPlan_all> createState() => _ViewStudyPlan_allState();
}

class _ViewStudyPlan_allState extends State<ViewStudyPlan_all> {


  TextEditingController searchController = TextEditingController();
  String searchText = "";

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/ViewStudyPlan_all"),
        body: {
      "uid":prefs.getString('uid'),

    }

    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke['subject_name'].toString(),
        joke['plan_title'].toString(),
        joke['start_date'].toString(),
        joke['end_date'].toString(),
        joke["created_date"].toString(),
        joke['status'].toString(),
        joke["study_hours"].toString(),





      );
      jokes.add(newJoke);
    }
    return jokes;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ViewStudyPlan'),leading: IconButton(onPressed: (){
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
                    return item.plan_title.toString().toLowerCase().contains(searchText) ||
                        item.start_date.toString().toLowerCase().contains(searchText)||
                        item.end_date.toString().toLowerCase().contains(searchText)||
                        item.created_date.toString().toLowerCase().contains(searchText)||
                        item.status.toString().toLowerCase().contains(searchText)||
                        item.subject_name.toString().toLowerCase().contains(searchText)||
                        item.study_hours.toString().toLowerCase().contains(searchText);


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
                                _buildRow("subject_name", i.subject_name.toString()),
                                _buildRow(
                                  "plan_title:",
                                  i.plan_title.toString(),
                                ),

                                _buildRow(
                                  "start_date:",
                                  i.start_date.toString(),
                                ),
                                _buildRow(
                                  "end_date:",
                                  i.end_date.toString(),
                                ),
                                _buildRow(
                                  "created_date:",
                                  i.created_date.toString(),
                                ),
                                _buildRow(
                                  "status:",
                                  i.status.toString(),
                                ),
                                _buildRow(
                                  "study_hours:",
                                  i.study_hours.toString(),
                                ),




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
  final String subject_name;
  final String plan_title;
  final String start_date;
  final String end_date;
  final String created_date;
  final String status;
  final String study_hours;




  Joke(this.id,this.subject_name,this.plan_title,this.start_date,this.end_date,this.created_date,this.status,this.study_hours);
//  print("hiiiii");
}
