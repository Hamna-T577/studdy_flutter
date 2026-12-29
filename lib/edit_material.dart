// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_material.dart';
// class edit_material extends StatefulWidget {
//   // final Joke subject;
//   final Joke material;
//   const edit_material({super.key,required this.material});
//
//   @override
//   State<edit_material> createState() => _edit_materialState();
// }
//
// class _edit_materialState extends State<edit_material> {
//   final material_name=TextEditingController();
//   final material_type=TextEditingController();
//   final description=TextEditingController();
//   final filepath=TextEditingController();
//   final date=TextEditingController();
//   @override
//   void initState(){
//     super.initState();
//     material_name.text=widget.material.material_name;
//     material_type.text=widget.material.material_type;
//     description.text=widget.material.description;
//     filepath.text=widget.material.filepath;
//     date.text=widget.material.date;
//
//
//   }
//   @override
//   void dispose(){
//     material_name.dispose();
//     material_type.dispose();
//     description.dispose();
//     filepath.dispose();
//     date.dispose();
//     super.dispose();
//
//   }
//
//   void editmaterial()async{
//     SharedPreferences sh=await SharedPreferences.getInstance();
//     var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_material'),
//
//         body:{
//       'uid':sh.getString('uid').toString(),
//           'material_id':widget.material.id,
//           'material_name':material_name.text,
//           'material_type':material_type.text,
//           'filepath':filepath.text,
//           'description':description.text,
//           'date':date.text,
//
//
//     },);
//     var decoded=jsonDecode(data.body);
//     if(decoded['status']=='ok'){
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Edited successfully')));
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
//     }
//     else{
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("editing failed")));
//     }
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Edit material'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//         TextField(controller: material_name,
//         decoration: InputDecoration(
//           hintText: "material name",
//           border: OutlineInputBorder()
//         ),),
//         TextField(controller: material_type,
//           decoration: InputDecoration(
//               hintText: "material_type ",
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: description,
//           decoration: InputDecoration(
//               hintText: "description ",
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: filepath,
//           decoration: InputDecoration(
//               hintText: "filepath ",
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: date,
//           decoration: InputDecoration(
//               hintText: "date ",
//               border: OutlineInputBorder()
//           ),),
//         ElevatedButton(onPressed: editmaterial
//         , child: Text("edit"))
//
//
//
//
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
import 'package:studdy/view_material.dart';

class edit_material extends StatefulWidget {
  final Joke material;
  const edit_material({super.key, required this.material});

  @override
  State<edit_material> createState() => _edit_materialState();
}

class _edit_materialState extends State<edit_material> {
  final material_name = TextEditingController();
  final material_type = TextEditingController();
  final description = TextEditingController();
  final filepath = TextEditingController();
  final date = TextEditingController();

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
    material_name.text = widget.material.material_name;
    material_type.text = widget.material.material_type;
    description.text = widget.material.description;
    filepath.text = widget.material.filepath;
    date.text = widget.material.date;
  }

  @override
  void dispose() {
    material_name.dispose();
    material_type.dispose();
    description.dispose();
    filepath.dispose();
    date.dispose();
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

  Future<void> _editmaterial() async {
    if (_isSubmitting) return;

    if (material_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Material name is required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/edit_material'),
        body: {
          'uid': sh.getString('uid').toString(),
          'material_id': widget.material.id,
          'material_name': material_name.text.trim(),
          'material_type': material_type.text.trim(),
          'filepath': filepath.text.trim(),
          'description': description.text.trim(),
          'date': date.text.trim(),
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
          MaterialPageRoute(builder: (context) => const view_material()),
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
          'Edit Material',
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
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Study Material Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _textDark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Update the material information',
                            style: TextStyle(fontSize: 13, color: _textGrey),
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
                  controller: filepath,
                  label: 'File Path / Link',
                  hint: 'Paste the file path or URL',
                  icon: Icons.link_rounded,
                ),
                _buildField(
                  controller: description,
                  label: 'Description',
                  hint: 'Brief description of the material',
                  icon: Icons.notes_rounded,
                  maxLines: 4,
                ),
                _buildField(
                  controller: date,
                  label: 'Date',
                  hint: 'YYYY-MM-DD',
                  icon: Icons.calendar_today_rounded,
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _editmaterial,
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