// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_joined_grps.dart';
// import 'package:studdy/view_other_grps.dart';
//
// import 'chat (1).dart';
// import 'edit_grp.dart';
// class view_grp extends StatefulWidget {
//   const view_grp({super.key});
//
//   @override
//   State<view_grp> createState() => _view_grpState();
// }
//
// class _view_grpState extends State<view_grp> {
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
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_grp"),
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
//         joke["grp_name"].toString(),
//         joke['grp_description'].toString(),
//         joke["date"].toString(),
//         joke["status"].toString(),
//         joke["group_table_id"].toString(),
//         joke["owner_id"].toString(),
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text('view grp'),leading: IconButton(onPressed: (){
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//     }, icon: Icon(Icons.arrow_back)),),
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
//                     return item.grp_name.toString().toLowerCase().contains(searchText) ||
//                         item.grp_description.toString().toLowerCase().contains(searchText)||
//
//                         item.date.toString().toLowerCase().contains(searchText)||
//                         item.status.toString().toLowerCase().contains(searchText);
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
//                                   "grp_name :",
//                                   i.grp_name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "grp_description :",
//                                   i.grp_description.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "date:",
//                                   i.date.toString(),
//                                 ),
//                                 _buildRow(
//                                   "status:",
//                                   i.status.toString(),
//                                 ),
//
//
//
//
//                                 ElevatedButton(onPressed: (){
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>edit_grp(grp: i)));
//                                 }, child: Text('edit')),
//                                 ElevatedButton(onPressed: (){
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatPage(
//
//
//                                     owner_id:i.owner_id,
//                                     group_table_id:i.group_table_id, title: 'chat',
//                                   )));
//                                 }, child: Text('chat'),),
//                                 ElevatedButton(onPressed: (){
//                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>other_groups()));
//                                 }, child: Text('view other grps')),
//
//                             // ElevatedButton(onPressed: (){
//                             //   Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
//                             // }, child: Text('join grp'),),
// ElevatedButton(onPressed: (){
//   Navigator.push(context, MaterialPageRoute(builder: (context)=>view_joined_grp()));
// }, child: Text("view joined groups"))
//                               ],
//
//                             ),
//                           ),
//                         ),
//                       );
//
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
//   final String grp_name;
//   final String grp_description;
//   final String date;
//   final String status;
//   final String group_table_id;
//   final String owner_id;
//
//
//
//
//
//   Joke(this.id,this.grp_name,this.grp_description,this.date,this.status,this.group_table_id,this.owner_id);
// //  print("hiiiii");
//
// }






import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_joined_grps.dart';
import 'package:studdy/view_other_grps.dart';

import 'chat (1).dart';
import 'edit_grp.dart';

class view_grp extends StatefulWidget {
  const view_grp({super.key});

  @override
  State<view_grp> createState() => _view_grpState();
}

class _view_grpState extends State<view_grp> {
  TextEditingController searchController = TextEditingController();
  String searchText = '';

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
      Uri.parse('${prefs.getString('ip')}/view_grp'),
      body: {'uid': prefs.getString('uid')},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData['message']) {
      Joke newJoke = Joke(
        joke['id'].toString(),
        joke['grp_name'].toString(),
        joke['grp_description'].toString(),
        joke['date'].toString(),
        joke['status'].toString(),
        joke['group_table_id'].toString(),
        joke['owner_id'].toString(),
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
          'My Groups',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF16221E).withValues(alpha: 0.06),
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
                    hintText: 'Search groups...',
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
                          'Unable to load groups: ${snapshot.error}',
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
                          Icon(Icons.groups_rounded,
                              size: 48, color: _textGrey),
                          SizedBox(height: 12),
                          Text(
                            'No groups yet',
                            style: TextStyle(color: _textGrey),
                          ),
                        ],
                      ),
                    );
                  }

                  var filteredData = snapshot.data!.where((item) {
                    return item.grp_name
                        .toLowerCase()
                        .contains(searchText) ||
                        item.grp_description
                            .toLowerCase()
                            .contains(searchText) ||
                        item.date.toLowerCase().contains(searchText) ||
                        item.status.toLowerCase().contains(searchText);
                  }).toList();

                  if (filteredData.isEmpty) {
                    return const Center(
                      child: Text(
                        'No matching groups found',
                        style: TextStyle(color: _textGrey),
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      return _buildGroupCard(filteredData[index]);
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

  Widget _buildGroupCard(Joke i) {
    bool isActive = i.status.toLowerCase() == 'active';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withValues(alpha: 0.08),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: _primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.groups_rounded,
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
                      i.grp_name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Created: ${i.date}',
                      style: const TextStyle(
                        fontSize: 12,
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
                  color: (isActive ? _primary : _textGrey)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  i.status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: isActive ? _primary : _textGrey,
                  ),
                ),
              ),
            ],
          ),

          if (i.grp_description.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Divider(height: 1, color: _border),
            const SizedBox(height: 12),
            Text(
              i.grp_description,
              style: const TextStyle(
                fontSize: 13.5,
                color: _textDark,
                height: 1.4,
              ),
            ),
          ],

          const SizedBox(height: 14),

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
                        builder: (context) => edit_grp(grp: i),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  icon: Icons.chat_bubble_rounded,
                  label: 'Chat',
                  color: _primaryDark,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyChatPage(
                          owner_id: i.owner_id,
                          group_table_id: i.group_table_id,
                          title: 'chat',
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  icon: Icons.public_rounded,
                  label: 'Other groups',
                  color: _amber,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const other_groups(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _actionButton(
                  icon: Icons.check_circle_rounded,
                  label: 'Joined groups',
                  color: _primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const view_joined_grp(),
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
          color: color.withValues(alpha: 0.12),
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
  final String grp_name;
  final String grp_description;
  final String date;
  final String status;
  final String group_table_id;
  final String owner_id;

  Joke(this.id, this.grp_name, this.grp_description, this.date, this.status,
      this.group_table_id, this.owner_id);
}