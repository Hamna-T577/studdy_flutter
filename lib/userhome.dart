// import 'package:flutter/material.dart';
// import 'package:studdy/add_feedback.dart';
// import 'package:studdy/add_group.dart';
// import 'package:studdy/add_study_plan.dart';
// import 'package:studdy/change_password.dart';
// import 'package:studdy/profile.dart';
// import 'package:studdy/remainders_screen.dart';
// import 'package:studdy/study_analytics.dart';
// import 'package:studdy/study_availability.dart';
// import 'package:studdy/view_grp.dart';
// import 'package:studdy/view_material.dart';
// import 'package:studdy/view_study_plan.dart';
// import 'package:studdy/view_subject.dart';
// import 'package:studdy/view_timetable.dart';
// import 'package:studdy/view_tips.dart';
//
// import 'ViewStudyPlan_all.dart';
// import 'add_subject.dart';
// import 'ai_chatbot.dart';
// import 'calender_screen.dart';
// class user_home extends StatefulWidget {
//   const user_home({super.key});
//
//   @override
//   State<user_home> createState() => _user_homeState();
// }
//
// class _user_homeState extends State<user_home> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('User home'),),
//       drawer: Drawer(
//         child: Column(children: [
//
//
//           ListTile(title: Text('userhome'), onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>user_home()));
//
//           },),
//           ListTile(title: Text('profile'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>profile()));
//           },),
//           ListTile(title: Text('view tips'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_tips()));
//           },),
//           ListTile(title: Text('add subject'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_subject()));
//           },),
//           ListTile(title: Text('view subject'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_subject()));
//           },),
//           ListTile(title: Text('view material'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_material()));
//           },),
//           ListTile(title: Text('add grp'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>add_group()));
//           },),
//           ListTile(title: Text('view grp'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>view_grp()));
//           },),
//           ListTile(title: Text(' ViewTimetable'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewTimetable()));
//           },),
//           ListTile(title: Text(' CalendarScreen'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>CalendarScreen
//               ()));
//           },),
//
//           ListTile(
//             leading: const Icon(Icons.notifications_active),
//             title: const Text('Study Reminders'),
//             onTap: () {
//               Navigator.pop(context);
//
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const RemindersScreen(),
//                 ),
//               );
//             },
//           ),
//
//           ListTile(
//             leading: const Icon(Icons.analytics),
//             title: const Text('Study Analytics'),
//             onTap: () {
//               Navigator.pop(context);
//
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const StudyAnalytics(),
//                 ),
//               );
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.access_time),
//             title: const Text('Study Availability'),
//             onTap: () {
//               Navigator.pop(context);
//
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) =>
//                   const StudyAvailabilityScreen(),
//                 ),
//               );
//             },
//           ),
//
//
//
//
//
//
//           ListTile(
//             leading: const Icon(Icons.smart_toy, color: Colors.blue),
//             title: const Text('AI Study Assistant'),
//             onTap: () {
//               Navigator.pop(context);
//
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const AIChatbot(),
//                 ),
//               );
//             },
//           ),
//           ListTile(title: Text('view all study plan'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewStudyPlan_all()));
//           },),
//
//
//
//
//
//           ListTile(title: Text('Add Feedback'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>feedback()));
//           },),
//           ListTile(title: Text('change password'),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>change_password()));
//           },),
//
//         ],),
//       ),
//     );
//
//   }
// }





//
//
// import 'package:flutter/material.dart';
// import 'package:studdy/add_feedback.dart';
// import 'package:studdy/add_group.dart';
// import 'package:studdy/add_study_plan.dart';
// import 'package:studdy/change_password.dart';
// import 'package:studdy/playspace.dart';
// import 'package:studdy/pomodoro_timer.dart';
// import 'package:studdy/profile.dart';
// import 'package:studdy/remainders_screen.dart';
// import 'package:studdy/study_analytics.dart';
// import 'package:studdy/study_availability.dart';
// import 'package:studdy/studysphere.dart';
// import 'package:studdy/view_grp.dart';
// import 'package:studdy/view_material.dart';
// import 'package:studdy/view_study_plan.dart';
// import 'package:studdy/view_subject.dart';
// import 'package:studdy/view_timetable.dart';
// import 'package:studdy/view_tips.dart';
//
// import 'ViewStudyPlan_all.dart';
// import 'add_subject.dart';
// import 'ai_chatbot.dart';
// import 'calender_screen.dart';
// import 'moodewave.dart';
// import 'moti_avatar.dart';
//
// class user_home extends StatefulWidget {
//
//   const user_home({super.key});
//
//   @override
//   State<user_home> createState() => _user_homeState();
// }
//
// class _user_homeState extends State<user_home> {
//
//   // Open selected page
//   void openPage(Widget page) {
//
//     Navigator.pop(context);
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => page,
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('User Home'),
//       ),
//
//       drawer: Drawer(
//
//         child: SafeArea(
//
//           // ListView makes the drawer scrollable
//           child: ListView(
//             padding: EdgeInsets.zero,
//             children: [
//
//               const DrawerHeader(
//                 decoration: BoxDecoration(
//                   color: Colors.blue,
//                 ),
//                 child: Align(
//                   alignment: Alignment.bottomLeft,
//                   child: Text(
//                     'Studdy - Student Menu',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.home),
//                 title: const Text('User Home'),
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.person),
//                 title: const Text('Profile'),
//                 onTap: () {
//                   openPage(profile());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.lightbulb),
//                 title: const Text('View Tips'),
//                 onTap: () {
//                   openPage(view_tips());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.add_box),
//                 title: const Text('Add Subject'),
//                 onTap: () {
//                   openPage(add_subject());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.book),
//                 title: const Text('View Subject'),
//                 onTap: () {
//                   openPage(view_subject());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.folder),
//                 title: const Text('View Material'),
//                 onTap: () {
//                   openPage(view_material());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.group_add),
//                 title: const Text('Add Group'),
//                 onTap: () {
//                   openPage(add_group());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.groups),
//                 title: const Text('View Groups'),
//                 onTap: () {
//                   openPage(view_grp());
//                 },
//               ),
//
//
//               const Divider(),
//
//               // Study Planning
//               const Padding(
//                 padding: EdgeInsets.fromLTRB(16, 10, 16, 5),
//                 child: Text(
//                   'STUDY PLANNING',
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.calendar_view_week),
//                 title: const Text('Daily / Weekly Timetable'),
//                 onTap: () {
//                   openPage(const ViewTimetable());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.calendar_month),
//                 title: const Text('Academic Calendar'),
//                 onTap: () {
//                   openPage(const CalendarScreen());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.notifications_active),
//                 title: const Text('Study Reminders'),
//                 onTap: () {
//                   openPage(const RemindersScreen());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.analytics),
//                 title: const Text('Study Analytics'),
//                 onTap: () {
//                   openPage(const StudyAnalytics());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.access_time),
//                 title: const Text('Study Availability'),
//                 onTap: () {
//                   openPage(const StudyAvailabilityScreen());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.smart_toy),
//                 title: const Text('AI Study Assistant'),
//                 onTap: () {
//                   openPage(const AIChatbot());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.assignment),
//                 title: const Text('View All Study Plans'),
//                 onTap: () {
//                   openPage(const ViewStudyPlan_all());
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(
//                   Icons.videogame_asset,
//                   color: Colors.deepPurple,
//                 ),
//                 title: const Text('PlaySpace - Gaming Zone'),
//                 onTap: () {
//                   Navigator.pop(context);
//
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const PlaySpace(),
//                     ),
//                   );
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.timer, color: Colors.blue),
//                 title: const Text('Pomodoro Study Timer'),
//                 onTap: () {
//                   Navigator.pop(context);
//
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const PomodoroTimer(),
//                     ),
//                   );
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(
//                   Icons.groups,
//                   color: Colors.indigo,
//                 ),
//                 title: const Text('StudySphere'),
//                 subtitle: const Text('Collaborative Learning'),
//                 onTap: () {
//                   openPage(const StudySphere());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(
//                   Icons.face,
//                   color: Colors.deepPurple,
//                 ),
//                 title: const Text('MOTI - AI Motivator'),
//                 subtitle: const Text('Your motivational companion'),
//                 onTap: () {
//                   openPage(const MotiAvatarScreen());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(
//                   Icons.music_note,
//                   color: Colors.teal,
//                 ),
//                 title: const Text('MoodWave'),
//                 subtitle: const Text('Relaxation Music Lounge'),
//                 onTap: () {
//                   openPage(const MoodWaveScreen());
//                 },
//               ),
//               const Divider(),
//
//               // Account settings
//               const Padding(
//                 padding: EdgeInsets.fromLTRB(16, 10, 16, 5),
//                 child: Text(
//                   'ACCOUNT',
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.feedback),
//                 title: const Text('Add Feedback'),
//                 onTap: () {
//                   openPage(feedback());
//                 },
//               ),
//
//               ListTile(
//                 leading: const Icon(Icons.lock),
//                 title: const Text('Change Password'),
//                 onTap: () {
//                   openPage(change_password());
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//
//       body: const Center(
//         child: Text(
//           'Welcome to Studdy!',
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }

















import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:studdy/add_feedback.dart';
import 'package:studdy/add_group.dart';
import 'package:studdy/add_study_plan.dart';
import 'package:studdy/change_password.dart';
import 'package:studdy/login.dart';
import 'package:studdy/playspace.dart';
import 'package:studdy/pomodoro_timer.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/remainders_screen.dart';
import 'package:studdy/study_analytics.dart';
import 'package:studdy/study_availability.dart';
import 'package:studdy/studysphere.dart';
import 'package:studdy/view_grp.dart';
import 'package:studdy/view_material.dart';
import 'package:studdy/view_study_plan.dart';
import 'package:studdy/view_subject.dart';
import 'package:studdy/view_timetable.dart';
import 'package:studdy/view_tips.dart';

import 'ViewStudyPlan_all.dart';
import 'add_subject.dart';
import 'ai_chatbot.dart';
import 'calender_screen.dart';
import 'moodewave.dart';
import 'moti_avatar.dart';

// ============================================================
// REUSABLE HOVER WRAPPER
// ============================================================
class _Hoverable extends StatefulWidget {
  const _Hoverable({required this.builder, this.onTap});

  final Widget Function(bool isHovered) builder;
  final VoidCallback? onTap;

  @override
  State<_Hoverable> createState() => _HoverableState();
}

class _HoverableState extends State<_Hoverable> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: widget.builder(_hover),
      ),
    );
  }
}

// ============================================================
// HOME PAGE
// ============================================================
class user_home extends StatefulWidget {
  const user_home({super.key});

  @override
  State<user_home> createState() => _user_homeState();
}

class _user_homeState extends State<user_home> {
  // ---------- THEME (Emerald & Deep Forest Palette) ----------
  static const Color primary = Color(0xFF059669);
  static const Color primaryDark = Color(0xFF064E3B);
  static const Color accent = Color(0xFF0D9488);
  static const Color amber = Color(0xFFF59E0B);
  static const Color coral = Color(0xFFF43F5E);
  static const Color pink = Color(0xFFEC4899);
  static const Color teal = Color(0xFF009688);
  static const Color indigo = Color(0xFF3F51B5);
  static const Color deepPurple = Color(0xFF7C3AED);
  static const Color bg = Color(0xFFF6F9F8);
  static const Color darkText = Color(0xFF16221E);
  static const Color mutedText = Color(0xFF7B8A85);
  static const Color border = Color(0xFFE9F0ED);

  // Local asset logo path
  static const String logoAsset = 'assets/img.png';

  // Hero title picture
  static const String heroImage =
      'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=900&q=70';

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ---------- NAVIGATION ----------
  void openPage(Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  void pushPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  // ---------- LOGOUT ----------
  Future<void> _confirmLogout() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: const Row(
          children: [
            Icon(Icons.logout_rounded, color: coral, size: 24),
            SizedBox(width: 10),
            Text(
              'Logout',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: darkText,
              ),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to logout from Studdy?',
          style: TextStyle(
            fontSize: 14,
            color: mutedText,
            height: 1.4,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: mutedText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: coral,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Logout',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('uid');

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const login()),
            (route) => false,
      );
    }
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: bg,
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroSection(),
            const SizedBox(height: 62),
            _buildQuickActions(),
            const SizedBox(height: 28),
            _buildTodaysFocus(),
            const SizedBox(height: 28),
            _buildAiBanner(),
            const SizedBox(height: 28),
            _buildStudySpace(),
            const SizedBox(height: 28),
            _buildWellness(),
            const SizedBox(height: 28),
            _buildAccount(),
            const SizedBox(height: 110),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ================================================================
  // HERO
  // ================================================================
  Widget _buildHeroSection() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 320,
          width: double.infinity,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(34),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  heroImage,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Container(color: primaryDark);
                  },
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: primaryDark),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color(0xD916221E),
                        const Color(0x8C16221E),
                        primaryDark.withOpacity(0.96),
                      ],
                      stops: const [0.0, 0.45, 1.0],
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _heroCircleButton(
                              icon: Icons.menu_rounded,
                              onTap: () =>
                                  _scaffoldKey.currentState?.openDrawer(),
                            ),
                            const SizedBox(width: 10),
                            _buildBrandLogo(),
                            const Spacer(),
                            _heroCircleButton(
                              icon: Icons.notifications_none_rounded,
                              onTap: () => pushPage(const RemindersScreen()),
                            ),
                            const SizedBox(width: 10),
                            _Hoverable(
                              onTap: () => pushPage(profile()),
                              builder: (hover) => AnimatedScale(
                                scale: hover ? 1.08 : 1.0,
                                duration: const Duration(milliseconds: 200),
                                curve: Curves.easeOutCubic,
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Colors.white
                                        .withOpacity(hover ? 0.5 : 0.3),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const CircleAvatar(
                                    radius: 18,
                                    backgroundColor: Colors.white,
                                    child: Icon(
                                      Icons.person,
                                      color: primaryDark,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          '$_greeting 👋',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Ready to study?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: TextField(
                            controller: _searchController,
                            textAlignVertical: TextAlignVertical.center,
                            decoration: const InputDecoration(
                              hintText: 'Search subjects, topics, tasks...',
                              hintStyle: TextStyle(
                                color: mutedText,
                                fontSize: 13.5,
                              ),
                              prefixIcon: Icon(
                                Icons.search,
                                color: primary,
                                size: 21,
                              ),
                              border: InputBorder.none,
                              contentPadding:
                              EdgeInsets.symmetric(horizontal: 6),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: -46,
          child: _buildStatsCard(),
        ),
      ],
    );
  }

  // Reusable local asset logo widget
  Widget _assetLogo({
    double size = 38,
    double radius = 12,
    double iconSize = 20,
  }) {
    return Container(
      height: size,
      width: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withOpacity(0.55),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.22),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Image.asset(
        logoAsset,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.auto_stories_rounded,
          color: primary,
          size: iconSize,
        ),
      ),
    );
  }

  // Branded logo + "Studdy" name at top of home page
  Widget _buildBrandLogo() {
    return _Hoverable(
      onTap: () {},
      builder: (hover) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _assetLogo(size: 38, radius: 12, iconSize: 20),
          const SizedBox(width: 9),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Studdy',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  height: 1.0,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Smart Study',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroCircleButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return _Hoverable(
      onTap: onTap,
      builder: (hover) => AnimatedScale(
        scale: hover ? 1.08 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(hover ? 0.4 : 0.2),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(hover ? 0.6 : 0.25),
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          _statItem(Icons.menu_book_rounded, '6', 'Subjects', primary),
          _statDivider(),
          _statItem(Icons.check_circle_rounded, '24', 'Completed', accent),
          _statDivider(),
          _statItem(Icons.timer_rounded, '12.5', 'Hours', amber),
          _statDivider(),
          _statItem(Icons.local_fire_department_rounded, '7', 'Streak', coral),
        ],
      ),
    );
  }

  Widget _statItem(IconData icon, String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              color: darkText,
              fontSize: 15,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: const TextStyle(
              color: mutedText,
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statDivider() {
    return Container(height: 44, width: 1, color: border);
  }

  // ================================================================
  // QUICK ACTIONS
  // ================================================================
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Quick Actions'),
        SizedBox(
          height: 102,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            children: [
              _quickAction(
                icon: Icons.add_box_rounded,
                label: 'Add Subject',
                color: primary,
                onTap: () => pushPage(add_subject()),
              ),
              _quickAction(
                icon: Icons.calendar_view_week_rounded,
                label: 'Timetable',
                color: const Color(0xFF0891B2),
                onTap: () => pushPage(const ViewTimetable()),
              ),
              _quickAction(
                icon: Icons.calendar_month_rounded,
                label: 'Calendar',
                color: amber,
                onTap: () => pushPage(const CalendarScreen()),
              ),
              _quickAction(
                icon: Icons.notifications_active_rounded,
                label: 'Reminders',
                color: pink,
                onTap: () => pushPage(const RemindersScreen()),
              ),
              _quickAction(
                icon: Icons.analytics_rounded,
                label: 'Analytics',
                color: accent,
                onTap: () => pushPage(const StudyAnalytics()),
              ),
              _quickAction(
                icon: Icons.access_time_rounded,
                label: 'Availability',
                color: const Color(0xFFF97316),
                onTap: () => pushPage(const StudyAvailabilityScreen()),
              ),
              _quickAction(
                icon: Icons.timer_rounded,
                label: 'Pomodoro',
                color: coral,
                onTap: () => pushPage(const PomodoroTimer()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: _Hoverable(
        onTap: onTap,
        builder: (hover) => SizedBox(
          width: 74,
          child: Column(
            children: [
              AnimatedScale(
                scale: hover ? 1.08 : 1.0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  height: 58,
                  width: 58,
                  decoration: BoxDecoration(
                    color: hover ? color.withOpacity(0.10) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: hover ? color.withOpacity(0.35) : border,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: hover
                            ? color.withOpacity(0.22)
                            : const Color(0xFF16221E).withOpacity(0.05),
                        blurRadius: hover ? 18 : 12,
                        offset: Offset(0, hover ? 8 : 5),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: hover ? FontWeight.w700 : FontWeight.w600,
                  color: hover ? color : darkText,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================================================================
  // TODAY'S FOCUS
  // ================================================================
  Widget _buildTodaysFocus() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: _Hoverable(
        onTap: () => pushPage(const ViewTimetable()),
        builder: (hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: hover
                  ? [const Color(0xFF0D9488), primary]
                  : [primary, primaryDark],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: primary.withOpacity(hover ? 0.42 : 0.28),
                blurRadius: hover ? 26 : 20,
                offset: Offset(0, hover ? 14 : 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 6,
                          width: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF6EE7B7),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          "TODAY'S FOCUS",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'Data Structures',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Binary Trees — Chapter 7',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    color: Colors.white,
                    size: 15,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '2:00 PM – 3:30 PM',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.95),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    '65%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: const LinearProgressIndicator(
                  value: 0.65,
                  minHeight: 7,
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================================================================
  // AI BANNER
  // ================================================================
  Widget _buildAiBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: _Hoverable(
        onTap: () => pushPage(const AIChatbot()),
        builder: (hover) => AnimatedScale(
          scale: hover ? 1.015 : 1.0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D9488), Color(0xFF059669)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: primary.withOpacity(hover ? 0.42 : 0.28),
                  blurRadius: hover ? 28 : 20,
                  offset: Offset(0, hover ? 14 : 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  height: 56,
                  width: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: const Icon(
                    Icons.smart_toy_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI Study Assistant',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Ask about today\'s plan, pending topics or reschedule sessions.',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 11.5,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  transform: Matrix4.translationValues(hover ? 4 : 0, 0, 0),
                  padding: const EdgeInsets.all(9),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    color: primary,
                    size: 17,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================================================================
  // STUDY SPACE
  // ================================================================
  Widget _buildStudySpace() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Your Study Space',
          action: 'View Plans',
          onAction: () => pushPage(const ViewStudyPlan_all()),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _featureTile(
                title: 'Daily / Weekly Timetable',
                subtitle: 'View and edit your study schedule',
                icon: Icons.calendar_view_week_rounded,
                color: const Color(0xFF0891B2),
                imageUrl:
                'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=400&q=60',
                onTap: () => pushPage(const ViewTimetable()),
              ),
              const SizedBox(height: 12),
              _featureTile(
                title: 'Academic Calendar',
                subtitle: 'Exams, deadlines and important dates',
                icon: Icons.calendar_month_rounded,
                color: amber,
                imageUrl:
                'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=400&q=60',
                onTap: () => pushPage(const CalendarScreen()),
              ),
              const SizedBox(height: 12),
              _featureTile(
                title: 'Study Reminders',
                subtitle: 'Never miss a session or deadline',
                icon: Icons.notifications_active_rounded,
                color: pink,
                imageUrl:
                'https://images.unsplash.com/photo-1517842645767-c639042777db?auto=format&fit=crop&w=400&q=60',
                onTap: () => pushPage(const RemindersScreen()),
              ),
              const SizedBox(height: 12),
              _featureTile(
                title: 'Study Analytics',
                subtitle: 'Track productivity and progress',
                icon: Icons.analytics_rounded,
                color: accent,
                imageUrl:
                'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=400&q=60',
                onTap: () => pushPage(const StudyAnalytics()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _featureTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String imageUrl,
    required VoidCallback onTap,
  }) {
    return _Hoverable(
      onTap: onTap,
      builder: (hover) => AnimatedScale(
        scale: hover ? 1.015 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hover ? color.withOpacity(0.4) : border,
              width: hover ? 1.4 : 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: hover
                    ? color.withOpacity(0.18)
                    : const Color(0xFF16221E).withOpacity(0.05),
                blurRadius: hover ? 24 : 14,
                offset: Offset(0, hover ? 10 : 6),
              ),
            ],
          ),
          child: Row(
            children: [
              _networkImage(
                imageUrl,
                width: 64,
                height: 64,
                radius: BorderRadius.circular(16),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: hover ? color : darkText,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: mutedText,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  color: hover ? color : color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: hover ? Colors.white : color,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================================================================
  // WELLNESS
  // ================================================================
  Widget _buildWellness() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Focus & Wellness'),
        SizedBox(
          height: 172,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            children: [
              _wellnessCard(
                title: 'Pomodoro Timer',
                subtitle: '25 min focused sessions',
                imageUrl:
                'https://images.unsplash.com/photo-1499750310107-5fef28a66643?auto=format&fit=crop&w=500&q=60',
                tag: 'Focus',
                tagColor: coral,
                onTap: () => pushPage(const PomodoroTimer()),
              ),
              _wellnessCard(
                title: 'PlaySpace',
                subtitle: 'Take a break & play',
                imageUrl:
                'https://images.unsplash.com/photo-1542751371-adc38448a05e?auto=format&fit=crop&w=500&q=60',
                tag: 'Fun',
                tagColor: primary,
                onTap: () => pushPage(const PlaySpace()),
              ),
              _wellnessCard(
                title: 'StudySphere',
                subtitle: 'Collaborative learning',
                imageUrl:
                'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=500&q=60',
                tag: 'Collab',
                tagColor: indigo,
                onTap: () => pushPage(const StudySphere()),
              ),
              _wellnessCard(
                title: 'MOTI Avatar',
                subtitle: 'Your AI motivator',
                imageUrl:
                'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?auto=format&fit=crop&w=500&q=60',
                tag: 'Motivation',
                tagColor: deepPurple,
                onTap: () => pushPage(const MotiAvatarScreen()),
              ),
              _wellnessCard(
                title: 'MoodWave',
                subtitle: 'Relaxation music lounge',
                imageUrl:
                'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=500&q=60',
                tag: 'Relax',
                tagColor: teal,
                onTap: () => pushPage(const MoodWaveScreen()),
              ),
              _wellnessCard(
                title: 'Study Tips',
                subtitle: 'Improve your learning',
                imageUrl:
                'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=500&q=60',
                tag: 'Tips',
                tagColor: accent,
                onTap: () => pushPage(view_tips()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _wellnessCard({
    required String title,
    required String subtitle,
    required String imageUrl,
    required String tag,
    required Color tagColor,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: _Hoverable(
        onTap: onTap,
        builder: (hover) => AnimatedScale(
          scale: hover ? 1.04 : 1.0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: hover ? tagColor.withOpacity(0.4) : border,
              ),
              boxShadow: [
                BoxShadow(
                  color: hover
                      ? tagColor.withOpacity(0.22)
                      : const Color(0xFF16221E).withOpacity(0.06),
                  blurRadius: hover ? 24 : 14,
                  offset: Offset(0, hover ? 12 : 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    _networkImage(
                      imageUrl,
                      width: 200,
                      height: 96,
                      radius: const BorderRadius.vertical(
                        top: Radius.circular(22),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: tagColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: tagColor.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: hover ? tagColor : darkText,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================================================================
  // ACCOUNT (With Logout)
  // ================================================================
  Widget _buildAccount() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Account'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: border),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF16221E).withOpacity(0.05),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                _accountTile(
                  icon: Icons.person_outline_rounded,
                  color: primary,
                  title: 'My Profile',
                  onTap: () => pushPage(profile()),
                ),
                _thinDivider(),
                _accountTile(
                  icon: Icons.feedback_outlined,
                  color: amber,
                  title: 'Add Feedback',
                  onTap: () => pushPage(feedback()),
                ),
                _thinDivider(),
                _accountTile(
                  icon: Icons.lock_outline_rounded,
                  color: pink,
                  title: 'Change Password',
                  onTap: () => pushPage(change_password()),
                ),
                _thinDivider(),
                _accountTile(
                  icon: Icons.logout_rounded,
                  color: coral,
                  title: 'Logout',
                  onTap: _confirmLogout,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _accountTile({
    required IconData icon,
    required Color color,
    required String title,
    required VoidCallback onTap,
  }) {
    return _Hoverable(
      onTap: onTap,
      builder: (hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: hover ? color.withOpacity(0.06) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          leading: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: hover ? color : color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: hover ? Colors.white : color,
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: hover ? color : darkText,
            ),
          ),
          trailing: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            transform: Matrix4.translationValues(hover ? 3 : 0, 0, 0),
            child: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: hover ? color : mutedText,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  // ================================================================
  // HELPERS
  // ================================================================
  Widget _sectionTitle(
      String title, {
        String? action,
        VoidCallback? onAction,
      }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: darkText,
                letterSpacing: -0.3,
              ),
            ),
          ),
          if (action != null && onAction != null)
            _Hoverable(
              onTap: onAction,
              builder: (hover) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 2,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      action,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: hover ? primaryDark : primary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: hover ? primaryDark : primary,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _thinDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 16,
      endIndent: 16,
      color: border,
    );
  }

  Widget _networkImage(
      String url, {
        required double width,
        required double height,
        required BorderRadius radius,
      }) {
    return ClipRRect(
      borderRadius: radius,
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Container(
            width: width,
            height: height,
            color: const Color(0xFFEEF3F1),
            child: const Center(
              child: SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          color: const Color(0xFFEEF3F1),
          child: Icon(
            Icons.image_rounded,
            color: mutedText.withOpacity(0.6),
            size: 26,
          ),
        ),
      ),
    );
  }

  // ================================================================
  // DRAWER (With Logout + Asset Logo)
  // ================================================================
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [primary, primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  _assetLogo(size: 52, radius: 16, iconSize: 28),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Studdy',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Student Learning Menu',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _drawerItem(
                    icon: Icons.home_rounded,
                    title: 'User Home',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  _drawerItem(
                    icon: Icons.person_rounded,
                    title: 'Profile',
                    onTap: () => openPage(profile()),
                  ),
                  _drawerItem(
                    icon: Icons.lightbulb_rounded,
                    title: 'View Tips',
                    onTap: () => openPage(view_tips()),
                  ),

                  _drawerSectionTitle('SUBJECTS & MATERIALS'),
                  _drawerItem(
                    icon: Icons.add_box_rounded,
                    title: 'Add Subject',
                    onTap: () => openPage(add_subject()),
                  ),
                  _drawerItem(
                    icon: Icons.book_rounded,
                    title: 'View Subject',
                    onTap: () => openPage(view_subject()),
                  ),
                  _drawerItem(
                    icon: Icons.folder_rounded,
                    title: 'View Material',
                    onTap: () => openPage(view_material()),
                  ),
                  _drawerItem(
                    icon: Icons.group_add_rounded,
                    title: 'Add Group',
                    onTap: () => openPage(add_group()),
                  ),
                  _drawerItem(
                    icon: Icons.groups_rounded,
                    title: 'View Groups',
                    onTap: () => openPage(view_grp()),
                  ),

                  _drawerSectionTitle('STUDY PLANNING'),
                  _drawerItem(
                    icon: Icons.calendar_view_week_rounded,
                    title: 'Daily / Weekly Timetable',
                    onTap: () => openPage(const ViewTimetable()),
                  ),
                  _drawerItem(
                    icon: Icons.calendar_month_rounded,
                    title: 'Academic Calendar',
                    onTap: () => openPage(const CalendarScreen()),
                  ),
                  _drawerItem(
                    icon: Icons.notifications_active_rounded,
                    title: 'Study Reminders',
                    onTap: () => openPage(const RemindersScreen()),
                  ),
                  _drawerItem(
                    icon: Icons.analytics_rounded,
                    title: 'Study Analytics',
                    onTap: () => openPage(const StudyAnalytics()),
                  ),
                  _drawerItem(
                    icon: Icons.access_time_rounded,
                    title: 'Study Availability',
                    onTap: () => openPage(const StudyAvailabilityScreen()),
                  ),
                  _drawerItem(
                    icon: Icons.smart_toy_rounded,
                    title: 'AI Study Assistant',
                    onTap: () => openPage(const AIChatbot()),
                  ),
                  _drawerItem(
                    icon: Icons.assignment_rounded,
                    title: 'View All Study Plans',
                    onTap: () => openPage(const ViewStudyPlan_all()),
                  ),

                  _drawerSectionTitle('FOCUS & WELLNESS'),
                  _drawerItem(
                    icon: Icons.videogame_asset_rounded,
                    title: 'PlaySpace',
                    subtitle: 'Gaming Zone',
                    onTap: () => openPage(const PlaySpace()),
                  ),
                  _drawerItem(
                    icon: Icons.timer_rounded,
                    title: 'Pomodoro Study Timer',
                    onTap: () => openPage(const PomodoroTimer()),
                  ),
                  _drawerItem(
                    icon: Icons.groups_rounded,
                    title: 'StudySphere',
                    subtitle: 'Collaborative Learning',
                    onTap: () => openPage(const StudySphere()),
                  ),
                  _drawerItem(
                    icon: Icons.face_rounded,
                    title: 'MOTI - AI Motivator',
                    subtitle: 'Your motivational companion',
                    onTap: () => openPage(const MotiAvatarScreen()),
                  ),
                  _drawerItem(
                    icon: Icons.music_note_rounded,
                    title: 'MoodWave',
                    subtitle: 'Relaxation Music Lounge',
                    onTap: () => openPage(const MoodWaveScreen()),
                  ),

                  _drawerSectionTitle('ACCOUNT'),
                  _drawerItem(
                    icon: Icons.feedback_rounded,
                    title: 'Add Feedback',
                    onTap: () => openPage(feedback()),
                  ),
                  _drawerItem(
                    icon: Icons.lock_rounded,
                    title: 'Change Password',
                    onTap: () => openPage(change_password()),
                  ),
                  _drawerItem(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    onTap: () {
                      Navigator.pop(context);
                      _confirmLogout();
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
      child: Text(
        title,
        style: const TextStyle(
          color: mutedText,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return _Hoverable(
      onTap: onTap,
      builder: (hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: hover ? primary.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: ListTile(
          dense: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          leading: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: hover ? primary : primary.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: hover ? Colors.white : primary,
              size: 18,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: hover ? FontWeight.w700 : FontWeight.w600,
              color: hover ? primary : darkText,
            ),
          ),
          subtitle: subtitle == null
              ? null
              : Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: mutedText,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  // ================================================================
  // BOTTOM NAVIGATION
  // ================================================================
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _bottomNavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                active: true,
                onTap: () {},
              ),
              _bottomNavItem(
                icon: Icons.calendar_view_week_rounded,
                label: 'Timetable',
                onTap: () => pushPage(const ViewTimetable()),
              ),
              _bottomNavItem(
                icon: Icons.smart_toy_rounded,
                label: 'AI Chat',
                highlight: true,
                onTap: () => pushPage(const AIChatbot()),
              ),
              _bottomNavItem(
                icon: Icons.calendar_month_rounded,
                label: 'Calendar',
                onTap: () => pushPage(const CalendarScreen()),
              ),
              _bottomNavItem(
                icon: Icons.menu_rounded,
                label: 'Menu',
                onTap: () => _scaffoldKey.currentState?.openDrawer(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomNavItem({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
    bool active = false,
    bool highlight = false,
  }) {
    return _Hoverable(
      onTap: onTap,
      builder: (hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: highlight
              ? primary.withOpacity(0.12)
              : active
              ? primary.withOpacity(0.08)
              : hover
              ? primary.withOpacity(0.06)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 22,
              color: highlight || active || hover ? primary : mutedText,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: highlight || active || hover
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: highlight || active || hover ? primary : mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}