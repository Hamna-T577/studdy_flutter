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







import 'package:flutter/material.dart';
import 'package:studdy/add_feedback.dart';
import 'package:studdy/add_group.dart';
import 'package:studdy/add_study_plan.dart';
import 'package:studdy/change_password.dart';
import 'package:studdy/playspace.dart';
import 'package:studdy/pomodoro_timer.dart';
import 'package:studdy/profile.dart';
import 'package:studdy/remainders_screen.dart';
import 'package:studdy/study_analytics.dart';
import 'package:studdy/study_availability.dart';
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

class user_home extends StatefulWidget {

  const user_home({super.key});

  @override
  State<user_home> createState() => _user_homeState();
}

class _user_homeState extends State<user_home> {

  // Open selected page
  void openPage(Widget page) {

    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('User Home'),
      ),

      drawer: Drawer(

        child: SafeArea(

          // ListView makes the drawer scrollable
          child: ListView(
            padding: EdgeInsets.zero,
            children: [

              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Studdy - Student Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('User Home'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Profile'),
                onTap: () {
                  openPage(profile());
                },
              ),

              ListTile(
                leading: const Icon(Icons.lightbulb),
                title: const Text('View Tips'),
                onTap: () {
                  openPage(view_tips());
                },
              ),

              ListTile(
                leading: const Icon(Icons.add_box),
                title: const Text('Add Subject'),
                onTap: () {
                  openPage(add_subject());
                },
              ),

              ListTile(
                leading: const Icon(Icons.book),
                title: const Text('View Subject'),
                onTap: () {
                  openPage(view_subject());
                },
              ),

              ListTile(
                leading: const Icon(Icons.folder),
                title: const Text('View Material'),
                onTap: () {
                  openPage(view_material());
                },
              ),

              ListTile(
                leading: const Icon(Icons.group_add),
                title: const Text('Add Group'),
                onTap: () {
                  openPage(add_group());
                },
              ),

              ListTile(
                leading: const Icon(Icons.groups),
                title: const Text('View Groups'),
                onTap: () {
                  openPage(view_grp());
                },
              ),

              const Divider(),

              // Study Planning
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 5),
                child: Text(
                  'STUDY PLANNING',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.calendar_view_week),
                title: const Text('Daily / Weekly Timetable'),
                onTap: () {
                  openPage(const ViewTimetable());
                },
              ),

              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text('Academic Calendar'),
                onTap: () {
                  openPage(const CalendarScreen());
                },
              ),

              ListTile(
                leading: const Icon(Icons.notifications_active),
                title: const Text('Study Reminders'),
                onTap: () {
                  openPage(const RemindersScreen());
                },
              ),

              ListTile(
                leading: const Icon(Icons.analytics),
                title: const Text('Study Analytics'),
                onTap: () {
                  openPage(const StudyAnalytics());
                },
              ),

              ListTile(
                leading: const Icon(Icons.access_time),
                title: const Text('Study Availability'),
                onTap: () {
                  openPage(const StudyAvailabilityScreen());
                },
              ),

              ListTile(
                leading: const Icon(Icons.smart_toy),
                title: const Text('AI Study Assistant'),
                onTap: () {
                  openPage(const AIChatbot());
                },
              ),

              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text('View All Study Plans'),
                onTap: () {
                  openPage(const ViewStudyPlan_all());
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.videogame_asset,
                  color: Colors.deepPurple,
                ),
                title: const Text('PlaySpace - Gaming Zone'),
                onTap: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PlaySpace(),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.timer, color: Colors.blue),
                title: const Text('Pomodoro Study Timer'),
                onTap: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PomodoroTimer(),
                    ),
                  );
                },
              ),
              const Divider(),

              // Account settings
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 5),
                child: Text(
                  'ACCOUNT',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.feedback),
                title: const Text('Add Feedback'),
                onTap: () {
                  openPage(feedback());
                },
              ),

              ListTile(
                leading: const Icon(Icons.lock),
                title: const Text('Change Password'),
                onTap: () {
                  openPage(change_password());
                },
              ),
            ],
          ),
        ),
      ),

      body: const Center(
        child: Text(
          'Welcome to Studdy!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
