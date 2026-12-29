// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_material.dart';
// class add_material extends StatefulWidget {
//   final String subject;
//   const add_material({super.key,required this.subject});
//
//   @override
//   State<add_material> createState() => _add_materialState();
// }
//
// class _add_materialState extends State<add_material> {
//   final material_name=TextEditingController();
//   final material_type=TextEditingController();
//   final description=TextEditingController();
//   final file_path=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return  Scaffold(
//       appBar: AppBar(title: Text('Add material'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//         TextField(controller: material_name,
//           decoration: InputDecoration(
//             hintText: 'material_name',
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: material_type,
//           decoration: InputDecoration(
//             hintText: 'material type',
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: file_path,
//           decoration: InputDecoration(
//               hintText: 'file_path',
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: description,
//           decoration: InputDecoration(
//               hintText: ' description',
//               border: OutlineInputBorder()
//           ),),
//
//
//
//         ElevatedButton(onPressed: ()async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/add_material'),
//               body:{
//                 'uid':sh.getString('uid').toString(),
//                 'subject_id':widget.subject,
//                 'material_name':material_name.text,
//                 'material_type':material_type.text,
//                 'description':description.text,
//                 'filepath':file_path.text,
//               });
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added Successfully')));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
//           }
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to add')));
//
//           }
//
//
//         }, child: Text('Submit'))
//
//       ],),),
//
//     );
//
//   }
// }






import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_material.dart';

class add_material extends StatefulWidget {
  final String subject;
  const add_material({super.key, required this.subject});

  @override
  State<add_material> createState() => _add_materialState();
}

class _add_materialState extends State<add_material> {
  final material_name = TextEditingController();
  final material_type = TextEditingController();
  final description = TextEditingController();
  final file_path = TextEditingController();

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
  void dispose() {
    material_name.dispose();
    material_type.dispose();
    description.dispose();
    file_path.dispose();
    super.dispose();
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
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
            prefixIcon: icon == null
                ? null
                : Icon(icon, color: _primary, size: 20),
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

  Future<void> _submit() async {
    if (_isSubmitting) return;

    if (material_name.text.trim().isEmpty ||
        material_type.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Material name and type are required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/add_material'),
        body: {
          'uid': sh.getString('uid').toString(),
          'subject_id': widget.subject,
          'material_name': material_name.text.trim(),
          'material_type': material_type.text.trim(),
          'description': description.text.trim(),
          'filepath': file_path.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Added Successfully'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const view_material()),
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
          'Add Material',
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
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.library_books_rounded,
                        color: _primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Study Material Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Subject ID: ${widget.subject}',
                            style: const TextStyle(
                              fontSize: 13,
                              color: _textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _buildField(
                  controller: material_name,
                  label: 'Material Name',
                  hint: 'e.g. Chapter 3 Notes',
                  icon: Icons.title_rounded,
                ),
                _buildField(
                  controller: material_type,
                  label: 'Material Type',
                  hint: 'e.g. PDF, Video, Slides',
                  icon: Icons.category_rounded,
                ),
                _buildField(
                  controller: file_path,
                  label: 'File Path / Link',
                  hint: 'Paste the file path or URL',
                  icon: Icons.link_rounded,
                ),
                _buildField(
                  controller: description,
                  label: 'Description',
                  hint: 'Brief description of the material',
                  maxLines: 4,
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submit,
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
                      'Submit Material',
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