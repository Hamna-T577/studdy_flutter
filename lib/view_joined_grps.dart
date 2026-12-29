// // import 'dart:convert';
// //
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:studdy/userhome.dart';
// // import 'package:studdy/view_other_grps.dart';
// //
// // import 'chat (1).dart';
// // import 'edit_grp.dart';
// // class view_joined_grp extends StatefulWidget {
// //   const view_joined_grp({super.key});
// //
// //   @override
// //   State<view_joined_grp> createState() => _view_grpState();
// // }
// //
// // class _view_grpState extends State<view_joined_grp> {
// //
// //   TextEditingController searchController = TextEditingController();
// //   String searchText = "";
// //
// //
// //   Future<List<Joke>> _getJokes() async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //
// //     String b = prefs.getString("lid").toString();
// //     String foodimage="";
// //     var data =
// //     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_joined_grp"),
// //         body: {"uid":prefs.getString('uid')}
// //     );
// //
// //     var jsonData = json.decode(data.body);
// //
// //     List<Joke> jokes = [];
// //     for (var joke in jsonData["message"]) {
// //       print(joke);
// //       Joke newJoke = Joke(
// //         joke["id"].toString(),
// //         joke["group_table_id"].toString(),
// //
// //         joke["owner_id"].toString(),
// //         joke["group_name"].toString(),
// //         joke["description"].toString(),
// //
// //
// //         joke["joined_date"].toString(),
// //         joke['member_role'].toString(),
// //         joke["status"].toString(),
// //
// //
// //
// //
// //
// //       );
// //       jokes.add(newJoke);
// //     }
// //     return jokes;
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(appBar: AppBar(title: Text('view joined grp'),leading: IconButton(onPressed: (){
// //       Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
// //     }, icon: Icon(Icons.arrow_back)),),
// //
// //       body:
// //
// //       Column(
// //         children: [
// //
// //
// //
// //           Expanded(
// //             child: FutureBuilder(
// //               future: _getJokes(),
// //               builder: (BuildContext context, AsyncSnapshot snapshot) {
// //
// //                 if (snapshot.data == null) {
// //                   return Container(
// //                     child: Center(
// //                       child: Text("Loading..."),
// //                     ),
// //                   );
// //                 } else {
// //
// //                   var filteredData = snapshot.data.where((item) {
// //                     return item.joined_date.toString().toLowerCase().contains(searchText) ||
// //                         item.group_table_id.toString().toLowerCase().contains(searchText)||
// //                         item.owner_id.toString().toLowerCase().contains(searchText)||
// //                         item.group_name.toString().toLowerCase().contains(searchText)||
// //                         item.description.toString().toLowerCase().contains(searchText)||
// //
// //                         item.member_role.toString().toLowerCase().contains(searchText)||
// //
// //                         item.status.toString().toLowerCase().contains(searchText);
// //
// //
// //
// //                   }).toList();
// //
// //
// //
// //                   return ListView.builder(
// //                     itemCount: filteredData.length,
// //                     itemBuilder: (BuildContext context, int index) {
// //
// //                       var i = filteredData[index];
// //
// //                       return Padding(
// //                         padding: const EdgeInsets.all(8.0),
// //                         child: Card(
// //                           elevation: 3,
// //                           shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(10),
// //                             side: BorderSide(color: Colors.grey.shade300),
// //                           ),
// //                           child: Padding(
// //                             padding: const EdgeInsets.all(16.0),
// //                             child: Column(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //
// //                                 // Display Profile Picture
// //
// //
// //                                 SizedBox(height: 10),
// //                                 _buildRow(
// //                                   "joined_date :",
// //                                   i.joined_date.toString(),
// //                                 ),
// //  SizedBox(height: 10),
// //                                 _buildRow(
// //                                   "group_name :",
// //                                   i.group_name.toString(),
// //                                 ),
// //  SizedBox(height: 10),
// //                                 _buildRow(
// //                                   "description :",
// //                                   i.description.toString(),
// //                                 ),
// //
// //                                 _buildRow(
// //                                   "member_role :",
// //                                   i.member_role.toString(),
// //                                 ),
// //
// //
// //                                 _buildRow(
// //                                   "status:",
// //                                   i.status.toString(),
// //                                 ),
// //
// //
// //
// //
// //
// //                                 ElevatedButton(onPressed: (){
// //                                   Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatPage(
// //
// //
// //                                     owner_id:i.owner_id,
// //                                       group_table_id:i.group_table_id, title: 'chat',
// //                                   )));
// //                                 }, child: Text('chat'),),
// //
// //                               ],
// //
// //                             ),
// //                           ),
// //                         ),
// //                       );
// //
// //                     },
// //                   );
// //                 }
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //
// //
// //
// //
// //
// //
// //     );
// //   }
// //
// //   Widget _buildRow(String label, String value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         children: [
// //           SizedBox(
// //             width: 100,
// //             child: Text(
// //               label,
// //               style: TextStyle(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 5),
// //           Flexible(
// //             child: Text(
// //               value,
// //               style: TextStyle(
// //                 color: Colors.grey.shade800,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // class Joke {
// //   final String id;
// //   final String group_table_id;
// //   final String owner_id;
// //   final String group_name;
// //   final String description;
// //   final String joined_date;
// //   final String member_role;
// //   final String status;
// //
// //
// //
// //
// //
// //   Joke(this.id,this.group_table_id,this.owner_id,this.group_name,this.description,this.joined_date,this.member_role,this.status);
// // //  print("hiiiii");
// //
// // }
//
//
//
//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_other_grps.dart';
//
// import 'chat (1).dart';
// import 'edit_grp.dart';
//
// class view_joined_grp extends StatefulWidget {
//   const view_joined_grp({super.key});
//
//   @override
//   State<view_joined_grp> createState() => _view_grpState();
// }
//
// class _view_grpState extends State<view_joined_grp> {
//   TextEditingController searchController = TextEditingController();
//   String searchText = '';
//
//   // ---------- userhome.dart palette ----------
//   static const Color _primary = Color(0xFF059669);
//   static const Color _primaryDark = Color(0xFF064E3B);
//   static const Color _bg = Color(0xFFF6F9F8);
//   static const Color _textDark = Color(0xFF16221E);
//   static const Color _textGrey = Color(0xFF7B8A85);
//   static const Color _border = Color(0xFFE9F0ED);
//   static const Color _amber = Color(0xFFF59E0B);
//
//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     var data = await http.post(
//       Uri.parse(prefs.getString('ip').toString() + '/view_joined_grp'),
//       body: {'uid': prefs.getString('uid')},
//     );
//
//     var jsonData = json.decode(data.body);
//
//     List<Joke> jokes = [];
//     for (var joke in jsonData['message']) {
//       Joke newJoke = Joke(
//         joke['id'].toString(),
//         joke['group_table_id'].toString(),
//         joke['owner_id'].toString(),
//         joke['group_name'].toString(),
//         joke['description'].toString(),
//         joke['joined_date'].toString(),
//         joke['member_role'].toString(),
//         joke['status'].toString(),
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _bg,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: _textDark,
//         centerTitle: true,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const user_home()),
//             );
//           },
//           icon: const Icon(Icons.arrow_back_rounded),
//         ),
//         title: const Text(
//           'Joined Groups',
//           style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Search bar
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0xFF16221E).withOpacity(0.06),
//                       blurRadius: 12,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: TextField(
//                   controller: searchController,
//                   onChanged: (value) {
//                     setState(() {
//                       searchText = value.toLowerCase().trim();
//                     });
//                   },
//                   decoration: InputDecoration(
//                     hintText: 'Search joined groups...',
//                     hintStyle:
//                     const TextStyle(color: _textGrey, fontSize: 14),
//                     prefixIcon:
//                     const Icon(Icons.search_rounded, color: _primary),
//                     suffixIcon: searchText.isNotEmpty
//                         ? IconButton(
//                       onPressed: () {
//                         searchController.clear();
//                         setState(() => searchText = '');
//                       },
//                       icon: const Icon(Icons.close_rounded, size: 18),
//                     )
//                         : null,
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(vertical: 14),
//                   ),
//                 ),
//               ),
//             ),
//
//             Expanded(
//               child: FutureBuilder<List<Joke>>(
//                 future: _getJokes(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//
//                   if (snapshot.hasError) {
//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(20),
//                         child: Text(
//                           'Unable to load joined groups: ${snapshot.error}',
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(color: _textGrey),
//                         ),
//                       ),
//                     );
//                   }
//
//                   if (snapshot.data == null || snapshot.data!.isEmpty) {
//                     return const Center(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.group_off_rounded,
//                               size: 48, color: _textGrey),
//                           SizedBox(height: 12),
//                           Text(
//                             'You have not joined any groups yet',
//                             style: TextStyle(color: _textGrey),
//                           ),
//                         ],
//                       ),
//                     );
//                   }
//
//                   var filteredData = snapshot.data!.where((item) {
//                     return item.joined_date
//                         .toLowerCase()
//                         .contains(searchText) ||
//                         item.group_table_id
//                             .toLowerCase()
//                             .contains(searchText) ||
//                         item.owner_id.toLowerCase().contains(searchText) ||
//                         item.group_name.toLowerCase().contains(searchText) ||
//                         item.description.toLowerCase().contains(searchText) ||
//                         item.member_role.toLowerCase().contains(searchText) ||
//                         item.status.toLowerCase().contains(searchText);
//                   }).toList();
//
//                   if (filteredData.isEmpty) {
//                     return const Center(
//                       child: Text(
//                         'No matching joined groups found',
//                         style: TextStyle(color: _textGrey),
//                       ),
//                     );
//                   }
//
//                   return ListView.builder(
//                     padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
//                     itemCount: filteredData.length,
//                     itemBuilder: (context, index) {
//                       return _buildGroupCard(filteredData[index]);
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildGroupCard(Joke i) {
//     bool isActive = i.status.toLowerCase() == 'active';
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF16221E).withOpacity(0.08),
//             blurRadius: 22,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             children: [
//               Container(
//                 height: 44,
//                 width: 44,
//                 decoration: BoxDecoration(
//                   color: _primary.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Icon(
//                   Icons.groups_rounded,
//                   color: _primary,
//                   size: 22,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       i.group_name,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: _textDark,
//                       ),
//                     ),
//                     const SizedBox(height: 3),
//                     Text(
//                       'Joined: ${i.joined_date}',
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: _textGrey,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: (isActive ? _primary : _textGrey).withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   i.status.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 10.5,
//                     fontWeight: FontWeight.w800,
//                     letterSpacing: 0.6,
//                     color: isActive ? _primary : _textGrey,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//
//           if (i.description.isNotEmpty) ...[
//             const SizedBox(height: 12),
//             const Divider(height: 1, color: _border),
//             const SizedBox(height: 12),
//             Text(
//               i.description,
//               style: const TextStyle(
//                 fontSize: 13.5,
//                 color: _textDark,
//                 height: 1.4,
//               ),
//             ),
//           ],
//
//           const SizedBox(height: 12),
//
//           // Meta chips row
//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             children: [
//               _chip(
//                 Icons.badge_rounded,
//                 'Role: ${i.member_role}',
//                 _primary.withOpacity(0.12),
//                 _primary,
//               ),
//               _chip(
//                 Icons.tag_rounded,
//                 'Group ID: ${i.group_table_id}',
//                 _amber.withOpacity(0.12),
//                 _amber,
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 12),
//
//           // Chat button
//           SizedBox(
//             width: double.infinity,
//             height: 44,
//             child: ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => MyChatPage(
//                       owner_id: i.owner_id,
//                       group_table_id: i.group_table_id,
//                       title: 'chat',
//                     ),
//                   ),
//                 );
//               },
//               icon: const Icon(Icons.chat_bubble_rounded, size: 18),
//               label: const Text(
//                 'Chat',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: _primary,
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _chip(IconData icon, String label, Color bg, Color fg) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 13, color: fg),
//           const SizedBox(width: 5),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11.5,
//               fontWeight: FontWeight.w600,
//               color: fg,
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
//   final String group_table_id;
//   final String owner_id;
//   final String group_name;
//   final String description;
//   final String joined_date;
//   final String member_role;
//   final String status;
//
//   Joke(this.id, this.group_table_id, this.owner_id, this.group_name,
//       this.description, this.joined_date, this.member_role, this.status);
// }


import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_other_grps.dart';

import 'chat (1).dart';
import 'edit_grp.dart';

class view_joined_grp extends StatefulWidget {
  const view_joined_grp({super.key});

  @override
  State<view_joined_grp> createState() => _view_grpState();
}

class _view_grpState extends State<view_joined_grp> {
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
      Uri.parse('${prefs.getString('ip')}/view_joined_grp'),
      body: {'uid': prefs.getString('uid')},
    );

    var jsonData = json.decode(data.body);

    List<Joke> jokes = [];
    for (var joke in jsonData['message']) {
      Joke newJoke = Joke(
        joke['id'].toString(),
        joke['group_table_id'].toString(),
        joke['owner_id'].toString(),
        joke['group_name'].toString(),
        joke['description'].toString(),
        joke['joined_date'].toString(),
        joke['member_role'].toString(),
        joke['status'].toString(),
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
          'Joined Groups',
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
                    hintText: 'Search joined groups...',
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
                          'Unable to load joined groups: ${snapshot.error}',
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
                          Icon(Icons.group_off_rounded,
                              size: 48, color: _textGrey),
                          SizedBox(height: 12),
                          Text(
                            'You have not joined any groups yet',
                            style: TextStyle(color: _textGrey),
                          ),
                        ],
                      ),
                    );
                  }

                  var filteredData = snapshot.data!.where((item) {
                    return item.joined_date
                        .toLowerCase()
                        .contains(searchText) ||
                        item.group_table_id
                            .toLowerCase()
                            .contains(searchText) ||
                        item.owner_id.toLowerCase().contains(searchText) ||
                        item.group_name.toLowerCase().contains(searchText) ||
                        item.description.toLowerCase().contains(searchText) ||
                        item.member_role.toLowerCase().contains(searchText) ||
                        item.status.toLowerCase().contains(searchText);
                  }).toList();

                  if (filteredData.isEmpty) {
                    return const Center(
                      child: Text(
                        'No matching joined groups found',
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
                      i.group_name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Joined: ${i.joined_date}',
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

          if (i.description.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Divider(height: 1, color: _border),
            const SizedBox(height: 12),
            Text(
              i.description,
              style: const TextStyle(
                fontSize: 13.5,
                color: _textDark,
                height: 1.4,
              ),
            ),
          ],

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip(
                Icons.badge_rounded,
                'Role: ${i.member_role}',
                _primary.withValues(alpha: 0.12),
                _primary,
              ),
              _chip(
                Icons.tag_rounded,
                'Group ID: ${i.group_table_id}',
                _amber.withValues(alpha: 0.12),
                _amber,
              ),
            ],
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: () {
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
              icon: const Icon(Icons.chat_bubble_rounded, size: 18),
              label: const Text(
                'Chat',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class Joke {
  final String id;
  final String group_table_id;
  final String owner_id;
  final String group_name;
  final String description;
  final String joined_date;
  final String member_role;
  final String status;

  Joke(this.id, this.group_table_id, this.owner_id, this.group_name,
      this.description, this.joined_date, this.member_role, this.status);
}