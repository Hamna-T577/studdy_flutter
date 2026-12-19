import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';

import 'edit_grp.dart';
class view_grp extends StatefulWidget {
  const view_grp({super.key});

  @override
  State<view_grp> createState() => _view_grpState();
}

class _view_grpState extends State<view_grp> {

  TextEditingController searchController = TextEditingController();
  String searchText = "";


  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String b = prefs.getString("lid").toString();
    String foodimage="";
    var data =
    await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_grp"),
        body: {"uid":prefs.getString('uid')}
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData["message"]) {
      print(joke);
      Joke newJoke = Joke(
        joke["id"].toString(),
        joke["grp_name"].toString(),
        joke['grp_description'].toString(),
        joke["date"].toString(),
        joke["status"].toString(),





      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('view grp'),leading: IconButton(onPressed: (){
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
                    return item.grp_name.toString().toLowerCase().contains(searchText) ||
                        item.grp_description.toString().toLowerCase().contains(searchText)||

                        item.date.toString().toLowerCase().contains(searchText)||
                        item.status.toString().toLowerCase().contains(searchText);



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
                                  "grp_name :",
                                  i.grp_name.toString(),
                                ),

                                _buildRow(
                                  "grp_description :",
                                  i.grp_description.toString(),
                                ),

                                _buildRow(
                                  "date:",
                                  i.date.toString(),
                                ),
                                _buildRow(
                                  "status:",
                                  i.status.toString(),
                                ),




                                ElevatedButton(onPressed: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_grp(grp: i)));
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
  final String grp_name;
  final String grp_description;
  final String date;
  final String status;





  Joke(this.id,this.grp_name,this.grp_description,this.date,this.status);
//  print("hiiiii");

}
