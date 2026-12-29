// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/add_study_plan.dart';
// import 'package:studdy/profile.dart';
// import 'package:studdy/userhome.dart';
//
// import 'ViewStudyPlan_all.dart';
// import 'add_material.dart';
// import 'edit_subject.dart';
// class view_subject extends StatefulWidget {
//   const view_subject({super.key});
//
//   @override
//   State<view_subject> createState() => _view_subjectState();
// }
//
// class _view_subjectState extends State<view_subject> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_subject_student"),
//         body: {"uid":prefs.getString('uid')}
//     );
//
//     var jsonData = json.decode(data.body);
//
//     List<Joke> jokes = [];
//     for (var joke in jsonData["message"]) {
//       print(joke);
//       Joke newJoke = Joke(
//         joke["id"].toString(),
//         joke["name"].toString(),
//         joke["syllabus"].toString(),
//         joke["subject_id"].toString(),
//
//         joke["exam_name"].toString(),
//         joke["exam_date"].toString(),
//         joke["exam_time"].toString(),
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
//       appBar: AppBar(title: Text('view subject'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back),),
//
//       ),
//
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
//                     return item.name.toString().toLowerCase().contains(searchText) ||
//                         item.syllabus.toString().toLowerCase().contains(searchText)||
//
//                     item.exam_name.toString().toLowerCase().contains(searchText)||
//                     item.exam_date.toString().toLowerCase().contains(searchText)||
//                     item.exam_time.toString().toLowerCase().contains(searchText);
//
//
//                   }).toList();
//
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
//
//                                 _buildRow(
//                                   "name:",
//                                   i.name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "syllabus:",
//                                   i.syllabus.toString(),
//                                 ),
//                                 _buildRow(
//                                   "exam name:",
//                                   i.exam_name.toString(),
//                                 ), _buildRow(
//                                   "exam date:",
//                                   i.exam_date.toString(),
//                                 ), _buildRow(
//                                   "exam time:",
//                                   i.exam_time.toString(),
//                                 ),
//                                 ElevatedButton(onPressed: (){
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_subject(subject: i)));
//                                 }, child: Text('edit')),
// ElevatedButton(onPressed: () async {
//   // SharedPreferences sh=await SharedPreferences.getInstance();
//   // await sh.setString('uid', decoded['uid']).toString();
//   Navigator.push(context, MaterialPageRoute(builder: (context)=>add_material(subject:i.subject_id)));
// }, child: Text('Add material')),
//
//                                 ElevatedButton(onPressed: () async {
//                                   // SharedPreferences sh=await SharedPreferences.getInstance();
//                                   // await sh.setString('uid', decoded['uid']).toString();
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>add_study_plan(subject:i.subject_id)));
//                                 }, child: Text('Add study hrs')),
//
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
//
//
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
// }
//
// class Joke {
//   final String id;
//   final String name;
//   final String syllabus;
//  final String subject_id;
//   final String exam_name;
//   final String exam_date;
//   final String exam_time;
//
//   Joke(this.id,this.name,this.syllabus,this.subject_id,this.exam_name,this.exam_date,this.exam_time);
// //  print("hiiiii");
//
// }





import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/add_study_plan.dart';
import 'package:studdy/userhome.dart';

import 'add_material.dart';
import 'edit_subject.dart';

class view_subject extends StatefulWidget {
  const view_subject({super.key});

  @override
  State<view_subject> createState() => _view_subjectState();
}

class _view_subjectState extends State<view_subject> {
  TextEditingController searchController = TextEditingController();
  String searchText = '';

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _amber = Color(0xFFF59E0B);

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = await http.post(
      Uri.parse(prefs.getString('ip').toString() + '/view_subject_student'),
      body: {'uid': prefs.getString('uid')},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData['message']) {
      Joke newJoke = Joke(
        joke['id'].toString(),
        joke['name'].toString(),
        joke['syllabus'].toString(),
        joke['subject_id'].toString(),
        joke['exam_name'].toString(),
        joke['exam_date'].toString(),
        joke['exam_time'].toString(),
      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: _textDark,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const user_home()),
            );
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'My Subjects',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF16221E).withOpacity(0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchText = value.toLowerCase().trim();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search subjects...',
                    hintStyle:
                    const TextStyle(color: _textGrey, fontSize: 14),
                    prefixIcon:
                    const Icon(Icons.search_rounded, color: _primary),
                    suffixIcon: searchText.isNotEmpty
                        ? IconButton(
                      onPressed: () {
                        searchController.clear();
                        setState(() => searchText = '');
                      },
                      icon: const Icon(Icons.close_rounded, size: 18),
                    )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            Expanded(
              child: FutureBuilder<List<Joke>>(
                future: _getJokes(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'Unable to load subjects: ${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: _textGrey),
                        ),
                      ),
                    );
                  }

                  if (snapshot.data == null || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.book_rounded,
                              size: 48, color: _textGrey),
                          SizedBox(height: 12),
                          Text(
                            'No subjects added yet',
                            style: TextStyle(color: _textGrey),
                          ),
                        ],
                      ),
                    );
                  }

                  var filteredData = snapshot.data!.where((item) {
                    return item.name.toLowerCase().contains(searchText) ||
                        item.syllabus.toLowerCase().contains(searchText) ||
                        item.exam_name.toLowerCase().contains(searchText) ||
                        item.exam_date.toLowerCase().contains(searchText) ||
                        item.exam_time.toLowerCase().contains(searchText);
                  }).toList();

                  if (filteredData.isEmpty) {
                    return const Center(
                      child: Text(
                        'No matching subjects found',
                        style: TextStyle(color: _textGrey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      return _buildSubjectCard(filteredData[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectCard(Joke i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: _primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i.name,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Subject ID: ${i.subject_id}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: _textGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1, color: _border),
          const SizedBox(height: 14),

          // Syllabus
          if (i.syllabus.isNotEmpty) ...[
            const Text(
              'SYLLABUS',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                color: _textGrey,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              i.syllabus,
              style: const TextStyle(
                fontSize: 13.5,
                color: _textDark,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Exam details
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _amber.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _amber.withOpacity(0.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.event_note_rounded,
                        size: 16, color: _amber),
                    const SizedBox(width: 6),
                    Text(
                      i.exam_name.isEmpty ? 'Examination' : i.exam_name,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _examMeta(Icons.calendar_today_rounded, i.exam_date),
                    const SizedBox(width: 14),
                    _examMeta(Icons.access_time_rounded, i.exam_time),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  icon: Icons.edit_rounded,
                  label: 'Edit',
                  color: _primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => edit_subject(subject: i),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  icon: Icons.library_add_rounded,
                  label: 'Add Material',
                  color: _primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            add_material(subject: i.subject_id),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  icon: Icons.timer_rounded,
                  label: 'Study Hrs',
                  color: _amber,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            add_study_plan(subject: i.subject_id),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _examMeta(IconData icon, String value) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 13, color: _textGrey),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              value.isEmpty ? 'Not set' : value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: _textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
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

  Joke(
      this.id,
      this.name,
      this.syllabus,
      this.subject_id,
      this.exam_name,
      this.exam_date,
      this.exam_time,
      );
}