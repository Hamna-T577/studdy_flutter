// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/userhome.dart';
// class change_password extends StatefulWidget {
//   const change_password({super.key});
//
//   @override
//   State<change_password> createState() => _change_passwordState();
// }
//
// class _change_passwordState extends State<change_password> {
//   final current_password=TextEditingController();
//   final new_password=TextEditingController();
//   final confirm_password=TextEditingController();
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('change password'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//       body: Center(child: Column(children: [
//         TextField(controller: current_password,
//         decoration: InputDecoration(
//           hintText: "current password",
//           border: OutlineInputBorder()
//         ),),
//         TextField(controller: new_password,
//           decoration: InputDecoration(
//               hintText: " new_password",
//               border: OutlineInputBorder()
//           ),),
//         TextField(controller: confirm_password,
//           decoration: InputDecoration(
//               hintText: " confirm_password",
//               border: OutlineInputBorder()
//           ),),
//         ElevatedButton(onPressed: () async {
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/change_password_user'),
//               body:{
//             'uid':sh.getString('uid').toString(),
//             'current_password':current_password.text,
//                 'new_password':new_password.text,
//                 'confirm_password':confirm_password.text,
//           },);
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//           }
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("not changed")));
//           }
//         }, child: Text('Change')),
//
//
//       ],),),
//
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

class change_password extends StatefulWidget {
  const change_password({super.key});

  @override
  State<change_password> createState() => _change_passwordState();
}

class _change_passwordState extends State<change_password> {
  final current_password = TextEditingController();
  final new_password = TextEditingController();
  final confirm_password = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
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
    current_password.dispose();
    new_password.dispose();
    confirm_password.dispose();
    super.dispose();
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
    required IconData icon,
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
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: _textGrey, fontSize: 14),
            prefixIcon: Icon(icon, color: _primary, size: 20),
            suffixIcon: IconButton(
              onPressed: onToggle,
              icon: Icon(
                obscure
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_rounded,
                color: _textGrey,
                size: 20,
              ),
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
        const SizedBox(height: 18),
      ],
    );
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    if (current_password.text.trim().isEmpty ||
        new_password.text.trim().isEmpty ||
        confirm_password.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all the fields')),
      );
      return;
    }

    if (new_password.text != confirm_password.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('New passwords do not match')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      var data = await http.post(
        Uri.parse('${sh.getString('ip')}/change_password_user'),
        body: {
          'uid': sh.getString('uid').toString(),
          'current_password': current_password.text,
          'new_password': new_password.text,
          'confirm_password': confirm_password.text,
        },
      );

      var decoded = jsonDecode(data.body);
      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            content: Text('Password changed successfully'),
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const user_home()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Not changed')),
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
          'Change Password',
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
                    color: _primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    color: _primary,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Update your password',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose a strong password that you have not used before.',
                  style: TextStyle(fontSize: 14, color: _textGrey, height: 1.4),
                ),
                const SizedBox(height: 22),
                _buildPasswordField(
                  controller: current_password,
                  label: 'Current Password',
                  hint: 'Enter current password',
                  obscure: _obscureCurrent,
                  icon: Icons.lock_outline_rounded,
                  onToggle: () {
                    setState(() => _obscureCurrent = !_obscureCurrent);
                  },
                ),
                _buildPasswordField(
                  controller: new_password,
                  label: 'New Password',
                  hint: 'Enter new password',
                  obscure: _obscureNew,
                  icon: Icons.lock_open_rounded,
                  onToggle: () {
                    setState(() => _obscureNew = !_obscureNew);
                  },
                ),
                _buildPasswordField(
                  controller: confirm_password,
                  label: 'Confirm Password',
                  hint: 'Re-enter new password',
                  obscure: _obscureConfirm,
                  icon: Icons.verified_user_outlined,
                  onToggle: () {
                    setState(() => _obscureConfirm = !_obscureConfirm);
                  },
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
                      'Change Password',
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