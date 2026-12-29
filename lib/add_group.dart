// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_grp.dart';
// class add_group extends StatefulWidget {
//   const add_group({super.key});
//
//   @override
//   State<add_group> createState() => _add_groupState();
// }
//
// class _add_groupState extends State<add_group> {
//   final grp_name=TextEditingController();
//   final grp_description=TextEditingController();
//   final grp_status=TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text('Add group'),leading: IconButton(onPressed: (){
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home())
//       );
//     }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//         TextField(controller: grp_name,
//         decoration: InputDecoration(
//           hintText: 'grp name',
//           border: OutlineInputBorder()
//         ),),
//         TextField(controller: grp_description,
//           decoration: InputDecoration(
//               hintText: 'grp description',
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: grp_status,
//           decoration: InputDecoration(
//               hintText: 'grp_status',
//               border: OutlineInputBorder()
//           ),),
//         ElevatedButton(onPressed: () async {
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/add_grp'),
//
//           body:{
//             'uid':sh.getString('uid').toString(),
//             'grp_name':grp_name.text,
//             'grp_description':grp_description.text,
//             'status':grp_status.text
//
//           },);
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added successfully')));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
//           }
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add')));
//           }
//
//         }, child: Text('Add'))
//
//
//       ],),),
//
//
//     );
//   }
// }






import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_grp.dart';

class add_group extends StatefulWidget {
  const add_group({super.key});

  @override
  State<add_group> createState() => _add_groupState();
}

class _add_groupState extends State<add_group> {
  final grp_name = TextEditingController();
  final grp_description = TextEditingController();
  final grp_status = TextEditingController();

  bool _isSubmitting = false;

  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _coral = Color(0xFFF43F5E);

  @override
  void dispose() {
    grp_name.dispose();
    grp_description.dispose();
    grp_status.dispose();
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

  Future<void> _addgrp() async {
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
        Uri.parse('${sh.getString('ip')}/add_grp'),
        body: {
          'uid': sh.getString('uid').toString(),
          'grp_name': grp_name.text.trim(),
          'grp_description': grp_description.text.trim(),
          'status': grp_status.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Added successfully'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const view_grp()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to add')),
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
          'Add Group',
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
                        Icons.group_add_rounded,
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
                            'Create a New Group',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Fill in the group details below',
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
                  controller: grp_status,
                  label: 'Status',
                  hint: 'e.g. Active / Inactive',
                  icon: Icons.flag_rounded,
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _addgrp,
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
                      'Add Group',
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