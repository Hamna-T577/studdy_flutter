// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// class ViewStudyPlan_all extends StatefulWidget {
//   const ViewStudyPlan_all({super.key});
//
//   @override
//   State<ViewStudyPlan_all> createState() => _ViewStudyPlan_allState();
// }
//
// class _ViewStudyPlan_allState extends State<ViewStudyPlan_all> {
//
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/ViewStudyPlan_all"),
//         body: {
//       "uid":prefs.getString('uid'),
//
//     }
//
//     );
//
//     var jsonData = json.decode(data.body);
//
//     List<Joke> jokes = [];
//     for (var joke in jsonData["message"]) {
//       print(joke);
//       Joke newJoke = Joke(
//         joke["id"].toString(),
//         joke['subject_name'].toString(),
//         joke['plan_title'].toString(),
//         joke['start_date'].toString(),
//         joke['end_date'].toString(),
//         joke["created_date"].toString(),
//         joke['status'].toString(),
//         joke["study_hours"].toString(),
//
//
//
//
//
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('ViewStudyPlan'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//
//
//       body:
//
//       Column(
//         children: [
//
//
//
//           Expanded(
//             child: FutureBuilder(
//               future: _getJokes(),
//               builder: (BuildContext context, AsyncSnapshot snapshot) {
//
//                 if (snapshot.data == null) {
//                   return Container(
//                     child: Center(
//                       child: Text("Loading..."),
//                     ),
//                   );
//                 } else {
//
//                   var filteredData = snapshot.data.where((item) {
//                     return item.plan_title.toString().toLowerCase().contains(searchText) ||
//                         item.start_date.toString().toLowerCase().contains(searchText)||
//                         item.end_date.toString().toLowerCase().contains(searchText)||
//                         item.created_date.toString().toLowerCase().contains(searchText)||
//                         item.status.toString().toLowerCase().contains(searchText)||
//                         item.subject_name.toString().toLowerCase().contains(searchText)||
//                         item.study_hours.toString().toLowerCase().contains(searchText);
//
//
//                   }).toList();
//
//
//                   return ListView.builder(
//                     itemCount: filteredData.length,
//                     itemBuilder: (BuildContext context, int index) {
//
//                       var i = filteredData[index];
//
//                       return Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Card(
//                           elevation: 3,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                             side: BorderSide(color: Colors.grey.shade300),
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 // Display Profile Picture
//
//
//                                 SizedBox(height: 10),
//                                 _buildRow("subject_name", i.subject_name.toString()),
//                                 _buildRow(
//                                   "plan_title:",
//                                   i.plan_title.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "start_date:",
//                                   i.start_date.toString(),
//                                 ),
//                                 _buildRow(
//                                   "end_date:",
//                                   i.end_date.toString(),
//                                 ),
//                                 _buildRow(
//                                   "created_date:",
//                                   i.created_date.toString(),
//                                 ),
//                                 _buildRow(
//                                   "status:",
//                                   i.status.toString(),
//                                 ),
//                                 _buildRow(
//                                   "study_hours:",
//                                   i.study_hours.toString(),
//                                 ),
//
//
//
//
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   );
//                 }
//               },
//             ),
//           ),
//         ],
//       ),
//
//
//
//
//
//     );
//   }
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Flexible(
//             child: Text(
//               value,
//               style: TextStyle(
//                 color: Colors.grey.shade800,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }
// class Joke {
//   final String id;
//   final String subject_name;
//   final String plan_title;
//   final String start_date;
//   final String end_date;
//   final String created_date;
//   final String status;
//   final String study_hours;
//
//
//
//
//   Joke(this.id,this.subject_name,this.plan_title,this.start_date,this.end_date,this.created_date,this.status,this.study_hours);
// //  print("hiiiii");
// }





import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:studdy/view_study_plan.dart';
import 'package:studdy/view_timetable.dart';

class ViewStudyPlan_all extends StatefulWidget {

  const ViewStudyPlan_all({super.key});

  @override
  State<ViewStudyPlan_all> createState() =>
      _ViewStudyPlan_allState();
}

class _ViewStudyPlan_allState extends State<ViewStudyPlan_all> {

  TextEditingController searchController = TextEditingController();

  String searchText = '';

  late Future<List<Joke>> planFuture;

  @override
  void initState() {
    super.initState();
    planFuture = _getJokes();
  }

  // Load all study plans
  Future<List<Joke>> _getJokes() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String baseUrl = prefs.getString('ip') ?? '';
    String uid = prefs.getString('uid') ?? '';

    if (baseUrl.isEmpty || uid.isEmpty) {
      throw Exception('Student ID or server IP not found');
    }

    var response = await http.post(
      Uri.parse(baseUrl + '/ViewStudyPlan_all'),
      body: {
        'uid': uid,
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to load study plans');
    }

    var jsonData = jsonDecode(response.body);

    if (jsonData['status'] != 'ok') {
      throw Exception(
        jsonData['message'] ?? 'Unable to load study plans',
      );
    }

    List<Joke> jokes = [];

    for (var joke in jsonData['message']) {

      Joke newJoke = Joke(
        joke['id'].toString(),
        joke['subject_name'].toString(),
        joke['plan_title'].toString(),
        joke['start_date'].toString(),
        joke['end_date'].toString(),
        joke['created_date'].toString(),
        joke['status'].toString(),
        joke['study_hours'].toString(),
      );

      jokes.add(newJoke);
    }

    return jokes;
  }

  // Refresh study plans
  void refreshPlans() {

    setState(() {
      planFuture = _getJokes();
    });
  }

  // Open selected study plan
  void openStudyPlan(String planId) {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ViewStudyPlan(
          planId: planId,
        ),
      ),
    );
  }

  // Open generated timetable
  void openTimetable() {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ViewTimetable(),
      ),
    );
  }

  // Display plan information
  Widget buildRow(String label, String value) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        children: [

          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 5),

          Expanded(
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

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text('My Study Plans'),

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),

        actions: [

          IconButton(
            onPressed: refreshPlans,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [

          // Search study plans
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(

              controller: searchController,

              decoration: InputDecoration(
                hintText: 'Search study plans...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(
                  onPressed: () {

                    searchController.clear();

                    setState(() {
                      searchText = '';
                    });
                  },
                  icon: const Icon(Icons.clear),
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              onChanged: (value) {

                setState(() {
                  searchText = value.toLowerCase().trim();
                });
              },
            ),
          ),

          // Study plan list
          Expanded(

            child: FutureBuilder<List<Joke>>(

              future: planFuture,

              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {

                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {

                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Text(
                            'Unable to load study plans:\n${snapshot.error}',
                            textAlign: TextAlign.center,
                          ),
                        ),

                        ElevatedButton(
                          onPressed: refreshPlans,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                List<Joke> allPlans =
                    snapshot.data ?? [];

                List<Joke> filteredData =
                allPlans.where((item) {

                  return item.plan_title
                      .toLowerCase()
                      .contains(searchText) ||
                      item.start_date
                          .toLowerCase()
                          .contains(searchText) ||
                      item.end_date
                          .toLowerCase()
                          .contains(searchText) ||
                      item.created_date
                          .toLowerCase()
                          .contains(searchText) ||
                      item.status
                          .toLowerCase()
                          .contains(searchText) ||
                      item.subject_name
                          .toLowerCase()
                          .contains(searchText) ||
                      item.study_hours
                          .toLowerCase()
                          .contains(searchText);

                }).toList();

                if (filteredData.isEmpty) {

                  return const Center(
                    child: Text('No study plans found'),
                  );
                }

                return ListView.builder(

                  itemCount: filteredData.length,

                  itemBuilder: (context, index) {

                    var i = filteredData[index];

                    return Padding(
                      padding: const EdgeInsets.all(8),

                      child: Card(
                        elevation: 3,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                        ),

                        child: InkWell(

                          borderRadius: BorderRadius.circular(10),

                          onTap: () {
                            openStudyPlan(i.id);
                          },

                          child: Padding(
                            padding: const EdgeInsets.all(16),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Row(
                                  children: [

                                    const Icon(
                                      Icons.menu_book,
                                      color: Colors.blue,
                                    ),

                                    const SizedBox(width: 10),

                                    Expanded(
                                      child: Text(
                                        i.plan_title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),

                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                buildRow(
                                  'Subject',
                                  i.subject_name,
                                ),

                                buildRow(
                                  'Start Date',
                                  i.start_date,
                                ),

                                buildRow(
                                  'End Date',
                                  i.end_date,
                                ),

                                buildRow(
                                  'Created Date',
                                  i.created_date,
                                ),

                                buildRow(
                                  'Status',
                                  i.status,
                                ),

                                buildRow(
                                  'Study Hours',
                                  i.study_hours,
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  'Tap to view tasks and generate timetable',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // View generated timetable button
          Padding(
            padding: const EdgeInsets.all(12),

            child: SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(

                onPressed: openTimetable,

                icon: const Icon(Icons.calendar_month),

                label: const Text(
                  'View Generated Timetable',
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}

// Study plan model
class Joke {

  final String id;
  final String subject_name;
  final String plan_title;
  final String start_date;
  final String end_date;
  final String created_date;
  final String status;
  final String study_hours;

  Joke(
      this.id,
      this.subject_name,
      this.plan_title,
      this.start_date,
      this.end_date,
      this.created_date,
      this.status,
      this.study_hours,
      );
}
