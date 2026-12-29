// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_subject.dart';
// class edit_subject extends StatefulWidget {
//   final Joke subject;
//   const edit_subject({super.key,required this.subject});
//
//
//   @override
//   State<edit_subject> createState() => _edit_subjectState();
// }
//
// class _edit_subjectState extends State<edit_subject> {
//   final name=TextEditingController();
//   final syllabus=TextEditingController();
//   final exam_name=TextEditingController();
//   final exam_date=TextEditingController();
//   final exam_time=TextEditingController();
// @override
//   void initState(){
//     super.initState();
//     name.text=widget.subject.name;
//     syllabus.text=widget.subject.syllabus;
//     exam_name.text=widget.subject.exam_name;
//     exam_date.text=widget.subject.exam_date;
//     exam_time.text=widget.subject.exam_time;
//
//
//
//   }
//   @override
//   void dispose(){
//     name.dispose();
//     syllabus.dispose();
//     exam_name.dispose();
//     exam_date.dispose();
//     exam_time.dispose();
//     super.dispose();
//   }
//   @override
//   void editsubject()async{
//     SharedPreferences sh=await SharedPreferences.getInstance();
//     var data = await http.post(Uri.parse('${sh.getString('ip')}/edit_subject_student'),
//
//         body:{
//       'uid':widget.subject.id,
//     'name':name.text,
//     'syllabus':syllabus.text,
//           'exam_name':exam_name.text,
//           'exam_date':exam_date.text,
//           'exam_time':exam_time.text,
//
//     },);
//     var decoded=jsonDecode(data.body);
//     if (decoded['status']=='ok'){
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully edited')));
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>view_subject()));
//
//     }
//     else{
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('failed to edit')));
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('edit subject'), leading: IconButton(onPressed: () {
//         Navigator.push(
//             context, MaterialPageRoute(builder: (context) => user_home()));
//       }
//         , icon: Icon(Icons.arrow_back),),
//       ),
//
//       body: Center(child: Column(children: [
//         TextField(controller: name,
//         decoration: InputDecoration(
//           hintText: "name",
//           border: OutlineInputBorder(),
//         ),),
//         TextField(controller: syllabus,
//           decoration: InputDecoration(
//             hintText: "syllabus",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: exam_name,
//           decoration: InputDecoration(
//             hintText: "exam_name",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: exam_date,
//           decoration: InputDecoration(
//             hintText: "exam_date",
//             border: OutlineInputBorder(),
//           ),),
//         TextField(controller: exam_time,
//           decoration: InputDecoration(
//             hintText: "exam_time",
//             border: OutlineInputBorder(),
//           ),),
//         ElevatedButton(onPressed: editsubject, child: Text('Edit'))
//
//
//       ],),),
//     );
//   }
// }







import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_subject.dart';

class edit_subject extends StatefulWidget {
  final Joke subject;
  const edit_subject({super.key, required this.subject});

  @override
  State<edit_subject> createState() => _edit_subjectState();
}

class _edit_subjectState extends State<edit_subject> {
  final name = TextEditingController();
  final syllabus = TextEditingController();
  final exam_name = TextEditingController();
  final exam_date = TextEditingController();
  final exam_time = TextEditingController();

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
    name.text = widget.subject.name;
    syllabus.text = widget.subject.syllabus;
    exam_name.text = widget.subject.exam_name;
    exam_date.text = widget.subject.exam_date;
    exam_time.text = widget.subject.exam_time;
  }

  @override
  void dispose() {
    name.dispose();
    syllabus.dispose();
    exam_name.dispose();
    exam_date.dispose();
    exam_time.dispose();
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

  Future<void> _editsubject() async {
    if (_isSubmitting) return;

    if (name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Subject name is required')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/edit_subject_student'),
        body: {
          'uid': widget.subject.id,
          'name': name.text.trim(),
          'syllabus': syllabus.text.trim(),
          'exam_name': exam_name.text.trim(),
          'exam_date': exam_date.text.trim(),
          'exam_time': exam_time.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Successfully edited'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const view_subject()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to edit')),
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
          'Edit Subject',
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
                title: 'Subject Information',
                icon: Icons.menu_book_rounded,
                children: [
                  _buildField(
                    controller: name,
                    label: 'Subject Name',
                    hint: 'e.g. Mathematics',
                    icon: Icons.title_rounded,
                  ),
                  _buildField(
                    controller: syllabus,
                    label: 'Syllabus',
                    hint: 'Topics to be covered',
                    icon: Icons.list_alt_rounded,
                    maxLines: 4,
                  ),
                ],
              ),
              _section(
                title: 'Examination Details',
                icon: Icons.event_note_rounded,
                children: [
                  _buildField(
                    controller: exam_name,
                    label: 'Exam Name',
                    hint: 'e.g. Mid Term',
                    icon: Icons.assignment_rounded,
                  ),
                  _buildField(
                    controller: exam_date,
                    label: 'Exam Date',
                    hint: 'YYYY-MM-DD',
                    icon: Icons.calendar_today_rounded,
                  ),
                  _buildField(
                    controller: exam_time,
                    label: 'Exam Time',
                    hint: 'e.g. 10:00 AM',
                    icon: Icons.access_time_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _editsubject,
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