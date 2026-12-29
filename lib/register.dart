// import 'dart:convert';
// import 'dart:math';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/login.dart';
// import 'package:studdy/userhome.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart'; // kIsWeb
// import 'dart:typed_data';
//
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// class register extends StatefulWidget {
//   const register({super.key});
//
//   @override
//   State<register> createState() => _registerState();
// }
//
// class _registerState extends State<register> {
//   final name=TextEditingController();
//   final email=TextEditingController();
//   final place=TextEditingController();
//   final post=TextEditingController();
//   final pin=TextEditingController();
//   final phone=TextEditingController();
//   final lat=TextEditingController();
//   final long=TextEditingController();
//   final password=TextEditingController();
//   final confirmPassword=TextEditingController();
//
//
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
//
//
//   String? selectedAreaId;
//   List<Map<String, String>> areaList = [];
//
//   // 📍📍📍 LOCATION VARIABLES START 📍📍📍
//   LatLng? selectedLocation;
//   final MapController _mapController = MapController();
//   bool _gettingLocation = false;
//   // 📍📍📍 LOCATION VARIABLES END 📍📍📍
//
//
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//
//
//   // 📍📍📍 LOCATION LOGIC START 📍📍📍
//   Future<void> _useCurrentLocation() async {
//     setState(() => _gettingLocation = true);
//
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         _showSnack("Enable location services", Colors.orange);
//         setState(() => _gettingLocation = false);
//         return;
//       }
//
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//       }
//
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         _showSnack("Location permission denied", Colors.red);
//         setState(() => _gettingLocation = false);
//         return;
//       }
//
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//
//       LatLng current =
//       LatLng(position.latitude, position.longitude);
//
//       setState(() {
//         selectedLocation = current;
//         _gettingLocation = false;
//       });
//
//       _mapController.move(current, 15);
//       _showSnack("Location captured successfully", Colors.green);
//     } catch (e) {
//       _showSnack("Error getting location", Colors.red);
//       setState(() => _gettingLocation = false);
//     }
//   }
//   // 📍📍📍 LOCATION LOGIC END 📍📍📍
//
//   void _showSnack(String msg, Color color) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
//   }
//
//
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Registration'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: SingleChildScrollView(child: Center(child: Column(children: [
//
//
//         TextField(controller: name,
//           decoration: InputDecoration(
//             hintText: "Name",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: email,
//           decoration: InputDecoration(
//             hintText: "email",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: phone,
//           decoration: InputDecoration(
//             hintText: "phone",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: place,
//           decoration: InputDecoration(
//             hintText: "place",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: post,
//           decoration: InputDecoration(
//             hintText: "post",
//             border: OutlineInputBorder(),
//           ),),
//
//         TextField(controller: pin,
//           decoration: InputDecoration(
//             hintText: "pin",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: password,
//           decoration: InputDecoration(
//             hintText: "password",
//             border: OutlineInputBorder(),
//           ),), TextField(controller: confirmPassword,
//           decoration: InputDecoration(
//             hintText: "confirmPassword",
//             border: OutlineInputBorder(),
//           ),),
//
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
//
//         // 🗺️🗺️🗺️ MAP LOCATION UI START 🗺️🗺️🗺️
//         SizedBox(
//           height: 250,
//           child: FlutterMap(
//             mapController: _mapController,
//             options: MapOptions(
//               initialCenter: selectedLocation ??
//                   LatLng(11.2588, 75.7804),
//               initialZoom: 12,
//               onTap: (_, point) {
//                 setState(() => selectedLocation = point);
//                 _mapController.move(point, 15);
//               },
//             ),
//             children: [
//               TileLayer(
//                 urlTemplate:
//                 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//                 subdomains: const ['a', 'b', 'c'],
//               ),
//               if (selectedLocation != null)
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       point: selectedLocation!,
//                       child: const Icon(
//                         Icons.location_on,
//                         color: Colors.red,
//                         size: 40,
//                       ),
//                     ),
//                   ],
//                 ),
//             ],
//           ),
//         ),
//         // 🗺️🗺️🗺️ MAP LOCATION UI END 🗺️🗺️🗺️
//
//         const SizedBox(height: 12),
//
//         // 📍📍📍 USE CURRENT LOCATION BUTTON START 📍📍📍
//         ElevatedButton.icon(
//           onPressed:
//           _gettingLocation ? null : _useCurrentLocation,
//           icon: _gettingLocation
//               ? const SizedBox(
//             width: 16,
//             height: 16,
//             child: CircularProgressIndicator(
//               strokeWidth: 2,
//               color: Colors.white,
//             ),
//           )
//               : const Icon(Icons.my_location),
//           label: Text(_gettingLocation
//               ? "Getting Location..."
//               : "Use Current Location"),
//         ),
//         // 📍📍📍 USE CURRENT LOCATION BUTTON END 📍📍📍
//
//
//
//
//
//
//
//
//         ElevatedButton(onPressed: ()async{
//
//
//           SharedPreferences sh=await SharedPreferences.getInstance();
//
//           // =====================================================
//           // 🌐 SERVER REQUEST (POST to Django)
//           // =====================================================
//           var request =   await http.MultipartRequest(
//               'POST',
//               Uri.parse('${sh.getString('ip')}/user_register')
//           );
//
//           // 🔹 Normal Form Data
//           request.fields['name'] = name.text;
//           request.fields['email'] = email.text;
//           request.fields['place'] = place.text;
//           request.fields['post'] = post.text;
//           request.fields['pin'] = pin.text;
//           request.fields['phone'] = phone.text;
//           request.fields['confirmPassword']=confirmPassword.text;
//           request.fields['password']=password.text;
//           request.fields['lat'] = selectedLocation!.latitude.toString();
//           request.fields['long'] = selectedLocation!.longitude.toString();
//
//           request.fields['uid'] = sh.getString('uid').toString();
//
//           // 🔹 File Upload Part
//           if (kIsWeb) {
//             request.files.add(http.MultipartFile.fromBytes(
//               'file',
//               _webFileBytes!,
//               filename: _selectedFile!.name,
//             ));
//           } else {
//             request.files.add(await http.MultipartFile.fromPath(
//               'file',
//               _selectedFile!.path!,
//             ));
//           }
//           // =====================================================
//           // 🌐 END SERVER UPLOAD SECTION
//           // =====================================================
//
//           // var response = await request.send();
//           var streamedResponse =await request.send();
//           var response = await http.Response.fromStream(streamedResponse);
//           var decodedata=jsonDecode(response.body);
//           if (decodedata['status']=='ok'){
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully registered')));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//           }
//           else if (decodedata['status']=='Email already exists'){
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Email already exists')));
//           }
//           else if (decodedata['status']=='Phone already exists'){
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Phone already exists')));
//           }
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password Mismatch')));
//           }
//
//
//
//
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//
//
//
//
//
//         }, child: Text('Register')),
//
//
//         ElevatedButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>login()));
//         }, child: Text('Login'))
//
//
//       ],),), )
//
//
//
//     );
//   }
// }
//
// /* 📍📍📍 LOCATION PICKER SCREEN START 📍📍📍 */
// class LocationPicker extends StatefulWidget {
//   final LatLng initial;
//   const LocationPicker({Key? key, required this.initial}) : super(key: key);
//
//   @override
//   State<LocationPicker> createState() => _LocationPickerState();
// }
//
// class _LocationPickerState extends State<LocationPicker> {
//   late LatLng picked;
//   final MapController _mapController = MapController();
//
//   @override
//   void initState() {
//     super.initState();
//     picked = widget.initial;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Pick Location"),
//         backgroundColor: Colors.green,
//       ),
//       body: FlutterMap(
//         mapController: _mapController,
//         options: MapOptions(
//           initialCenter: picked,
//           initialZoom: 13,
//           onTap: (_, point) => setState(() => picked = point),
//         ),
//         children: [
//           TileLayer(
//             urlTemplate:
//             'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 point: picked,
//                 child: const Icon(Icons.location_on,
//                     color: Colors.red, size: 40),
//               ),
//             ],
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => Navigator.pop(context, picked),
//         child: const Icon(Icons.check),
//       ),
//     );
//   }
// }
// /* 📍📍📍 LOCATION PICKER SCREEN END 📍📍📍 */




















//
//
//
// import 'dart:convert';
// import 'dart:typed_data';
//
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'package:latlong2/latlong.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/login.dart';
//
// class register extends StatefulWidget {
//   const register({super.key});
//
//   @override
//   State<register> createState() => _registerState();
// }
//
// class _registerState extends State<register> {
//   final name = TextEditingController();
//   final email = TextEditingController();
//   final place = TextEditingController();
//   final post = TextEditingController();
//   final pin = TextEditingController();
//   final phone = TextEditingController();
//   final password = TextEditingController();
//   final confirmPassword = TextEditingController();
//
//   PlatformFile? _selectedFile;
//   Uint8List? _webFileBytes;
//   bool _isLoading = false;
//   bool _gettingLocation = false;
//
//   LatLng? selectedLocation;
//   final MapController _mapController = MapController();
//
//   // Emerald & Deep Forest Theme
//   static const Color primary = Color(0xFF059669);
//   static const Color primaryDark = Color(0xFF064E3B);
//   static const Color accent = Color(0xFF0D9488);
//   static const Color coral = Color(0xFFF43F5E);
//   static const Color darkText = Color(0xFF16221E);
//   static const Color mutedText = Color(0xFF7B8A85);
//   static const Color bg = Color(0xFFF6F9F8);
//   static const Color border = Color(0xFFE9F0ED);
//
//   // Aesthetic visible study/graduation hero image
//   static const String _heroImage =
//       'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80';
//
//   @override
//   void dispose() {
//     name.dispose();
//     email.dispose();
//     place.dispose();
//     post.dispose();
//     pin.dispose();
//     phone.dispose();
//     password.dispose();
//     confirmPassword.dispose();
//     super.dispose();
//   }
//
//   void _snack(String msg, {bool ok = false}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(msg),
//         backgroundColor: ok ? accent : coral,
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }
//
//   Future<void> _pickFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       allowMultiple: false,
//       type: FileType.any,
//     );
//     if (result != null) {
//       setState(() {
//         _selectedFile = result.files.first;
//         if (kIsWeb) _webFileBytes = result.files.first.bytes;
//       });
//     }
//   }
//
//   Future<void> _useCurrentLocation() async {
//     setState(() => _gettingLocation = true);
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) {
//         _snack('Enable location services');
//         return;
//       }
//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied) {
//         permission = await Geolocator.requestPermission();
//       }
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         _snack('Location permission denied');
//         return;
//       }
//       Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       LatLng current = LatLng(position.latitude, position.longitude);
//       setState(() => selectedLocation = current);
//       _mapController.move(current, 15);
//       _snack('Location captured', ok: true);
//     } catch (e) {
//       _snack('Error getting location');
//     } finally {
//       if (mounted) setState(() => _gettingLocation = false);
//     }
//   }
//
//   Future<void> _submit() async {
//     if (selectedLocation == null) {
//       _snack('Please select your location on the map');
//       return;
//     }
//     if (_selectedFile == null) {
//       _snack('Please upload a profile picture');
//       return;
//     }
//     if (password.text != confirmPassword.text) {
//       _snack('Passwords do not match');
//       return;
//     }
//
//     setState(() => _isLoading = true);
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       var request = http.MultipartRequest(
//         'POST',
//         Uri.parse('${sh.getString('ip')}/user_register'),
//       );
//       request.fields['name'] = name.text.trim();
//       request.fields['email'] = email.text.trim();
//       request.fields['place'] = place.text.trim();
//       request.fields['post'] = post.text.trim();
//       request.fields['pin'] = pin.text.trim();
//       request.fields['phone'] = phone.text.trim();
//       request.fields['password'] = password.text;
//       request.fields['confirmPassword'] = confirmPassword.text;
//       request.fields['lat'] = selectedLocation!.latitude.toString();
//       request.fields['long'] = selectedLocation!.longitude.toString();
//       request.fields['uid'] = sh.getString('uid').toString();
//
//       if (kIsWeb) {
//         request.files.add(http.MultipartFile.fromBytes(
//           'file',
//           _webFileBytes!,
//           filename: _selectedFile!.name,
//         ));
//       } else {
//         request.files.add(await http.MultipartFile.fromPath(
//           'file',
//           _selectedFile!.path!,
//         ));
//       }
//
//       var streamedResponse = await request.send();
//       var response = await http.Response.fromStream(streamedResponse);
//       var decoded = jsonDecode(response.body);
//
//       if (!mounted) return;
//
//       if (decoded['status'] == 'ok') {
//         _snack('Registered successfully', ok: true);
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const login()),
//         );
//       } else if (decoded['status'] == 'Email already exists') {
//         _snack('Email already exists');
//       } else if (decoded['status'] == 'Phone already exists') {
//         _snack('Phone already exists');
//       } else {
//         _snack('Password mismatch or invalid data');
//       }
//     } catch (e) {
//       if (!mounted) return;
//       _snack('Registration failed. Check server.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: bg,
//       body: SingleChildScrollView(
//         physics: const BouncingScrollPhysics(),
//         child: Column(
//           children: [
//             // ================= CLEAR HERO IMAGE HEADER =================
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 Container(
//                   height: screenHeight * 0.34,
//                   width: double.infinity,
//                   decoration: const BoxDecoration(
//                     borderRadius: BorderRadius.vertical(
//                       bottom: Radius.circular(36),
//                     ),
//                   ),
//                   child: ClipRRect(
//                     borderRadius: const BorderRadius.vertical(
//                       bottom: Radius.circular(36),
//                     ),
//                     child: Stack(
//                       fit: StackFit.expand,
//                       children: [
//                         // Study hero image — clearly visible
//                         Image.network(
//                           _heroImage,
//                           fit: BoxFit.cover,
//                           loadingBuilder: (context, child, progress) {
//                             if (progress == null) return child;
//                             return Container(
//                               decoration: const BoxDecoration(
//                                 gradient: LinearGradient(
//                                   colors: [Color(0xFF34D399), primaryDark],
//                                   begin: Alignment.topLeft,
//                                   end: Alignment.bottomRight,
//                                 ),
//                               ),
//                             );
//                           },
//                           errorBuilder: (context, error, stackTrace) => Container(
//                             decoration: const BoxDecoration(
//                               gradient: LinearGradient(
//                                 colors: [Color(0xFF34D399), primaryDark],
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                               ),
//                             ),
//                             child: const Icon(
//                               Icons.school_rounded,
//                               color: Colors.white54,
//                               size: 90,
//                             ),
//                           ),
//                         ),
//
//                         // Lighter scrim so image stays clearly visible
//                         DecoratedBox(
//                           decoration: BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topCenter,
//                               end: Alignment.bottomCenter,
//                               colors: [
//                                 Colors.black.withOpacity(0.25),
//                                 Colors.transparent,
//                                 primaryDark.withOpacity(0.72),
//                               ],
//                               stops: const [0.0, 0.45, 1.0],
//                             ),
//                           ),
//                         ),
//
//                         // Header content
//                         SafeArea(
//                           bottom: false,
//                           child: Padding(
//                             padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     _glassCircleButton(
//                                       icon: Icons.arrow_back_rounded,
//                                       onTap: () => Navigator.pop(context),
//                                     ),
//                                     const SizedBox(width: 12),
//                                     const Icon(
//                                       Icons.auto_stories_rounded,
//                                       color: Colors.white,
//                                       size: 22,
//                                     ),
//                                     const SizedBox(width: 6),
//                                     const Text(
//                                       'Studdy',
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 19,
//                                         fontWeight: FontWeight.w800,
//                                         letterSpacing: -0.3,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const Spacer(),
//                                 const Text(
//                                   'Create Account',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 27,
//                                     fontWeight: FontWeight.w800,
//                                     letterSpacing: -0.5,
//                                     height: 1.15,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 5),
//                                 Text(
//                                   'Join Studdy and start planning smarter',
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.92),
//                                     fontSize: 13.5,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 36),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 // Overlapping profile avatar picker badge on hero bottom edge
//                 Positioned(
//                   bottom: -46,
//                   left: 0,
//                   right: 0,
//                   child: Center(child: _buildAvatarPicker()),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 62),
//
//             // ================= FORM CONTENT =================
//             Padding(
//               padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Personal Info Card
//                   _buildSectionCard(
//                     title: 'Personal Info',
//                     icon: Icons.person_rounded,
//                     children: [
//                       _inputField(
//                         name,
//                         'Full name',
//                         Icons.person_outline_rounded,
//                       ),
//                       const SizedBox(height: 12),
//                       _inputField(
//                         email,
//                         'Email',
//                         Icons.mail_outline_rounded,
//                         keyboard: TextInputType.emailAddress,
//                       ),
//                       const SizedBox(height: 12),
//                       _inputField(
//                         phone,
//                         'Phone',
//                         Icons.phone_outlined,
//                         keyboard: TextInputType.phone,
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   // Address Card
//                   _buildSectionCard(
//                     title: 'Address',
//                     icon: Icons.location_city_rounded,
//                     children: [
//                       _inputField(
//                         place,
//                         'Place',
//                         Icons.location_city_rounded,
//                       ),
//                       const SizedBox(height: 12),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: _inputField(
//                               post,
//                               'Post',
//                               Icons.markunread_mailbox_outlined,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: _inputField(
//                               pin,
//                               'Pin code',
//                               Icons.pin_drop_outlined,
//                               keyboard: TextInputType.number,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   // Location Card
//                   _buildSectionCard(
//                     title: 'Location on Map',
//                     icon: Icons.map_rounded,
//                     children: [
//                       _buildMapCard(),
//                       const SizedBox(height: 12),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 48,
//                         child: OutlinedButton.icon(
//                           onPressed:
//                           _gettingLocation ? null : _useCurrentLocation,
//                           icon: _gettingLocation
//                               ? const SizedBox(
//                             height: 16,
//                             width: 16,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                             ),
//                           )
//                               : const Icon(Icons.my_location_rounded, size: 19),
//                           label: Text(
//                             _gettingLocation
//                                 ? 'Getting location...'
//                                 : 'Use current location',
//                             style: const TextStyle(
//                               fontSize: 13.5,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: primary,
//                             side: const BorderSide(color: primary, width: 1.5),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(13),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   // Security Card
//                   _buildSectionCard(
//                     title: 'Security',
//                     icon: Icons.shield_rounded,
//                     children: [
//                       _inputField(
//                         password,
//                         'Password',
//                         Icons.lock_outline_rounded,
//                         obscure: true,
//                       ),
//                       const SizedBox(height: 12),
//                       _inputField(
//                         confirmPassword,
//                         'Confirm Password',
//                         Icons.lock_outline_rounded,
//                         obscure: true,
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 26),
//
//                   // Register button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 54,
//                     child: ElevatedButton(
//                       onPressed: _isLoading ? null : _submit,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: primary,
//                         foregroundColor: Colors.white,
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                       ),
//                       child: _isLoading
//                           ? const SizedBox(
//                         height: 22,
//                         width: 22,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2.5,
//                         ),
//                       )
//                           : const Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             'Create Account',
//                             style: TextStyle(
//                               fontSize: 15.5,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Icon(Icons.arrow_forward_rounded, size: 18),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   // Sign in link
//                   Center(
//                     child: TextButton(
//                       onPressed: () => Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (_) => const login()),
//                       ),
//                       style: TextButton.styleFrom(foregroundColor: primary),
//                       child: const Text(
//                         'Already have an account? Sign in',
//                         style: TextStyle(
//                           fontSize: 13,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _glassCircleButton({
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.22),
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: Colors.white.withOpacity(0.4),
//           ),
//         ),
//         child: Icon(icon, color: Colors.white, size: 20),
//       ),
//     );
//   }
//
//   // ================= SECTION CARD =================
//   Widget _buildSectionCard({
//     required String title,
//     required IconData icon,
//     required List<Widget> children,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//         border: Border.all(color: border),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF16221E).withOpacity(0.05),
//             blurRadius: 16,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 height: 34,
//                 width: 34,
//                 decoration: BoxDecoration(
//                   color: primary.withOpacity(0.10),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: primary, size: 18),
//               ),
//               const SizedBox(width: 10),
//               Text(
//                 title.toUpperCase(),
//                 style: const TextStyle(
//                   fontSize: 11.5,
//                   fontWeight: FontWeight.w800,
//                   color: mutedText,
//                   letterSpacing: 1.0,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           ...children,
//         ],
//       ),
//     );
//   }
//
//   // ================= INPUT FIELD =================
//   Widget _inputField(
//       TextEditingController controller,
//       String label,
//       IconData icon, {
//         bool obscure = false,
//         TextInputType? keyboard,
//       }) {
//     return TextField(
//       controller: controller,
//       obscureText: obscure,
//       keyboardType: keyboard,
//       style: const TextStyle(
//         fontSize: 14,
//         fontWeight: FontWeight.w600,
//         color: darkText,
//       ),
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: mutedText, fontSize: 13),
//         prefixIcon: Icon(icon, color: primary, size: 20),
//         filled: true,
//         fillColor: const Color(0xFFF9FAFB),
//         contentPadding:
//         const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: border),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: border),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(14),
//           borderSide: const BorderSide(color: primary, width: 1.8),
//         ),
//       ),
//     );
//   }
//
//   // ================= AVATAR PICKER =================
//   Widget _buildAvatarPicker() {
//     return _Hoverable(
//       onTap: _pickFile,
//       builder: (hover) => AnimatedScale(
//         scale: hover ? 1.05 : 1.0,
//         duration: const Duration(milliseconds: 200),
//         curve: Curves.easeOutCubic,
//         child: Column(
//           children: [
//             Container(
//               height: 96,
//               width: 96,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white,
//                 border: Border.all(
//                   color: hover ? primary : Colors.white,
//                   width: 3,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: const Color(0xFF16221E).withOpacity(0.18),
//                     blurRadius: 18,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: _selectedFile != null && kIsWeb && _webFileBytes != null
//                   ? ClipOval(
//                 child: Image.memory(
//                   _webFileBytes!,
//                   fit: BoxFit.cover,
//                   width: 90,
//                   height: 90,
//                 ),
//               )
//                   : const Icon(
//                 Icons.add_a_photo_rounded,
//                 color: primary,
//                 size: 34,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.08),
//                     blurRadius: 8,
//                     offset: const Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Text(
//                 _selectedFile != null
//                     ? _selectedFile!.name
//                     : 'Upload profile photo',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.w700,
//                   color: hover ? primary : mutedText,
//                 ),
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ================= MAP CARD =================
//   Widget _buildMapCard() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: border),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: SizedBox(
//         height: 230,
//         child: Stack(
//           children: [
//             FlutterMap(
//               mapController: _mapController,
//               options: MapOptions(
//                 initialCenter:
//                 selectedLocation ?? const LatLng(11.2588, 75.7804),
//                 initialZoom: 12,
//                 onTap: (_, point) {
//                   setState(() => selectedLocation = point);
//                   _mapController.move(point, 15);
//                 },
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate:
//                   'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//                   subdomains: const ['a', 'b', 'c'],
//                 ),
//                 if (selectedLocation != null)
//                   MarkerLayer(
//                     markers: [
//                       Marker(
//                         point: selectedLocation!,
//                         child: const Icon(
//                           Icons.location_on_rounded,
//                           color: coral,
//                           size: 40,
//                         ),
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//             Positioned(
//               bottom: 10,
//               left: 10,
//               right: 10,
//               child: Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       selectedLocation != null
//                           ? Icons.check_circle_rounded
//                           : Icons.touch_app_rounded,
//                       color: primary,
//                       size: 16,
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         selectedLocation != null
//                             ? 'Lat: ${selectedLocation!.latitude.toStringAsFixed(4)}, '
//                             'Lng: ${selectedLocation!.longitude.toStringAsFixed(4)}'
//                             : 'Tap on the map to pick your location',
//                         style: const TextStyle(
//                           fontSize: 11.5,
//                           fontWeight: FontWeight.w600,
//                           color: darkText,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// // -------- shared hover wrapper --------
// class _Hoverable extends StatefulWidget {
//   const _Hoverable({required this.builder, this.onTap});
//   final Widget Function(bool hover) builder;
//   final VoidCallback? onTap;
//
//   @override
//   State<_Hoverable> createState() => _HoverableState();
// }
//
// class _HoverableState extends State<_Hoverable> {
//   bool _hover = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: widget.onTap != null
//           ? SystemMouseCursors.click
//           : SystemMouseCursors.basic,
//       onEnter: (_) => setState(() => _hover = true),
//       onExit: (_) => setState(() => _hover = false),
//       child: GestureDetector(
//         behavior: HitTestBehavior.opaque,
//         onTap: widget.onTap,
//         child: widget.builder(_hover),
//       ),
//     );
//   }
// }




import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/login.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {

  // ================= TEXT CONTROLLERS =================

  final name = TextEditingController();
  final email = TextEditingController();
  final place = TextEditingController();
  final post = TextEditingController();
  final pin = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  // ================= FILE VARIABLES =================

  PlatformFile? _selectedFile;
  Uint8List? _webFileBytes;

  bool _isLoading = false;
  bool _gettingLocation = false;

  // ================= LOCATION VARIABLES =================

  LatLng? selectedLocation;

  final MapController _mapController = MapController();

  // ================= THEME COLORS =================

  static const Color primary = Color(0xFF059669);
  static const Color primaryDark = Color(0xFF064E3B);
  static const Color accent = Color(0xFF0D9488);
  static const Color coral = Color(0xFFF43F5E);
  static const Color darkText = Color(0xFF16221E);
  static const Color mutedText = Color(0xFF7B8A85);
  static const Color bg = Color(0xFFF6F9F8);
  static const Color border = Color(0xFFE9F0ED);

  // ================= HERO IMAGE =================

  static const String _heroImage =
      'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80';

  // ================= DISPOSE =================

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    place.dispose();
    post.dispose();
    pin.dispose();
    phone.dispose();
    password.dispose();
    confirmPassword.dispose();

    super.dispose();
  }

  // ================= SNACKBAR =================

  void _snack(String msg, {bool ok = false}) {

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: ok ? accent : coral,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ================= PICK PROFILE PHOTO =================

  Future<void> _pickFile() async {

    try {

      FilePickerResult? result =
      await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.image,
        withData: true,
      );

      if (result != null) {

        if (!mounted) return;

        setState(() {

          _selectedFile = result.files.first;

          _webFileBytes = result.files.first.bytes;

        });

      }

    } catch (e) {

      _snack('Unable to select image');

    }
  }

  // ================= CURRENT LOCATION TRACKING =================

  Future<void> _useCurrentLocation() async {

    if (_gettingLocation) return;

    setState(() {
      _gettingLocation = true;
    });

    try {

      // STEP 1: Check whether GPS is enabled

      bool serviceEnabled =
      await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {

        _snack('Please enable GPS location');

        await Geolocator.openLocationSettings();

        return;
      }

      // STEP 2: Check permission

      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {

        permission =
        await Geolocator.requestPermission();

      }

      // STEP 3: Check permanently denied permission

      if (permission == LocationPermission.deniedForever) {

        _snack('Location permission permanently denied');

        await Geolocator.openAppSettings();

        return;
      }

      if (permission == LocationPermission.denied) {

        _snack('Please allow location permission');

        return;
      }

      // STEP 4: Get actual GPS coordinates

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 30),
      );

      // STEP 5: Convert coordinates to LatLng

      LatLng currentLocation = LatLng(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      // STEP 6: Save current location

      setState(() {

        selectedLocation = currentLocation;

      });

      // STEP 7: Move map to current location

      _mapController.move(
        currentLocation,
        16,
      );

      // STEP 8: Show success message

      _snack(
        'Location captured successfully',
        ok: true,
      );

    } catch (e) {

      _snack('Location error: $e');

    } finally {

      if (mounted) {

        setState(() {

          _gettingLocation = false;

        });

      }
    }
  }

  // ================= SUBMIT REGISTRATION =================

  Future<void> _submit() async {

    // Check location

    if (selectedLocation == null) {

      _snack('Please select your location on the map');

      return;
    }

    // Check profile image

    if (_selectedFile == null) {

      _snack('Please upload a profile picture');

      return;
    }

    // Check password

    if (password.text.isEmpty ||
        confirmPassword.text.isEmpty) {

      _snack('Please enter both passwords');

      return;
    }

    if (password.text != confirmPassword.text) {

      _snack('Passwords do not match');

      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {

      SharedPreferences sh =
      await SharedPreferences.getInstance();

      // Get server IP

      String baseUrl =
      (sh.getString('ip') ?? '').trim();

      if (baseUrl.isEmpty) {

        throw Exception('Server IP is not configured');

      }

      // Remove trailing slash

      baseUrl = baseUrl.replaceFirst(
        RegExp(r'/+$'),
        '',
      );

      // Django registration URL

      Uri url = Uri.parse(
        '$baseUrl/user_register',
      );

      var request = http.MultipartRequest(
        'POST',
        url,
      );

      // ================= TEXT FIELDS =================

      request.fields['name'] = name.text.trim();

      request.fields['email'] = email.text.trim();

      request.fields['place'] = place.text.trim();

      request.fields['post'] = post.text.trim();

      request.fields['pin'] = pin.text.trim();

      request.fields['phone'] = phone.text.trim();

      request.fields['password'] = password.text;

      request.fields['confirmPassword'] =
          confirmPassword.text;

      // ================= LOCATION FIELDS =================

      request.fields['lat'] =
          selectedLocation!.latitude.toString();

      request.fields['long'] =
          selectedLocation!.longitude.toString();

      // ================= PROFILE PHOTO =================

      if (_webFileBytes != null) {

        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            _webFileBytes!,
            filename: _selectedFile!.name,
          ),
        );

      } else if (!kIsWeb && _selectedFile!.path != null) {

        request.files.add(
          await http.MultipartFile.fromPath(
            'file',
            _selectedFile!.path!,
          ),
        );

      } else {

        throw Exception('Unable to read selected image');

      }

      // ================= SEND REQUEST =================

      var streamedResponse = await request.send();

      var response =
      await http.Response.fromStream(streamedResponse);

      print('Registration response: ${response.body}');

      if (response.statusCode < 200 ||
          response.statusCode >= 300) {

        throw Exception(
          'Server error: ${response.statusCode}',
        );
      }

      var decoded = jsonDecode(response.body);

      if (!mounted) return;

      // ================= RESPONSE HANDLING =================

      if (decoded['status'] == 'ok') {

        _snack(
          'Registered successfully',
          ok: true,
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const login(),
          ),
        );

      } else if (decoded['status'] ==
          'Email already exists') {

        _snack('Email already exists');

      } else if (decoded['status'] ==
          'Phone already exists') {

        _snack('Phone already exists');

      } else if (decoded['status'] ==
          'Password Mismatch') {

        _snack('Passwords do not match');

      } else {

        _snack(
          decoded['status']?.toString() ??
              'Invalid registration details',
        );

      }

    } catch (e) {

      if (!mounted) return;

      print('Registration error: $e');

      _snack('Registration failed: $e');

    } finally {

      if (mounted) {

        setState(() {

          _isLoading = false;

        });

      }
    }
  }

  // ================= MAIN BUILD =================

  @override
  Widget build(BuildContext context) {

    final double screenHeight =
        MediaQuery.of(context).size.height;

    return Scaffold(

      backgroundColor: bg,

      body: SingleChildScrollView(

        physics: const BouncingScrollPhysics(),

        child: Column(

          children: [

            // ================= HERO IMAGE HEADER =================

            Stack(

              clipBehavior: Clip.none,

              children: [

                Container(

                  height: screenHeight * 0.34,

                  width: double.infinity,

                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(36),
                    ),
                  ),

                  child: ClipRRect(

                    borderRadius:
                    const BorderRadius.vertical(
                      bottom: Radius.circular(36),
                    ),

                    child: Stack(

                      fit: StackFit.expand,

                      children: [

                        Image.network(

                          _heroImage,

                          fit: BoxFit.cover,

                          loadingBuilder:
                              (context, child, progress) {

                            if (progress == null) {
                              return child;
                            }

                            return Container(

                              decoration:
                              const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF34D399),
                                    primaryDark,
                                  ],
                                ),
                              ),

                            );
                          },

                          errorBuilder:
                              (context, error, stackTrace) {

                            return Container(

                              decoration:
                              const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF34D399),
                                    primaryDark,
                                  ],
                                ),
                              ),

                              child: const Icon(
                                Icons.school_rounded,
                                color: Colors.white54,
                                size: 90,
                              ),

                            );
                          },
                        ),

                        // Image overlay

                        DecoratedBox(

                          decoration: BoxDecoration(

                            gradient: LinearGradient(

                              begin: Alignment.topCenter,

                              end: Alignment.bottomCenter,

                              colors: [
                                Colors.black.withOpacity(0.25),
                                Colors.transparent,
                                primaryDark.withOpacity(0.72),
                              ],

                              stops: const [
                                0.0,
                                0.45,
                                1.0,
                              ],

                            ),

                          ),

                        ),

                        // Header content

                        SafeArea(

                          bottom: false,

                          child: Padding(

                            padding:
                            const EdgeInsets.fromLTRB(
                              20,
                              12,
                              20,
                              0,
                            ),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Row(

                                  children: [

                                    _glassCircleButton(
                                      icon:
                                      Icons.arrow_back_rounded,
                                      onTap: () =>
                                          Navigator.pop(context),
                                    ),

                                    const SizedBox(width: 12),

                                    const Icon(
                                      Icons.auto_stories_rounded,
                                      color: Colors.white,
                                      size: 22,
                                    ),

                                    const SizedBox(width: 6),

                                    const Text(
                                      'Studdy',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 19,
                                        fontWeight:
                                        FontWeight.w800,
                                      ),
                                    ),

                                  ],

                                ),

                                const Spacer(),

                                const Text(
                                  'Create Account',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  'Join Studdy and start planning smarter',
                                  style: TextStyle(
                                    color:
                                    Colors.white.withOpacity(0.92),
                                    fontSize: 13.5,
                                  ),
                                ),

                                const SizedBox(height: 36),

                              ],

                            ),

                          ),

                        ),

                      ],

                    ),

                  ),

                ),

                // Profile photo picker

                Positioned(

                  bottom: -46,

                  left: 0,

                  right: 0,

                  child: Center(
                    child: _buildAvatarPicker(),
                  ),

                ),

              ],

            ),

            const SizedBox(height: 62),

            // ================= FORM CONTENT =================

            Padding(

              padding:
              const EdgeInsets.fromLTRB(20, 0, 20, 30),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ================= PERSONAL INFORMATION =================

                  _buildSectionCard(

                    title: 'Personal Info',

                    icon: Icons.person_rounded,

                    children: [

                      _inputField(
                        name,
                        'Full name',
                        Icons.person_outline_rounded,
                      ),

                      const SizedBox(height: 12),

                      _inputField(
                        email,
                        'Email',
                        Icons.mail_outline_rounded,
                        keyboard:
                        TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 12),

                      _inputField(
                        phone,
                        'Phone',
                        Icons.phone_outlined,
                        keyboard: TextInputType.phone,
                      ),

                    ],

                  ),

                  const SizedBox(height: 16),

                  // ================= ADDRESS =================

                  _buildSectionCard(

                    title: 'Address',

                    icon: Icons.location_city_rounded,

                    children: [

                      _inputField(
                        place,
                        'Place',
                        Icons.location_city_rounded,
                      ),

                      const SizedBox(height: 12),

                      Row(

                        children: [

                          Expanded(

                            child: _inputField(
                              post,
                              'Post',
                              Icons.markunread_mailbox_outlined,
                            ),

                          ),

                          const SizedBox(width: 12),

                          Expanded(

                            child: _inputField(
                              pin,
                              'Pin code',
                              Icons.pin_drop_outlined,
                              keyboard:
                              TextInputType.number,
                            ),

                          ),

                        ],

                      ),

                    ],

                  ),

                  const SizedBox(height: 16),

                  // ================= LOCATION ON MAP =================

                  _buildSectionCard(

                    title: 'Location on Map',

                    icon: Icons.map_rounded,

                    children: [

                      _buildMapCard(),

                      const SizedBox(height: 12),

                      // Use current GPS location button

                      SizedBox(

                        width: double.infinity,

                        height: 48,

                        child: OutlinedButton.icon(

                          onPressed: _gettingLocation
                              ? null
                              : _useCurrentLocation,

                          icon: _gettingLocation
                              ? const SizedBox(
                            height: 16,
                            width: 16,
                            child:
                            CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                              : const Icon(
                            Icons.my_location_rounded,
                            size: 19,
                          ),

                          label: Text(

                            _gettingLocation
                                ? 'Getting location...'
                                : 'Use Current Location',

                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),

                          ),

                          style: OutlinedButton.styleFrom(

                            foregroundColor: primary,

                            side: const BorderSide(
                              color: primary,
                              width: 1.5,
                            ),

                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(13),
                            ),

                          ),

                        ),

                      ),

                      const SizedBox(height: 10),

                      // Display selected coordinates

                      if (selectedLocation != null)

                        Container(

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(

                            color:
                            primary.withOpacity(0.08),

                            borderRadius:
                            BorderRadius.circular(12),

                          ),

                          child: Row(

                            children: [

                              const Icon(
                                Icons.check_circle,
                                color: primary,
                                size: 20,
                              ),

                              const SizedBox(width: 8),

                              Expanded(

                                child: Text(

                                  'Latitude: ${selectedLocation!.latitude.toStringAsFixed(6)}\n'
                                      'Longitude: ${selectedLocation!.longitude.toStringAsFixed(6)}',

                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: darkText,
                                    fontWeight:
                                    FontWeight.w600,
                                  ),

                                ),

                              ),

                            ],

                          ),

                        ),

                    ],

                  ),

                  const SizedBox(height: 16),

                  // ================= SECURITY =================

                  _buildSectionCard(

                    title: 'Security',

                    icon: Icons.shield_rounded,

                    children: [

                      _inputField(
                        password,
                        'Password',
                        Icons.lock_outline_rounded,
                        obscure: true,
                      ),

                      const SizedBox(height: 12),

                      _inputField(
                        confirmPassword,
                        'Confirm Password',
                        Icons.lock_outline_rounded,
                        obscure: true,
                      ),

                    ],

                  ),

                  const SizedBox(height: 26),

                  // ================= REGISTER BUTTON =================

                  SizedBox(

                    width: double.infinity,

                    height: 54,

                    child: ElevatedButton(

                      onPressed:
                      _isLoading ? null : _submit,

                      style: ElevatedButton.styleFrom(

                        backgroundColor: primary,

                        foregroundColor: Colors.white,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14),
                        ),

                      ),

                      child: _isLoading

                          ? const SizedBox(
                        height: 22,
                        width: 22,
                        child:
                        CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )

                          : const Row(

                        mainAxisAlignment:
                        MainAxisAlignment.center,

                        children: [

                          Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),

                          SizedBox(width: 8),

                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                          ),

                        ],

                      ),

                    ),

                  ),

                  const SizedBox(height: 12),

                  // ================= LOGIN LINK =================

                  Center(

                    child: TextButton(

                      onPressed: () =>
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const login(),
                            ),
                          ),

                      style: TextButton.styleFrom(
                        foregroundColor: primary,
                      ),

                      child: const Text(
                        'Already have an account? Sign in',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                    ),

                  ),

                ],

              ),

            ),

          ],

        ),

      ),

    );
  }

  // ================= GLASS BACK BUTTON =================

  Widget _glassCircleButton({

    required IconData icon,

    required VoidCallback onTap,

  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        height: 40,

        width: 40,

        decoration: BoxDecoration(

          color: Colors.white.withOpacity(0.22),

          shape: BoxShape.circle,

          border: Border.all(
            color: Colors.white.withOpacity(0.4),
          ),

        ),

        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),

      ),

    );
  }

  // ================= SECTION CARD =================

  Widget _buildSectionCard({

    required String title,

    required IconData icon,

    required List<Widget> children,

  }) {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: border),

        boxShadow: [

          BoxShadow(
            color: const Color(0xFF16221E)
                .withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),

        ],

      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Row(

            children: [

              Container(

                height: 34,

                width: 34,

                decoration: BoxDecoration(

                  color: primary.withOpacity(0.10),

                  borderRadius:
                  BorderRadius.circular(10),

                ),

                child: Icon(
                  icon,
                  color: primary,
                  size: 18,
                ),

              ),

              const SizedBox(width: 10),

              Text(

                title.toUpperCase(),

                style: const TextStyle(

                  fontSize: 11.5,

                  fontWeight: FontWeight.w800,

                  color: mutedText,

                  letterSpacing: 1.0,

                ),

              ),

            ],

          ),

          const SizedBox(height: 16),

          ...children,

        ],

      ),

    );
  }

  // ================= INPUT FIELD =================

  Widget _inputField(

      TextEditingController controller,

      String label,

      IconData icon, {

        bool obscure = false,

        TextInputType? keyboard,

      }) {

    return TextField(

      controller: controller,

      obscureText: obscure,

      keyboardType: keyboard,

      style: const TextStyle(

        fontSize: 14,

        fontWeight: FontWeight.w600,

        color: darkText,

      ),

      decoration: InputDecoration(

        labelText: label,

        labelStyle: const TextStyle(
          color: mutedText,
          fontSize: 13,
        ),

        prefixIcon: Icon(
          icon,
          color: primary,
          size: 20,
        ),

        filled: true,

        fillColor: const Color(0xFFF9FAFB),

        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: primary,
            width: 1.8,
          ),
        ),

      ),

    );
  }

  // ================= PROFILE PHOTO PICKER =================

  Widget _buildAvatarPicker() {

    return GestureDetector(

      onTap: _pickFile,

      child: Column(

        children: [

          Container(

            height: 96,

            width: 96,

            decoration: BoxDecoration(

              shape: BoxShape.circle,

              color: Colors.white,

              border: Border.all(
                color: primary,
                width: 3,
              ),

              boxShadow: [

                BoxShadow(
                  color: const Color(0xFF16221E)
                      .withOpacity(0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),

              ],

            ),

            child: _webFileBytes != null

                ? ClipOval(

              child: Image.memory(
                _webFileBytes!,
                fit: BoxFit.cover,
                width: 90,
                height: 90,
              ),

            )

                : const Icon(
              Icons.add_a_photo_rounded,
              color: primary,
              size: 34,
            ),

          ),

          const SizedBox(height: 8),

          Container(

            padding:
            const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:
              BorderRadius.circular(20),

              boxShadow: [

                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),

              ],

            ),

            child: Text(

              _selectedFile != null
                  ? _selectedFile!.name
                  : 'Upload profile photo',

              style: const TextStyle(

                fontSize: 11,

                fontWeight: FontWeight.w700,

                color: primary,

              ),

              maxLines: 1,

              overflow: TextOverflow.ellipsis,

            ),

          ),

        ],

      ),

    );
  }

  // ================= MAP CARD =================

  Widget _buildMapCard() {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: border),

      ),

      clipBehavior: Clip.antiAlias,

      child: SizedBox(

        height: 230,

        child: FlutterMap(

          mapController: _mapController,

          options: MapOptions(

            initialCenter:
            selectedLocation ??
                const LatLng(11.2588, 75.7804),

            initialZoom: 12,

            // Tap anywhere to select location

            onTap: (_, point) {

              setState(() {

                selectedLocation = point;

              });

              _mapController.move(
                point,
                16,
              );

            },

          ),

          children: [

            // OpenStreetMap

            TileLayer(

              urlTemplate:
              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

              userAgentPackageName:
              'com.example.studdy',

              maxNativeZoom: 19,

            ),

            // Selected location marker

            if (selectedLocation != null)

              MarkerLayer(

                markers: [

                  Marker(

                    point: selectedLocation!,

                    width: 50,

                    height: 50,

                    child: const Icon(

                      Icons.location_on_rounded,

                      color: coral,

                      size: 45,

                    ),

                  ),

                ],

              ),

            // OpenStreetMap attribution

            const RichAttributionWidget(

              alignment:
              AttributionAlignment.bottomLeft,

              attributions: [

                TextSourceAttribution(
                  '© OpenStreetMap contributors',
                ),

              ],

            ),

          ],

        ),

      ),

    );
  }
}
