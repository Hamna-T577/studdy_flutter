// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/profile.dart';
// import 'package:studdy/userhome.dart';
// import 'package:studdy/view_study_plan.dart';
// class add_study_plan extends StatefulWidget {
//   final String subject;
//   const add_study_plan({super.key,required this.subject});
//
//   @override
//   State<add_study_plan> createState() => _add_study_planState();
// }
//
// class _add_study_planState extends State<add_study_plan> {
//   final study_hours=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text('add_study plan'),leading: IconButton(onPressed: (){
//       Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//
//     }, icon: Icon(Icons.arrow_back)),),
//
//     body: Center(child: Column(children: [
//       TextField(controller: study_hours,
//       decoration: InputDecoration(
//         hintText: 'study hrs',
//         border: OutlineInputBorder()
//       ),),
//       ElevatedButton(onPressed: ()async{
//         SharedPreferences sh=await SharedPreferences.getInstance();
//         var data = await http.post(Uri.parse('${sh.getString('ip')}/add_study_plan'),
//         body:{
//           'uid':sh.getString('uid').toString(),
//           'subject_id':widget.subject,
//           'study_hours':study_hours.text,
//
//         },);
//         var decoded=jsonDecode(data.body);
//         if (decoded['status'] == 'ok') {
//
//           ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                   content: Text('AI Study Plan Generated Successfully')
//               )
//           );
//
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ViewStudyPlan(
//                 planId: decoded['plan_id'].toString(),
//               ),
//             ),
//           );
//
//         }
//         else{
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('failed to add')));
//
//         }
//       }, child: Text('Add'))
//     ],),),
//     );
//   }
// }








import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/userhome.dart';
import 'package:studdy/view_study_plan.dart';

class add_study_plan extends StatefulWidget {
  final String subject;
  const add_study_plan({super.key, required this.subject});

  @override
  State<add_study_plan> createState() => _add_study_planState();
}

class _add_study_planState extends State<add_study_plan> {
  final study_hours = TextEditingController();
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
    study_hours.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    if (study_hours.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your study hours')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/add_study_plan'),
        body: {
          'uid': sh.getString('uid').toString(),
          'subject_id': widget.subject,
          'study_hours': study_hours.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('AI Study Plan Generated Successfully'),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ViewStudyPlan(
              planId: decoded['plan_id'].toString(),
            ),
          ),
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
          'Add Study Plan',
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
                Container(
                  height: 56,
                  width: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_primary, _primaryDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'AI Study Plan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Subject ID: ${widget.subject}',
                  style: const TextStyle(fontSize: 13, color: _textGrey),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tell us how many hours you can study and we will generate a personalised study plan for you.',
                  style: TextStyle(fontSize: 14, color: _textGrey, height: 1.4),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Study Hours',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: study_hours,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'e.g. 2',
                    hintStyle: const TextStyle(
                      color: _textGrey,
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.timer_outlined,
                      color: _primary,
                      size: 20,
                    ),
                    suffixText: 'hrs',
                    suffixStyle: const TextStyle(
                      color: _textGrey,
                      fontWeight: FontWeight.w600,
                    ),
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
                const SizedBox(height: 26),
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
                      'Generate Study Plan',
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