// // import 'dart:convert';
// //
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:studdy/userhome.dart';
// // import 'package:studdy/view_grp.dart';
// // class edit_grp extends StatefulWidget {
// //   final Joke grp;
// //   const edit_grp({super.key,required this.grp});
// //
// //   @override
// //   State<edit_grp> createState() => _edit_grpState();
// // }
// //
// //
// // class _edit_grpState extends State<edit_grp> {
// //   final grp_name=TextEditingController();
// //   final grp_description=TextEditingController();
// //   final date=TextEditingController();
// //   final status=TextEditingController();
// // @override
// // void initState() {
// //     // TODO: implement initState
// //     super.initState();
// //     grp_name.text=widget.grp.grp_name;
// //     grp_description.text=widget.grp.grp_description;
// //     date.text=widget.grp.date;
// //     status.text=widget.grp.status;
// //
// //
// //   }
// //   @override
// //   void dispose(){
// //   grp_name.dispose();
// //     grp_description.dispose();
// //     date.dispose();
// //     status.dispose();
// //   }
// //   void editgrp()async{
// //     SharedPreferences sh=await SharedPreferences.getInstance();
// //     var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_grp'),
// //
// //       body:{
// //         'uid':sh.getString('uid').toString(),
// //         'grp_name':grp_name.text,
// //         'grp_description':grp_description.text,
// //         'date':date.text,
// //         'status':status.text,
// //
// //       },);
// //     var decoded=jsonDecode(data.body);
// //     if (decoded['status']=='ok'){
// //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edited successfully')));
// //       Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
// //     }
// //     else{
// //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Editing failed')));
// //     }
// //
// //   }
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("edit grp"),leading: IconButton(onPressed: (){
// //         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
// //       }, icon: Icon(Icons.arrow_back)),),
// //       body: Center(child: Column(children: [
// //         TextField(controller: grp_name,
// //         decoration: InputDecoration(
// //           hintText: 'grp name',
// //           border: OutlineInputBorder(),
// //         ),),
// //         TextField(controller: grp_description,
// //           decoration: InputDecoration(
// //             hintText: 'grp_description',
// //             border: OutlineInputBorder(),
// //           ),),
// //         TextField(controller: date,
// //           decoration: InputDecoration(
// //             hintText: 'date',
// //             border: OutlineInputBorder(),
// //           ),),
// //         TextField(controller: status,
// //           decoration: InputDecoration(
// //             hintText: 'status',
// //             border: OutlineInputBorder(),
// //           ),),
// //         ElevatedButton(onPressed: editgrp
// //
// //         , child: Text('Edit'))
// //
// //
// //       ],),),
// //
// //     );
// //   }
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
// import 'package:studdy/view_grp.dart';
//
// class edit_grp extends StatefulWidget {
//   final Joke grp;
//   const edit_grp({super.key, required this.grp});
//
//   @override
//   State<edit_grp> createState() => _edit_grpState();
// }
//
// class _edit_grpState extends State<edit_grp> {
//   final grp_name = TextEditingController();
//   final grp_description = TextEditingController();
//   final date = TextEditingController();
//   final status = TextEditingController();
//
//   bool _isSubmitting = false;
//
//   static const Color _primary = Color(0xFF2563EB);
//   static const Color _bg = Color(0xFFF4F6FB);
//   static const Color _textDark = Color(0xFF1F2937);
//   static const Color _textGrey = Color(0xFF6B7280);
//
//   @override
//   void initState() {
//     super.initState();
//     grp_name.text = widget.grp.grp_name;
//     grp_description.text = widget.grp.grp_description;
//     date.text = widget.grp.date;
//     status.text = widget.grp.status;
//   }
//
//   @override
//   void dispose() {
//     grp_name.dispose();
//     grp_description.dispose();
//     date.dispose();
//     status.dispose();
//     super.dispose();
//   }
//
//   Widget _buildField({
//     required TextEditingController controller,
//     required String label,
//     required String hint,
//     required IconData icon,
//     int maxLines = 1,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: _textDark,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextField(
//           controller: controller,
//           maxLines: maxLines,
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
//             prefixIcon: Icon(icon, color: _primary, size: 20),
//             filled: true,
//             fillColor: const Color(0xFFF9FAFB),
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 16,
//               vertical: 16,
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: const BorderSide(color: _primary, width: 1.6),
//             ),
//           ),
//         ),
//         const SizedBox(height: 18),
//       ],
//     );
//   }
//
//   Future<void> _editgrp() async {
//     if (_isSubmitting) return;
//
//     if (grp_name.text.trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Group name is required')),
//       );
//       return;
//     }
//
//     setState(() => _isSubmitting = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//
//       var data = await http.post(
//         Uri.parse('${sh.getString('ip')}/edit_grp'),
//         body: {
//           'uid': sh.getString('uid').toString(),
//           'grp_name': grp_name.text.trim(),
//           'grp_description': grp_description.text.trim(),
//           'date': date.text.trim(),
//           'status': status.text.trim(),
//         },
//       );
//
//       var decoded = jsonDecode(data.body);
//       if (!mounted) return;
//
//       if (decoded['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             backgroundColor: Colors.green,
//             content: Text('Edited successfully'),
//           ),
//         );
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const view_grp()),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Editing failed')),
//         );
//       }
//     } catch (e) {
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: $e')),
//       );
//     } finally {
//       if (mounted) setState(() => _isSubmitting = false);
//     }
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
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => const user_home()),
//             );
//           },
//           icon: const Icon(Icons.arrow_back_rounded),
//         ),
//         title: const Text(
//           'Edit Group',
//           style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 16,
//                   offset: const Offset(0, 8),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       height: 48,
//                       width: 48,
//                       decoration: BoxDecoration(
//                         color: _primary.withOpacity(0.10),
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       child: const Icon(
//                         Icons.groups_rounded,
//                         color: _primary,
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     const Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Group Details',
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: _textDark,
//                             ),
//                           ),
//                           SizedBox(height: 2),
//                           Text(
//                             'Update the group information',
//                             style: TextStyle(fontSize: 13, color: _textGrey),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 22),
//                 _buildField(
//                   controller: grp_name,
//                   label: 'Group Name',
//                   hint: 'e.g. Study Squad',
//                   icon: Icons.title_rounded,
//                 ),
//                 _buildField(
//                   controller: grp_description,
//                   label: 'Description',
//                   hint: 'Brief description of the group',
//                   icon: Icons.notes_rounded,
//                   maxLines: 4,
//                 ),
//                 _buildField(
//                   controller: date,
//                   label: 'Date',
//                   hint: 'YYYY-MM-DD',
//                   icon: Icons.calendar_today_rounded,
//                 ),
//                 _buildField(
//                   controller: status,
//                   label: 'Status',
//                   hint: 'e.g. Active / Inactive',
//                   icon: Icons.flag_rounded,
//                 ),
//                 const SizedBox(height: 6),
//                 SizedBox(
//                   height: 52,
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: _isSubmitting ? null : _editgrp,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: _primary,
//                       foregroundColor: Colors.white,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                     child: _isSubmitting
//                         ? const SizedBox(
//                       height: 22,
//                       width: 22,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2.4,
//                         color: Colors.white,
//                       ),
//                     )
//                         : const Text(
//                       'Save Changes',
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }





import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_grp.dart';

class edit_grp extends StatefulWidget {
  final Joke grp;
  const edit_grp({super.key, required this.grp});

  @override
  State<edit_grp> createState() => _edit_grpState();
}

class _edit_grpState extends State<edit_grp> {
  final grp_name = TextEditingController();
  final grp_description = TextEditingController();
  final date = TextEditingController();
  final status = TextEditingController();

  bool _isSubmitting = false;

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
    grp_name.text = widget.grp.grp_name;
    grp_description.text = widget.grp.grp_description;
    date.text = widget.grp.date;
    status.text = widget.grp.status;
  }

  @override
  void dispose() {
    grp_name.dispose();
    grp_description.dispose();
    date.dispose();
    status.dispose();
    super.dispose();
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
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
          maxLines: maxLines,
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
        const SizedBox(height: 18),
      ],
    );
  }

  Future<void> _editgrp() async {
    if (_isSubmitting) return;

    if (grp_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Group name is required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/edit_grp'),
        body: {
          'uid': sh.getString('uid').toString(),
          'grp_name': grp_name.text.trim(),
          'grp_description': grp_description.text.trim(),
          'date': date.text.trim(),
          'status': status.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Edited successfully'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const view_grp()),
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
          'Edit Group',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF16221E).withValues(alpha: 0.08),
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
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: _primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.groups_rounded,
                        color: _primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Group Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Update the group information',
                            style: TextStyle(fontSize: 13, color: _textGrey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _buildField(
                  controller: grp_name,
                  label: 'Group Name',
                  hint: 'e.g. Study Squad',
                  icon: Icons.title_rounded,
                ),
                _buildField(
                  controller: grp_description,
                  label: 'Description',
                  hint: 'Brief description of the group',
                  icon: Icons.notes_rounded,
                  maxLines: 4,
                ),
                _buildField(
                  controller: date,
                  label: 'Date',
                  hint: 'YYYY-MM-DD',
                  icon: Icons.calendar_today_rounded,
                ),
                _buildField(
                  controller: status,
                  label: 'Status',
                  hint: 'e.g. Active / Inactive',
                  icon: Icons.flag_rounded,
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _editgrp,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}