// import 'dart:convert';
// import 'ussers_login.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:sample/users_home.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'users_home.dart';
// //
// // class change_password extends StatelessWidget {
// //   const change_password({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(home: change_password_sub());
// //   }
// // }
// class change_password extends StatefulWidget {
//   const change_password({super.key});
//
//   @override
//   State<change_password> createState() => _change_password_subState();
// }
//
// class _change_password_subState extends State<change_password> {
//
//   final current_password=TextEditingController();
//   final new_password=TextEditingController();
//   final confirm_password=TextEditingController();
//   final formkey=GlobalKey<FormState>();
//
//
//   void _showSnack(String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//       ),
//     );
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Change Password'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>userhome()));
//       }, icon: Icon(Icons.arrow_back)),),
//
//       body: Padding(
//         padding: EdgeInsets.all(20),
//
//         child: SingleChildScrollView(
//           child:
//           Form(key: formkey,
//           child: Column(
//             children: [
//               TextFormField(
//                 validator: (value){
//                   if(value==null || value.isEmpty){
//                     return 'Enter Valid Data';
//                   }
//                   if (!RegExp(r"^[a-zA-Z]+(?:[\s.'-][a-zA-Z]+)*$").hasMatch(value)
//                   ){
//                     return 'Only letters, spaces, dots, apostrophes, or hyphens';
//                   }
//                   return null;
//                 },
//                 controller: current_password,
//                 decoration: InputDecoration(
//                     labelText: ('Current Password'),
//                     border: OutlineInputBorder()
//                 ),
//               ),
//               SizedBox(height: 15,),
//               TextFormField(
//                 validator: (value){
//                   if(value==null || value.isEmpty){
//                     return 'Enter Valid Data';
//                   }
//                   if (!RegExp(r"^[a-zA-Z]+(?:[\s.'-][a-zA-Z]+)*$").hasMatch(value)
//                   ){
//                     return 'Only letters, spaces, dots, apostrophes, or hyphens';
//                   }
//                   return null;
//                 },
//                 controller: new_password,
//                 decoration: InputDecoration(
//                   labelText: ('New password'),
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               SizedBox(height: 15,),
//               TextFormField(
//                 validator: (value){
//                   if(value==null || value.isEmpty){
//                     return 'Enter Valid Data';
//                   }
//                   if (!RegExp(r"^[a-zA-Z]+(?:[\s.'-][a-zA-Z]+)*$").hasMatch(value)
//                   ){
//                     return 'Only letters, spaces, dots, apostrophes, or hyphens';
//                   }
//                   return null;
//                 },
//                 controller: confirm_password,
//                 decoration: InputDecoration(
//                   labelText: ('Confirm Password'),
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               SizedBox(height: 15,),
//               ElevatedButton(
//                 onPressed: ()   async {
//                   if(!formkey.currentState!.validate()){
//                     return;
//                   }
//                   SharedPreferences sh=await SharedPreferences.getInstance();
//
//                   if(current_password.text!=sh.getString('password').toString()){
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: const Text('Invalid current password'),
//                         duration: const Duration(seconds: 3), // Set your duration here
//                       ),
//                     );
//
//                     Future.delayed(const Duration(seconds: 2), () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context) => change_password()));
//                     });
//
//                   }
//                   if(new_password.text!=confirm_password.text){
//                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Password Mismatch'),
//                       duration: const Duration(seconds: 3), // Set your duration here
//                     ));
//                     Future.delayed(const Duration(seconds: 2), () {
//                       Navigator.push(context, MaterialPageRoute(builder: (context) => change_password()));
//                     });
//
//                   }
//                   else{
//                     var data=await http.post(Uri.parse('${sh.getString('ip')}/change_password_user'),
//                       body: {
//                         'uid': sh.getString('uid').toString(),
//                         'new_password':new_password.text,
//                       },
//                     );
//                     var decoded=jsonDecode(data.body);
//                     if(decoded['status']=='ok'){
//                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Password updated'),
//                         duration: const Duration(seconds: 3), // Set your duration here
//                       ));
//                       Future.delayed(const Duration(seconds: 2), () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => sampl()));
//                       });
//
//                     }
//                   }
//
//
//                 },
//                 child:  Text('Submit'),
//               ),
//             ],),),
//
//       ),
//       ),
//
//     );
//   }
//
//
// }




import 'dart:convert';
import 'login.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'userhome.dart';
import 'package:shared_preferences/shared_preferences.dart';

class change_password extends StatefulWidget {
  const change_password({super.key});

  @override
  State<change_password> createState() => _change_password_subState();
}

class _change_password_subState extends State<change_password> {
  final current_password = TextEditingController();
  final new_password = TextEditingController();
  final confirm_password = TextEditingController();
  final formkey = GlobalKey<FormState>();

  // Same accent palette as registration / login pages
  static const Color _primary = Color(0xFF2E7D32);
  static const Color _primaryLight = Color(0xFFE8F5E9);

  // Password visibility toggles
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  bool _submitting = false;

  void _showSnack(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    required bool obscure,
    required VoidCallback onToggle,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: _primary),
      suffixIcon: IconButton(
        icon: Icon(
          obscure
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          color: Colors.grey,
        ),
        onPressed: onToggle,
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Change Password",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>user_home()),
            );
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ─── Hero card ─────────────────────────────
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_primary, Color(0xFF43A047)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: _primary.withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.22),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock_reset_rounded,
                          color: Colors.white,
                          size: 38,
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        "Update Your Password",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Choose a strong password to keep your account secure.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ─── Password fields card ──────────────────
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section header
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _primaryLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.password_rounded,
                                color: _primary,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "Security",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Current Password
                        TextFormField(
                          controller: current_password,
                          obscureText: _obscureCurrent,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your current password';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                            label: "Current Password",
                            icon: Icons.lock_open_outlined,
                            obscure: _obscureCurrent,
                            onToggle: () => setState(
                                    () => _obscureCurrent = !_obscureCurrent),
                            hint: "Enter existing password",
                          ),
                        ),

                        const SizedBox(height: 16),

                        // New Password
                        TextFormField(
                          controller: new_password,
                          obscureText: _obscureNew,
                          textInputAction: TextInputAction.next,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a new password';
                            }
                            if (!RegExp(r"^(?=.*\d)(?=.*[a-z])(?=.*[A-Z]).{8,}$")
                                .hasMatch(value)) {
                              return 'Min 8 chars, 1 number, 1 lowercase, 1 uppercase';
                            }
                            if (value == current_password.text) {
                              return 'New password must differ from current';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                            label: "New Password",
                            icon: Icons.lock_outline,
                            obscure: _obscureNew,
                            onToggle: () =>
                                setState(() => _obscureNew = !_obscureNew),
                            hint: "At least 8 characters",
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Confirm Password
                        TextFormField(
                          controller: confirm_password,
                          obscureText: _obscureConfirm,
                          textInputAction: TextInputAction.done,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your new password';
                            }
                            if (value != new_password.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                          decoration: _inputDecoration(
                            label: "Confirm New Password",
                            icon: Icons.lock_outline,
                            obscure: _obscureConfirm,
                            onToggle: () => setState(
                                    () => _obscureConfirm = !_obscureConfirm),
                            hint: "Re-enter new password",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ─── Password tips card ────────────────────
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFEF6C00).withOpacity(0.25),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.lightbulb_outline,
                          color: Color(0xFFEF6C00), size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Strong password tips",
                              style: TextStyle(
                                color: Colors.grey.shade900,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "• At least 8 characters\n"
                                  "• Mix uppercase and lowercase letters\n"
                                  "• Include at least one number",
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ─── Submit button ─────────────────────────
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: _submitting
                        ? null
                        : () async {
                      if (!formkey.currentState!.validate()) {
                        return;
                      }

                      setState(() => _submitting = true);

                      try {
                        SharedPreferences sh =
                        await SharedPreferences.getInstance();

                        // 1. Verify current password against stored value
                        final storedPassword =
                            sh.getString('password')?.toString() ?? '';

                        if (current_password.text != storedPassword) {
                          _showSnack('Current password is incorrect',
                              Colors.red);
                          setState(() => _submitting = false);
                          return;
                        }

                        // 2. Confirm new passwords match
                        if (new_password.text != confirm_password.text) {
                          _showSnack('Passwords do not match', Colors.red);
                          setState(() => _submitting = false);
                          return;
                        }

                        // 3. Send to backend
                        var data = await http.post(
                          Uri.parse(
                              '${sh.getString('ip')}/change_password_user'),
                          body: {
                            'uid': sh.getString('uid').toString(),
                            'new_password': new_password.text,
                          },
                        );

                        var decoded = jsonDecode(data.body);

                        if (decoded['status'] == 'ok') {
                          // Update local cache so the next login uses the new password
                          await sh.setString('password', new_password.text);

                          _showSnack('Password updated successfully',
                              Colors.green);

                          // Small delay so the user sees the success message
                          await Future.delayed(
                              const Duration(milliseconds: 800));

                          if (!mounted) return;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => login()),
                          );
                        } else {
                          _showSnack(
                              'Could not update password. Try again.',
                              Colors.red);
                        }
                      } catch (e) {
                        _showSnack('Network error: $e', Colors.red);
                      } finally {
                        if (mounted) {
                          setState(() => _submitting = false);
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      shadowColor: _primary.withOpacity(0.4),
                    ),
                    child: _submitting
                        ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                        : const Text(
                      "Update Password",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => user_home()),
                      );
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.grey,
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