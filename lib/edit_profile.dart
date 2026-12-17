//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'profile.dart';
//
// class edit_profile extends StatefulWidget {
//   final Joke profile;
//
//   const edit_profile({super.key, required this.profile});
//
//   @override
//   State<edit_profile> createState() => _edit_profileState();
// }
//
// class _edit_profileState extends State<edit_profile> {
//
//   // 1. Controllers
//   TextEditingController name = TextEditingController();
//   TextEditingController email = TextEditingController();
//   TextEditingController phone = TextEditingController();
//   TextEditingController place = TextEditingController();
//   TextEditingController post = TextEditingController();
//   TextEditingController pin = TextEditingController();
//
//   // 2. Display existing profile details
//   @override
//   void initState() {
//     super.initState();
//
//     name.text = widget.profile.name;
//     email.text = widget.profile.email;
//     phone.text = widget.profile.phone;
//     place.text = widget.profile.place;
//     post.text = widget.profile.post;
//     pin.text = widget.profile.pin;
//   }
//
//   // 3. Dispose controllers
//   @override
//   void dispose() {
//     name.dispose();
//     email.dispose();
//     phone.dispose();
//     place.dispose();
//     post.dispose();
//     pin.dispose();
//     super.dispose();
//   }
//
//   // 4. Save updated profile
//   void saveProfile() async {
//
//     SharedPreferences sh =
//     await SharedPreferences.getInstance();
//
//     String ip = sh.getString('ip') ?? '';
//     String uid = sh.getString('uid') ?? '';
//
//     var response = await http.post(
//       Uri.parse('$ip/user_edit_profile_post'),
//       body: {
//         'uid': uid,
//         'name': name.text,
//         'email': email.text,
//         'phone': phone.text,
//         'place': place.text,
//         'post': post.text,
//         'pin': pin.text,
//       },
//     );
//
//     var data = jsonDecode(response.body);
//
//     if (!mounted) return;
//
//     if (data['status'] == 'ok') {
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Profile Updated Successfully')),
//       );
//
//       Navigator.pop(context);
//
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Profile Update Failed')),
//       );
//     }
//   }
//
//   // 5. UI
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit Profile')),
//
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//
//         child: Column(
//           children: [
//
//             TextField(
//               controller: name,
//               decoration: InputDecoration(labelText: 'Name'),
//             ),
//
//             TextField(
//               controller: email,
//               decoration: InputDecoration(labelText: 'Email'),
//             ),
//
//             TextField(
//               controller: phone,
//               decoration: InputDecoration(labelText: 'Phone'),
//             ),
//
//             TextField(
//               controller: place,
//               decoration: InputDecoration(labelText: 'Place'),
//             ),
//
//             TextField(
//               controller: post,
//               decoration: InputDecoration(labelText: 'Post'),
//             ),
//
//             TextField(
//               controller: pin,
//               decoration: InputDecoration(labelText: 'PIN'),
//             ),
//
//             SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: saveProfile,
//               child: Text('Update Profile'),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/userhome.dart';
import 'package:url_launcher/url_launcher.dart';
class edit_profile extends StatefulWidget {
  final Joke profile;
  const edit_profile({super.key,required this.profile});

  @override
  State<edit_profile> createState() => _edit_profileState();
}

class _edit_profileState extends State<edit_profile> {
  final name=TextEditingController();
  final email=TextEditingController();
  final phone=TextEditingController();
  final place=TextEditingController();
  final post=TextEditingController();
  final pin=TextEditingController();
  final photo=TextEditingController();
  final lat=TextEditingController();
  final long=TextEditingController();
  @override
  void initState(){
    super.initState();
    name.text=widget.profile.name;
    email.text=widget.profile.email;
    place.text=widget.profile.place;
    post.text=widget.profile.post;
    pin.text=widget.profile.pin;
    phone.text=widget.profile.phone;
    photo.text=widget.profile.photo;
    lat.text=widget.profile.lat;
    long.text=widget.profile.long;


  }
  @override
  void dispose(){
    name.dispose();
    email.dispose();
    phone.dispose();
    place.dispose();
    post.dispose();
    pin.dispose();
    photo.dispose();
    lat.dispose();
    long.dispose();
    super.dispose();



  }
  @override
  void saveprofile() async{
    SharedPreferences sh=await SharedPreferences.getInstance();
    var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_profile'),
    body :{
      'uid':sh.getString('uid').toString(),
      'name':name.text,
      'email':email.text,
      'phone':phone.text,
      'place':place.text,
      'post':post.text,
      'pin':pin.text,
      'photo':photo.text,
      'lat':lat.text,
      'long':long.text,


    },);
    var decoded=jsonDecode(data.body);
    if(decoded['status']=='ok'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully Edited')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Editing failed')));
    }



  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Profile'),leading: IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
      }, icon: Icon(Icons.arrow_back)),),

      body: Center(child: Column(children: [
        TextField(controller: name,
        decoration: InputDecoration(
          hintText: "Enter name",
          border: OutlineInputBorder(),
        ),),
        TextField(controller: email,
          decoration: InputDecoration(
            hintText: "Enter email",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: phone,
          decoration: InputDecoration(
            hintText: "Enter phone",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: place,
          decoration: InputDecoration(
            hintText: "Enter place",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: post,
          decoration: InputDecoration(
            hintText: "Enter post",
            border: OutlineInputBorder(),
          ),),
        TextField(controller: pin,
          decoration: InputDecoration(
            hintText: "Enter pin",
            border: OutlineInputBorder(),
          ),),
        ElevatedButton(onPressed: ()async{
// 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
          final String ipfsUrl = "https://www.google.com/maps/?q=${lat.toString()},${long.toString()}";


// ✅ Convert the string to a Uri object (required by url_launcher)
          final Uri uri = Uri.parse(ipfsUrl);

// 🔍 Check if the URL can be launched
          if (await canLaunchUrl(uri)) {
            // 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } else {
            // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
            throw '❌ Could not launch $ipfsUrl';
          }
        }, child: Text('Track')),

        ElevatedButton(onPressed: saveprofile, child: Text('Edit'))


      ],),),
    );
  }
}
