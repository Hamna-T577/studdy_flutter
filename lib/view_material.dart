// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
//
// import 'edit_material.dart';
// class view_material extends StatefulWidget {
//   const view_material({super.key});
//
//   @override
//   State<view_material> createState() => _view_materialState();
// }
//
// class _view_materialState extends State<view_material> {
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
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_material"),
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
//         joke["subject_id"].toString(),
//         joke['subject_name'].toString(),
//         joke["material_name"].toString(),
//         joke["material_type"].toString(),
//         joke["description"].toString(),
//         joke["filepath"].toString(),
//         joke["date"].toString(),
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
//       appBar: AppBar(title: Text('View material'),leading: IconButton(onPressed: (){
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
//                     return item.material_name.toString().toLowerCase().contains(searchText) ||
//                         item.material_type.toString().toLowerCase().contains(searchText)||
//
//                         item.filepath.toString().toLowerCase().contains(searchText)||
//                         item.description.toString().toLowerCase().contains(searchText)||
//                         item.date.toString().toLowerCase().contains(searchText);
//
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
//                                 _buildRow(
//                                   "subject name:",
//                                   i.subject_name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Material name:",
//                                   i.material_name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "material_type:",
//                                   i.material_type.toString(),
//                                 ),
//                                 _buildRow(
//                                   "filepath:",
//                                   i.filepath.toString(),
//                                 ),
//                                 _buildRow(
//                                   "description:",
//                                   i.description.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "date:",
//                                   i.date.toString(),
//                                 ),
//
//                                 ElevatedButton(onPressed: (){
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_material(material: i)));
//                                 }, child: Text('edit')),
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
//
//     );
//   }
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
//   final String subject_id;
//   final String subject_name;
//   final String material_name;
//   final String material_type;
//
//   final String description;
//   final String filepath;
//   final String date;
//
//
//
//   Joke(this.id,this.subject_id,this.subject_name,this.material_name,this.material_type,this.description,this.filepath,this.date);
// //  print("hiiiii");
//
// }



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
  String searchText = '';

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = await http.post(
      Uri.parse(prefs.getString('ip').toString() + '/view_material'),
      body: {'uid': prefs.getString('uid')},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData['message']) {
      jokes.add(Joke(
        joke['id'].toString(),
        joke['subject_id'].toString(),
        joke['subject_name'].toString(),
        joke['material_name'].toString(),
        joke['material_type'].toString(),
        joke['description'].toString(),
        joke['filepath'].toString(),
        joke['date'].toString(),
      ));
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
          'Study Materials',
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
                  decoration: const InputDecoration(
                    hintText: 'Search materials...',
                    hintStyle: TextStyle(color: _textGrey, fontSize: 14),
                    prefixIcon:
                    Icon(Icons.search_rounded, color: _primary),
                    suffixIcon: null,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            // Material list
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
                          'Unable to load materials: ${snapshot.error}',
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
                          Icon(Icons.folder_off_rounded,
                              size: 48, color: _textGrey),
                          SizedBox(height: 12),
                          Text(
                            'No materials added yet',
                            style: TextStyle(color: _textGrey),
                          ),
                        ],
                      ),
                    );
                  }

                  var filteredData = snapshot.data!.where((item) {
                    return item.material_name
                        .toLowerCase()
                        .contains(searchText) ||
                        item.material_type
                            .toLowerCase()
                            .contains(searchText) ||
                        item.filepath.toLowerCase().contains(searchText) ||
                        item.description.toLowerCase().contains(searchText) ||
                        item.subject_name
                            .toLowerCase()
                            .contains(searchText) ||
                        item.date.toLowerCase().contains(searchText);
                  }).toList();

                  if (filteredData.isEmpty) {
                    return const Center(
                      child: Text(
                        'No matching materials found',
                        style: TextStyle(color: _textGrey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      return _buildMaterialCard(filteredData[index]);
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

  Widget _buildMaterialCard(Joke i) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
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
          // Header row
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.library_books_rounded,
                  color: _primary,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i.material_name,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      i.subject_name,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: _textGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  i.material_type,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: _primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: _border),
          const SizedBox(height: 12),

          if (i.description.isNotEmpty) ...[
            Text(
              i.description,
              style: const TextStyle(
                fontSize: 13.5,
                color: _textDark,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
          ],

          if (i.filepath.isNotEmpty)
            Row(
              children: [
                const Icon(Icons.link_rounded, size: 16, color: _textGrey),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    i.filepath,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: _primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  size: 14, color: _textGrey),
              const SizedBox(width: 5),
              Text(
                i.date,
                style: const TextStyle(fontSize: 12, color: _textGrey),
              ),
              const Spacer(),
              SizedBox(
                height: 36,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => edit_material(material: i),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit_rounded, size: 15),
                  label: const Text(
                    'Edit',
                    style: TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary.withOpacity(0.12),
                    foregroundColor: _primary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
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

  Joke(
      this.id,
      this.subject_id,
      this.subject_name,
      this.material_name,
      this.material_type,
      this.description,
      this.filepath,
      this.date,
      );
}