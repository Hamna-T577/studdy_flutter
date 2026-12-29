// import 'dart:convert';
// import 'package:url_launcher/url_launcher.dart';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
//
// import 'edit_profile.dart';
// class profile extends StatefulWidget {
//   const profile({super.key});
//
//   @override
//   State<profile> createState() => _profileState();
// }
//
// class _profileState extends State<profile> {
//
//   TextEditingController searchController = TextEditingController();
//   String searchText = "";
//   Joke? _currentProfile;
//   String serverUrl = "";
//
//   Future<List<Joke>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//
//     serverUrl = Uri.parse(prefs.getString("ip")!).origin;
//     String b = prefs.getString("lid").toString();
//     String foodimage="";
//     var data =
//     await http.post(Uri.parse(prefs.getString("ip").toString()+"/view_profile"),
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
//           joke["name"],
//           joke["email"].toString(),
//           joke["phone"].toString(),
//           joke["place"].toString(),
//           joke["post"].toString(),
//         joke["pin"].toString(),
//         joke["lat"].toString(),
//         joke["long"].toString(),
//         joke["photo"].toString(),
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
//       appBar: AppBar(title: Text('Profile'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back),),
//       ),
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
//                         item.email.toString().toLowerCase().contains(searchText) ||
//                         item.phone.toString().toLowerCase().contains(searchText) ||
//                         item.place.toString().toLowerCase().contains(searchText)||
//                     item.pin.toString().toLowerCase().contains(searchText) ||
//                     item.post.toString().toLowerCase().contains(searchText) ||
//                     item.lat.toString().toLowerCase().contains(searchText) ||
//                     item.long.toString().toLowerCase().contains(searchText) ||
//                     item.photo.toString().toLowerCase().contains(searchText);
//                   }).toList();
//                   if (snapshot.data.isNotEmpty){
//                     _currentProfile=snapshot.data[0];
//                   }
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
//                                 Center(
//                                   child: ClipOval(
//                                     child: Image.network(
//                                       '$serverUrl${i.photo}',
//                                       width: 120,
//                                       height: 120,
//                                       fit: BoxFit.cover,
//
//                                       errorBuilder: (context, error, stackTrace) {
//                                         return CircleAvatar(
//                                           radius: 60,
//                                           child: Icon(Icons.person, size: 60),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ),
//
//                                 SizedBox(height: 10),
//
//                             _buildRow(
//                                   "Name:",
//                                   i.name.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Email:",
//                                   i.email.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Phone:",
//                                   i.phone.toString(),
//                                 ),
//
//                                 _buildRow(
//                                   "Place:",
//                                   i.place.toString(),
//                                 ),
//                                 _buildRow(
//                                   "Post:",
//                                   i.post.toString(),
//                                 ),
//                                 _buildRow(
//                                   "Pin:",
//                                   i.pin.toString(),
//                                 ),
//                           ElevatedButton(onPressed: ()async{
// // 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
//                             final String ipfsUrl = "https://www.google.com/maps/?q=${i.lat.toString()},${i.long.toString()}";
//
//
// // ✅ Convert the string to a Uri object (required by url_launcher)
//                             final Uri uri = Uri.parse(ipfsUrl);
//
// // 🔍 Check if the URL can be launched
//                             if (await canLaunchUrl(uri)) {
//                               // 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
//                               await launchUrl(uri, mode: LaunchMode.externalApplication);
//                             } else {
//                               // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
//                               throw '❌ Could not launch $ipfsUrl';
//                             }
//                           }, child: Text('Track'))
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
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.add),
//         onPressed: () {
//           Navigator.push(context, MaterialPageRoute(
//               builder: (context)=>edit_profile(profile:_currentProfile!
//               )));
//         },
//
//       ),
//
//       );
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
//   final String name;
//
//   final String email;
//   final String phone;
//   final String place;
//   final String post;
//   final String pin;
//   final String lat;
//   final String long;
//   final String photo;
//
//
//
//   Joke(this.id,this.name,this.email,this.phone,this.place,this.post,this.pin,this.lat,this.long,this.photo);
// //  print("hiiiii");
// }













import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:url_launcher/url_launcher.dart';

import 'edit_profile.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  Joke? _currentProfile;
  String serverUrl = '';
  bool _loading = true;
  String? _error;

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _coral = Color(0xFFF43F5E);

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      serverUrl = Uri.parse(prefs.getString("ip")!).origin;

      var data = await http.post(
        Uri.parse(prefs.getString("ip").toString() + "/view_profile"),
        body: {"uid": prefs.getString('uid')},
      );

      var jsonData = json.decode(data.body);
      List<Joke> jokes = [];

      for (var joke in jsonData["message"]) {
        jokes.add(Joke(
          joke["id"].toString(),
          joke["name"].toString(),
          joke["email"].toString(),
          joke["phone"].toString(),
          joke["place"].toString(),
          joke["post"].toString(),
          joke["pin"].toString(),
          joke["lat"].toString(),
          joke["long"].toString(),
          joke["photo"].toString(),
        ));
      }

      if (!mounted) return;
      setState(() {
        if (jokes.isNotEmpty) _currentProfile = jokes[0];
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to load profile';
        _loading = false;
      });
    }
  }

  Future<void> _trackOnMap() async {
    if (_currentProfile == null) return;

    final String url =
        'https://www.google.com/maps/?q=${_currentProfile!.lat},${_currentProfile!.long}';
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch $url')),
      );
    }
  }

  // ---------- UI HELPERS ----------

  Widget _avatarCard() {
    final String photo = _currentProfile?.photo ?? '';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _primary.withOpacity(0.12),
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF16221E).withOpacity(0.10),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipOval(
              child: photo.isNotEmpty
                  ? Image.network(
                '$serverUrl$photo',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person_rounded,
                  size: 56,
                  color: _primary,
                ),
              )
                  : const Icon(
                Icons.person_rounded,
                size: 56,
                color: _primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _currentProfile?.name ?? 'Loading...',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _currentProfile?.email ?? '',
            style: const TextStyle(fontSize: 13, color: _textGrey),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: _textGrey,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value.isEmpty ? '-' : value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 70,
      color: _border,
    );
  }

  Widget _infoCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _infoRow(Icons.phone_rounded, 'Phone', _currentProfile!.phone),
          _divider(),
          _infoRow(Icons.email_rounded, 'Email', _currentProfile!.email),
          _divider(),
          _infoRow(Icons.location_city_rounded, 'Place',
              _currentProfile!.place),
          _divider(),
          _infoRow(Icons.markunread_mailbox_rounded, 'Post',
              _currentProfile!.post),
          _divider(),
          _infoRow(Icons.pin_drop_rounded, 'PIN Code', _currentProfile!.pin),
        ],
      ),
    );
  }

  Widget _coordChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: _primary,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value.isEmpty ? '-' : value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _locationCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 24,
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
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  color: _primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: _textDark,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Saved map coordinates',
                    style: TextStyle(fontSize: 12, color: _textGrey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _coordChip('Latitude', _currentProfile!.lat)),
              const SizedBox(width: 10),
              Expanded(child: _coordChip('Longitude', _currentProfile!.long)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _trackOnMap,
              icon: const Icon(Icons.map_rounded, size: 18),
              label: const Text(
                'View on Google Maps',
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
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(60),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 48, color: _coral),
            const SizedBox(height: 12),
            Text(_error ?? 'Something went wrong'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_currentProfile == null) {
      return const Padding(
        padding: EdgeInsets.all(60),
        child: Center(child: Text('No profile data found')),
      );
    }

    return Column(
      children: [
        _avatarCard(),
        const SizedBox(height: 16),
        _infoCard(),
        const SizedBox(height: 16),
        _locationCard(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => edit_profile(profile: _currentProfile!),
                ),
              );
            },
            icon: const Icon(Icons.edit_rounded, size: 20),
            label: const Text(
              'Edit Profile',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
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
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const user_home()),
            );
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: _loading ? null : _loadProfile,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: _buildBody(),
        ),
      ),
    );
  }
}

class Joke {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String place;
  final String post;
  final String pin;
  final String lat;
  final String long;
  final String photo;

  Joke(this.id, this.name, this.email, this.phone, this.place, this.post,
      this.pin, this.lat, this.long, this.photo);
}