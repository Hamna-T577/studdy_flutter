// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// class view_tips extends StatefulWidget {
//   const view_tips({super.key});
//
//   @override
//   State<view_tips> createState() => _view_tipsState();
// }
//
// class _view_tipsState extends State<view_tips> {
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
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_tips_students"),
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
//         joke["title"],
//         joke["description"].toString(),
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
//       appBar: AppBar(title: Text('View tips'), leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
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
//                     return item.title.toString().toLowerCase().contains(searchText) ||
//                         item.description.toString().toLowerCase().contains(searchText);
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
//
//                                 _buildRow(
//                                   "title:",
//                                   i.title.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "description:",
//                                   i.description.toString(),
//                                 ),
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
//     );
//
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
//   final String title;
//
//   final String description;
//
//
//
//
//   Joke(this.id,this.title,this.description);
// //  print("hiiiii");
// }



import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';

class view_tips extends StatefulWidget {
  const view_tips({super.key});

  @override
  State<view_tips> createState() => _view_tipsState();
}

class _view_tipsState extends State<view_tips> {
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
  static const Color _coral = Color(0xFFF43F5E);

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = await http.post(
      Uri.parse(prefs.getString('ip').toString() + '/view_tips_students'),
      body: {'uid': prefs.getString('uid')},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData['message']) {
      Joke newJoke = Joke(
        joke['id'].toString(),
        joke['title'].toString(),
        joke['description'].toString(),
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
          'Study Tips',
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
                    hintText: 'Search tips...',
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
                          'Unable to load tips: ${snapshot.error}',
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
                          Icon(Icons.lightbulb_outline_rounded,
                              size: 48, color: _textGrey),
                          SizedBox(height: 12),
                          Text(
                            'No study tips available',
                            style: TextStyle(color: _textGrey),
                          ),
                        ],
                      ),
                    );
                  }

                  var filteredData = snapshot.data!.where((item) {
                    return item.title.toLowerCase().contains(searchText) ||
                        item.description.toLowerCase().contains(searchText);
                  }).toList();

                  if (filteredData.isEmpty) {
                    return const Center(
                      child: Text(
                        'No matching tips found',
                        style: TextStyle(color: _textGrey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      return _buildTipCard(filteredData[index], index);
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

  Widget _buildTipCard(Joke i, int index) {
    final List<Color> accentColors = [
      _primary,
      _amber,
      _primaryDark,
      _coral,
    ];
    final Color color = accentColors[index % accentColors.length];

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.lightbulb_rounded,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  i.title,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  i.description,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: _textGrey,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Joke {
  final String id;
  final String title;
  final String description;

  Joke(this.id, this.title, this.description);
}