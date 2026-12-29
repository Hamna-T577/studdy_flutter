// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_grp.dart';
// import 'package:studdy/view_joined_grps.dart';
// class other_groups extends StatefulWidget {
//   const other_groups({super.key});
//
//   @override
//   State<other_groups> createState() => _other_groupsState();
// }
//
// class _other_groupsState extends State<other_groups> {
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
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_others_grp"),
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
//                                 ElevatedButton(onPressed: ()async{
//
//                                   SharedPreferences sh=await SharedPreferences.getInstance();
//                                   var data = await http.post(Uri.parse('${sh.getString('ip')}/join_to_grp'),
//
//                                       body:{
//                                     'uid':sh.getString('uid').toString(),
//                                         'gid':i.id.toString(),
//                                   },);
//                                   var decoded=jsonDecode(data.body);
//                                   if (decoded['status']=='ok'){
//                                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("joined to grp")));
//                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>view_joined_grp()));
//
//                                   }
//                                   else{
//                                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("joining request failed")));
//
//                                   }
//
//                                 }, child: Text('join grp'),),
//
//
//
//
//                                 // ElevatedButton(onPressed: (){
//                                 //   Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
//                                 // }, child: Text('join grp'),),
//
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
//
// class Joke {
//   final String id;
//   final String grp_name;
//   final String grp_description;
//   final String date;
//   final String status;
//
//
//
//
//
//   Joke(this.id,this.grp_name,this.grp_description,this.date,this.status);
// //  print("hiiiii");
//
// }





import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_grp.dart';
import 'package:studdy/view_joined_grps.dart';

class other_groups extends StatefulWidget {
  const other_groups({super.key});

  @override
  State<other_groups> createState() => _other_groupsState();
}

class _other_groupsState extends State<other_groups> {
  TextEditingController searchController = TextEditingController();
  String searchText = '';
  String? _joiningGroupId;

  // Tracks which groups the user has already joined
  Set<String> _joinedGroupIds = {};

  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _amber = Color(0xFFF59E0B);
  static const Color _coral = Color(0xFFF43F5E);

  @override
  void initState() {
    super.initState();
    _loadJoinedGroupIds();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Preload the groups the user has already joined so the button
  // shows the correct state immediately.
  Future<void> _loadJoinedGroupIds() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${prefs.getString('ip')}/view_joined_grp'),
        body: {'uid': prefs.getString('uid')},
      );

      var jsonData = json.decode(data.body);

      if (jsonData['status'] == 'ok') {
        final List<dynamic> list = jsonData['message'] ?? [];
        final Set<String> ids = {};
        for (var item in list) {
          ids.add(item['group_table_id'].toString());
        }
        if (mounted) {
          setState(() => _joinedGroupIds = ids);
        }
      }
    } catch (_) {
      // If preload fails, fall back to server response checks
      // when the user taps "Join Group".
    }
  }

  Future<List<Joke>> _getJokes() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    var data = await http.post(
      Uri.parse('${prefs.getString('ip')}/view_others_grp'),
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
      );
      jokes.add(newJoke);
    }
    return jokes;
  }

  void _showAlreadyJoinedMessage() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          backgroundColor: _amber,
          content: Text('You have already joined this group'),
        ),
      );
  }

  Future<void> _joinGroup(String groupId) async {
    // 1) Local check — we already know they're a member
    if (_joinedGroupIds.contains(groupId)) {
      _showAlreadyJoinedMessage();
      return;
    }

    // 2) Guard against double-taps while the request is in-flight
    if (_joiningGroupId != null) return;

    setState(() => _joiningGroupId = groupId);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/join_to_grp'),
        body: {
          'uid': sh.getString('uid').toString(),
          'gid': groupId,
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      final String status =
      (decoded['status'] ?? '').toString().toLowerCase();
      final String message =
      (decoded['message'] ?? '').toString().toLowerCase();

      // 3) Server says "already joined" — handle it as a joined state
      final bool isAlreadyJoinedResponse = status == 'already_joined' ||
          status == 'exists' ||
          status == 'already_exists' ||
          status == 'duplicate' ||
          message.contains('already');

      if (isAlreadyJoinedResponse) {
        setState(() => _joinedGroupIds.add(groupId));
        _showAlreadyJoinedMessage();
        return;
      }

      if (decoded['status'] == 'ok') {
        // Mark as joined locally so any rebuild shows "Joined"
        setState(() => _joinedGroupIds.add(groupId));

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Joined to grp'),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const view_joined_grp()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Joining request failed')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: _coral,
          content: Text('Error: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _joiningGroupId = null);
    }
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
          'Other Groups',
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
                            'No groups available',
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
    bool isJoining = _joiningGroupId == i.id;
    bool isJoined = _joinedGroupIds.contains(i.id);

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
          // Header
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

          // Join / Joined button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              // Button is only disabled while a request is in-flight.
              // When joined, tapping still calls _joinGroup, which shows
              // the "already joined" message without hitting the server.
              onPressed: isJoining ? null : () => _joinGroup(i.id),
              icon: isJoining
                  ? const SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: Colors.white,
                ),
              )
                  : Icon(
                isJoined
                    ? Icons.check_circle_rounded
                    : Icons.group_add_rounded,
                size: 18,
              ),
              label: Text(
                isJoining
                    ? 'Joining...'
                    : isJoined
                    ? 'Joined'
                    : 'Join Group',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                isJoined ? _primary.withValues(alpha: 0.12) : _primary,
                foregroundColor: isJoined ? _primary : Colors.white,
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
}

class Joke {
  final String id;
  final String grp_name;
  final String grp_description;
  final String date;
  final String status;

  Joke(this.id, this.grp_name, this.grp_description, this.date, this.status);
}