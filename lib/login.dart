// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:studdy/main.dart';
// import 'package:studdy/register.dart';
// import 'package:studdy/userhome.dart';
//
// import 'forgotpass.dart';
// class login extends StatefulWidget {
//   const login({super.key});
//
//   @override
//   State<login> createState() => _loginState();
// }
//
// class _loginState extends State<login> {
//   final username=TextEditingController();
//   final password=TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Login'),leading: IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>first()));
//       }, icon: Icon(Icons.arrow_back)),),
//       body: Center(child: Column(children: [
//         TextField(controller: username,
//         decoration: InputDecoration(
//           hintText: 'Username',
//           border: OutlineInputBorder()
//         ),),
//         TextField(controller: password,
//           decoration: InputDecoration(
//               hintText: 'Password',
//               border: OutlineInputBorder()
//           ),),
//         ElevatedButton(onPressed: () async{
//           SharedPreferences sh=await SharedPreferences.getInstance();
//           var data = await http.post(Uri.parse('${sh.getString('ip')}/user_login'),
//           body: {
//             'username':username.text,
//             'password':password.text,
//           },);
//           var decoded=jsonDecode(data.body);
//           if (decoded['status']=='ok'){
//             SharedPreferences sh=await SharedPreferences.getInstance();
//             await sh.setString('uid', decoded['uid'].toString());
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('loginned suggessfully')));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//
//           }
//
//           else if(decoded['status']=='Not registered'){
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Not registered')));
//           }
//           else if(decoded['status']=='Enter correct data'){
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter correct data')));
//           }
//
//           else{
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter data')));
//           }
//
//
//         }, child: Text('Login')),
//         ElevatedButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>register()));
//         }, child: Text("Register")),
//         ElevatedButton(onPressed: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>forgotpass()));
//
//         }, child: Text('Forgot password'))
//
//       ],),),
//     );
//   }
// }




import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/main.dart';
import 'package:studdy/register.dart';
import 'package:studdy/userhome.dart';

import 'forgotpass.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final username = TextEditingController();
  final password = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  // Emerald & Deep Forest Theme
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);

  // Aesthetic study-themed hero image
  static const String _heroImage =
      'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1200&q=80';

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_isLoading) return;

    if (username.text.trim().isEmpty || password.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter username and password')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String? ip = sh.getString('ip');

      var data = await http.post(
        Uri.parse('$ip/user_login'),
        body: {
          'username': username.text.trim(),
          'password': password.text.trim(),
        },
      );

      var decoded = jsonDecode(data.body);

      if (!mounted) return;

      if (decoded['status'] == 'ok') {
        await sh.setString('uid', decoded['uid'].toString());

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _primary,
            behavior: SnackBarBehavior.floating,
            content: Text('Logged in successfully'),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const user_home()),
        );
      } else if (decoded['status'] == 'Not registered') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Not registered')),
        );
      } else if (decoded['status'] == 'Enter correct data') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter correct data')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter data')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: _bg,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // ================= HERO IMAGE HEADER =================
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: screenHeight * 0.36,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(38),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(38),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Aesthetic study image
                        Image.network(
                          _heroImage,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(color: _primaryDark);
                          },
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: _primaryDark),
                        ),

                        // Gradient scrim
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                const Color(0xB316221E),
                                const Color(0x7316221E),
                                _primaryDark.withOpacity(0.96),
                              ],
                              stops: const [0.0, 0.45, 1.0],
                            ),
                          ),
                        ),

                        // Hero content
                        SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top row: Back button + Brand
                                Row(
                                  children: [
                                    _glassCircleButton(
                                      icon: Icons.arrow_back_rounded,
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => first(),
                                          ),
                                        );
                                      },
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
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                const Text(
                                  'Welcome Back 👋',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 27,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.5,
                                    height: 1.15,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Sign in to continue your learning journey.',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 34),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // ================= FLOATING LOGIN CARD =================
            Transform.translate(
              offset: const Offset(0, -30),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF16221E).withOpacity(0.10),
                        blurRadius: 28,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Username'),
                      TextField(
                        controller: username,
                        textInputAction: TextInputAction.next,
                        decoration: _inputDecoration(
                          hint: 'Enter your username',
                          icon: Icons.person_outline_rounded,
                        ),
                      ),
                      const SizedBox(height: 18),

                      _buildLabel('Password'),
                      TextField(
                        controller: password,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _login(),
                        decoration: _inputDecoration(
                          hint: 'Enter your password',
                          icon: Icons.lock_outline_rounded,
                        ).copyWith(
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: _textGrey,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => forgotpass(),
                              ),
                            );
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: _primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Login button
                      SizedBox(
                        height: 52,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: Colors.white,
                            ),
                          )
                              : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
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
                    ],
                  ),
                ),
              ),
            ),

            // ================= REGISTER PROMPT =================
            Transform.translate(
              offset: const Offset(0, -6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account? ",
                    style: TextStyle(color: _textGrey, fontSize: 14),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => register()),
                      );
                    },
                    child: const Text(
                      'Register',
                      style: TextStyle(
                        color: _primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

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
          color: Colors.white.withOpacity(0.20),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.35),
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: _textDark,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
      prefixIcon: Icon(icon, color: _primary, size: 20),
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
    );
  }
}