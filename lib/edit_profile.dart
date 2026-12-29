//
// import 'dart:convert';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart'; // kIsWeb
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/profile.dart';
// import 'package:studdy/userhome.dart';
// import 'package:url_launcher/url_launcher.dart';
// class edit_profile extends StatefulWidget {
//   final Joke profile;
//   const edit_profile({super.key,required this.profile});
//
//   @override
//   State<edit_profile> createState() => _edit_profileState();
// }
//
// class _edit_profileState extends State<edit_profile> {
//   final name=TextEditingController();
//   final email=TextEditingController();
//   final phone=TextEditingController();
//   final place=TextEditingController();
//   final post=TextEditingController();
//   final pin=TextEditingController();
//   final photo=TextEditingController();
//   final lat=TextEditingController();
//   final long=TextEditingController();
//
//   // =====================================================
//   // 📸 FILE UPLOAD VARIABLES
//   // =====================================================
//   PlatformFile? _selectedFile;
//   Uint8List? _webFileBytes;
//   String? _result;
//   bool _isLoading = false;
//
//   // =====================================================
//   // 📸 PICK FILE FUNCTION
//   // =====================================================
//
//
//   // =====================================================
//   // 📸 PICK FILE FUNCTION
//   // =====================================================
//   Future<void> _pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       allowMultiple: false,
//       type: FileType.any, // Any file type allowed
//     );
//
//     if (result != null) {
//       setState(() {
//         _selectedFile = result.files.first;
//         _result = null;
//       });
//
//       if (kIsWeb) {
//         _webFileBytes = result.files.first.bytes;
//       }
//     }
//   }
//   // =====================================================
//   // 📸 END FILE PICK SECTION
//   // =====================================================
//
//
//   @override
//   void initState(){
//     super.initState();
//     name.text=widget.profile.name;
//     email.text=widget.profile.email;
//     place.text=widget.profile.place;
//     post.text=widget.profile.post;
//     pin.text=widget.profile.pin;
//     phone.text=widget.profile.phone;
//     photo.text=widget.profile.photo;
//     lat.text=widget.profile.lat;
//     long.text=widget.profile.long;
//
//
//   }
//   @override
//   void dispose(){
//     name.dispose();
//     email.dispose();
//     phone.dispose();
//     place.dispose();
//     post.dispose();
//     pin.dispose();
//     photo.dispose();
//     lat.dispose();
//     long.dispose();
//     super.dispose();
//
//
//
//   }
//   @override
//   void saveprofile() async{
//     SharedPreferences sh=await SharedPreferences.getInstance();
//     var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_profile'),
//     body :{
//       'uid':sh.getString('uid').toString(),
//       'name':name.text,
//       'email':email.text,
//       'phone':phone.text,
//       'place':place.text,
//       'post':post.text,
//       'pin':pin.text,
//       'photo':photo.text,
//       'lat':lat.text,
//       'long':long.text,
//
//
//     },);
//     var decoded=jsonDecode(data.body);
//     if(decoded['status']=='ok'){
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully Edited')));
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
//     }
//     else{
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Editing failed')));
//     }
//
//
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit Profile'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//       body: Center(child: Column(children: [
//         TextField(controller: name,
//         decoration: InputDecoration(
//           hintText: "Enter name",
//           border: OutlineInputBorder(),
//         ),),
//         TextField(controller: email,
//           decoration: InputDecoration(
//             hintText: "Enter email",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: phone,
//           decoration: InputDecoration(
//             hintText: "Enter phone",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: place,
//           decoration: InputDecoration(
//             hintText: "Enter place",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: post,
//           decoration: InputDecoration(
//             hintText: "Enter post",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: pin,
//           decoration: InputDecoration(
//             hintText: "Enter pin",
//             border: OutlineInputBorder(),
//           ),),
//         // =====================================================
//         // 📸 FILE SELECTOR BUTTON + PREVIEW
//         // =====================================================
//         ElevatedButton.icon(
//           icon: Icon(Icons.upload_file),
//           label: Text("Select File"),
//           onPressed: _pickFile,
//         ),
//         if (_selectedFile != null) ...[
//           SizedBox(height: 10),
//           Text("Selected: ${_selectedFile!.name}"),
//         ],
//         // =====================================================
//         // 📸 END FILE SELECTOR
//         // =====================================================
//
//
//
//         ElevatedButton(onPressed: ()async{
// // 🌐 Define the IPFS or Web URL dynamically from your data (e.g., snapshot)
//           final String ipfsUrl = "https://www.google.com/maps/?q=${lat.toString()},${long.toString()}";
//
//
// // ✅ Convert the string to a Uri object (required by url_launcher)
//           final Uri uri = Uri.parse(ipfsUrl);
//
// // 🔍 Check if the URL can be launched
//           if (await canLaunchUrl(uri)) {
//             // 🚀 Launch the URL in an external application (e.g., browser, PDF viewer)
//             await launchUrl(uri, mode: LaunchMode.externalApplication);
//           } else {
//             // ⚠️ Handle the error gracefully (you can also show a toast/snackbar)
//             throw '❌ Could not launch $ipfsUrl';
//           }
//         }, child: Text('Track')),
//
//         ElevatedButton(onPressed: saveprofile, child: Text('Edit'))
//
//
//       ],),),
//     );
//   }
// }











import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart'; // kIsWeb
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/userhome.dart';
import 'package:url_launcher/url_launcher.dart';

class edit_profile extends StatefulWidget {
  final Joke profile;
  const edit_profile({super.key, required this.profile});

  @override
  State<edit_profile> createState() => _edit_profileState();
}

class _edit_profileState extends State<edit_profile> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final place = TextEditingController();
  final post = TextEditingController();
  final pin = TextEditingController();
  final photo = TextEditingController();
  final lat = TextEditingController();
  final long = TextEditingController();

  PlatformFile? _selectedFile;
  bool _isSubmitting = false;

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
    name.text = widget.profile.name;
    email.text = widget.profile.email;
    place.text = widget.profile.place;
    post.text = widget.profile.post;
    pin.text = widget.profile.pin;
    phone.text = widget.profile.phone;
    photo.text = widget.profile.photo;
    lat.text = widget.profile.lat;
    long.text = widget.profile.long;
  }

  @override
  void dispose() {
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

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (result != null) {
      setState(() {
        _selectedFile = result.files.first;
        photo.text = _selectedFile!.name;
      });
    }
  }

  Future<void> _track() async {
    final String url =
        "https://www.google.com/maps/?q=${lat.text.trim()},${long.text.trim()}";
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

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _textGrey, fontSize: 14),
            prefixIcon: Icon(icon, color: _primary, size: 20),
            filled: true,
            fillColor: _bg,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: _primary, width: 1.6),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _section({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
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
          Row(
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: _primary, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }

  Future<void> _saveprofile() async {
    if (_isSubmitting) return;

    if (name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name is required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/edit_profile'),
        body: {
          'uid': sh.getString('uid').toString(),
          'name': name.text.trim(),
          'email': email.text.trim(),
          'phone': phone.text.trim(),
          'place': place.text.trim(),
          'post': post.text.trim(),
          'pin': pin.text.trim(),
          'photo': photo.text.trim(),
          'lat': lat.text.trim(),
          'long': long.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Successfully Edited'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const profile()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Editing failed')),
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
      if (mounted) setState(() => _isSubmitting = false);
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
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const user_home()),
            );
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _section(
                title: 'Personal Information',
                icon: Icons.person_rounded,
                children: [
                  _buildField(
                    controller: name,
                    label: 'Full Name',
                    hint: 'Enter your name',
                    icon: Icons.badge_rounded,
                  ),
                  _buildField(
                    controller: email,
                    label: 'Email',
                    hint: 'example@email.com',
                    icon: Icons.email_rounded,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  _buildField(
                    controller: phone,
                    label: 'Phone',
                    hint: 'Enter phone number',
                    icon: Icons.phone_rounded,
                    keyboardType: TextInputType.phone,
                  ),
                ],
              ),
              _section(
                title: 'Address Details',
                icon: Icons.location_on_rounded,
                children: [
                  _buildField(
                    controller: place,
                    label: 'Place',
                    hint: 'Enter place',
                    icon: Icons.place_rounded,
                  ),
                  _buildField(
                    controller: post,
                    label: 'Post',
                    hint: 'Enter post',
                    icon: Icons.markunread_mailbox_rounded,
                  ),
                  _buildField(
                    controller: pin,
                    label: 'PIN Code',
                    hint: 'Enter PIN',
                    icon: Icons.pin_drop_rounded,
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
              _section(
                title: 'Photo',
                icon: Icons.photo_camera_rounded,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: _bg,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: _border),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.image_rounded,
                                color: _primary,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _selectedFile?.name ??
                                      (photo.text.isEmpty
                                          ? 'No file selected'
                                          : photo.text),
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: _selectedFile != null ||
                                        photo.text.isNotEmpty
                                        ? _textDark
                                        : _textGrey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _pickFile,
                          icon: const Icon(Icons.upload_file_rounded, size: 18),
                          label: const Text('Pick'),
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
                ],
              ),
              _section(
                title: 'Location',
                icon: Icons.my_location_rounded,
                children: [
                  _buildField(
                    controller: lat,
                    label: 'Latitude',
                    hint: 'e.g. 11.2588',
                    icon: Icons.explore_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                  ),
                  _buildField(
                    controller: long,
                    label: 'Longitude',
                    hint: 'e.g. 75.7804',
                    icon: Icons.public_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                  ),
                  SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _track,
                      icon: const Icon(Icons.map_rounded, size: 18),
                      label: const Text('Track on Map'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _primary,
                        side: const BorderSide(color: _primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _saveprofile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: Colors.white,
                    ),
                  )
                      : const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}