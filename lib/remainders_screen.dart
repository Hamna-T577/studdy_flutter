//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/data/latest_all.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;
// import 'package:flutter_timezone/flutter_timezone.dart';
//
// class RemindersScreen extends StatefulWidget {
//   const RemindersScreen({super.key});
//
//   @override
//   State<RemindersScreen> createState() => _RemindersScreenState();
// }
//
// class _RemindersScreenState extends State<RemindersScreen> {
//
//   final FlutterLocalNotificationsPlugin notifications =
//   FlutterLocalNotificationsPlugin();
//
//   List<Map<String, dynamic>> events = [];
//
//   bool isLoading = false;
//   bool notificationsReady = false;
//
//   String? errorMessage;
//
//   @override
//   void initState() {
//     super.initState();
//     loadReminders();
//   }
//
//   // Initialize Android notifications
//   Future<void> initializeNotifications() async {
//
//     if (kIsWeb || notificationsReady) {
//       return;
//     }
//
//     tz.initializeTimeZones();
//
//     String zoneName =
//     await FlutterTimezone.getLocalTimezone();
//
//     tz.setLocalLocation(
//       tz.getLocation(zoneName),
//     );
//
//     const AndroidInitializationSettings androidSettings =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     const InitializationSettings settings =
//     InitializationSettings(
//       android: androidSettings,
//     );
//
//     await notifications.initialize(settings);
//
//     // Ask permission on Android 13 and newer
//     await notifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.requestNotificationsPermission();
//
//     notificationsReady = true;
//   }
//
//   // Load reminders from Django
//   Future<void> loadReminders() async {
//
//     setState(() {
//       isLoading = true;
//       errorMessage = null;
//     });
//
//     try {
//
//       SharedPreferences prefs =
//       await SharedPreferences.getInstance();
//
//       String baseUrl = prefs.getString('ip') ?? '';
//       String uid = prefs.getString('uid') ?? '';
//
//       if (baseUrl.isEmpty || uid.isEmpty) {
//         throw Exception('Student ID or server IP not found');
//       }
//
//       var response = await http.post(
//         Uri.parse(baseUrl + '/view_reminders'),
//         body: {
//           'uid': uid,
//         },
//       ).timeout(const Duration(seconds: 30));
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         List<dynamic> result = data['events'] ?? [];
//
//         List<Map<String, dynamic>> loadedEvents =
//         result.map((item) {
//           return Map<String, dynamic>.from(item);
//         }).toList();
//
//         if (!mounted) return;
//
//         setState(() {
//           events = loadedEvents;
//         });
//
//         // Schedule local notifications on Android
//         await scheduleNotifications(loadedEvents);
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to load reminders',
//         );
//       }
//
//     } catch (e) {
//
//       if (!mounted) return;
//
//       setState(() {
//         errorMessage =
//             e.toString().replaceFirst('Exception: ', '');
//       });
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//       }
//     }
//   }
//
//   // Find when the notification should appear
//   DateTime? getReminderDate(Map<String, dynamic> event) {
//
//     try {
//
//       DateTime eventDate = DateTime.parse(
//         event['date'].toString(),
//       );
//
//       bool isExam = event['event_type'] == 'exam';
//
//       String startTime =
//       (event['start_time'] ?? '').toString();
//
//       if (isExam) {
//
//         // Examination reminder: one day before at 9 AM
//         return DateTime(
//           eventDate.year,
//           eventDate.month,
//           eventDate.day - 1,
//           9,
//           0,
//         );
//       }
//
//       if (startTime.isNotEmpty) {
//
//         // Study session reminder: 15 minutes before
//         List<String> parts = startTime.split(':');
//
//         if (parts.length == 2) {
//
//           int hour = int.parse(parts[0]);
//           int minute = int.parse(parts[1]);
//
//           return DateTime(
//             eventDate.year,
//             eventDate.month,
//             eventDate.day,
//             hour,
//             minute,
//           ).subtract(const Duration(minutes: 15));
//         }
//       }
//
//       // Task without a session time: remind at 9 AM
//       return DateTime(
//         eventDate.year,
//         eventDate.month,
//         eventDate.day,
//         9,
//         0,
//       );
//
//     } catch (e) {
//       return null;
//     }
//   }
//
//   // Schedule all upcoming notifications
//   Future<void> scheduleNotifications(
//       List<Map<String, dynamic>> eventList) async {
//
//     // Chrome supports the reminder screen but not scheduled notifications.
//     if (kIsWeb ||
//         defaultTargetPlatform != TargetPlatform.android) {
//       return;
//     }
//
//     try {
//
//       await initializeNotifications();
//
//       // Refresh the scheduled reminders
//       await notifications.cancelAll();
//
//       for (var event in eventList) {
//
//         bool isExam = event['event_type'] == 'exam';
//
//         if (!isExam &&
//             event['status'].toString().toLowerCase() == 'completed') {
//           continue;
//         }
//
//         DateTime? reminderDate =
//         getReminderDate(event);
//
//         if (reminderDate == null ||
//             !reminderDate.isAfter(DateTime.now())) {
//           continue;
//         }
//
//         int eventId =
//             int.tryParse(event['id'].toString()) ?? 0;
//
//         if (eventId <= 0) continue;
//
//         // Give tasks and exams different notification IDs
//         int notificationId =
//             eventId * 2 + (isExam ? 1 : 0);
//
//         String title = isExam
//             ? 'Upcoming Examination'
//             : 'Study Reminder';
//
//         String body =
//             '${event['title']} - ${event['subject_name']}';
//
//         await notifications.zonedSchedule(
//           notificationId,
//           title,
//           body,
//           tz.TZDateTime.from(
//             reminderDate,
//             tz.local,
//           ),
//           const NotificationDetails(
//             android: AndroidNotificationDetails(
//               'studdy_reminders',
//               'Study Reminders',
//               channelDescription:
//               'Notifications for study tasks and examinations',
//               importance: Importance.max,
//               priority: Priority.high,
//             ),
//           ),
//           androidScheduleMode:
//           AndroidScheduleMode.inexactAllowWhileIdle,
//           payload:
//           '${event['event_type']}:${event['id']}',
//         );
//       }
//
//     } catch (e) {
//       debugPrint('Notification scheduling error: $e');
//     }
//   }
//
//   // Format date
//   String formatDate(String value) {
//
//     try {
//
//       DateTime date = DateTime.parse(value);
//
//       return '${date.day}/${date.month}/${date.year}';
//
//     } catch (e) {
//       return value;
//     }
//   }
//
//   // Check overdue task
//   bool isOverdue(Map<String, dynamic> event) {
//
//     if (event['event_type'] == 'exam') {
//       return false;
//     }
//
//     if (event['status'].toString().toLowerCase() ==
//         'completed') {
//       return false;
//     }
//
//     DateTime eventDate =
//     DateTime.parse(event['date'].toString());
//
//     DateTime today = DateTime.now();
//
//     return DateTime(
//       eventDate.year,
//       eventDate.month,
//       eventDate.day,
//     ).isBefore(
//       DateTime(today.year, today.month, today.day),
//     );
//   }
//
//   // Display reminder card
//   Widget buildReminderCard(Map<String, dynamic> event) {
//
//     bool isExam = event['event_type'] == 'exam';
//     bool overdue = isOverdue(event);
//
//     String startTime =
//     (event['start_time'] ?? '').toString();
//
//     String endTime =
//     (event['end_time'] ?? '').toString();
//
//     return Card(
//       margin: const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 6,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(14),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Row(
//               children: [
//
//                 Icon(
//                   isExam
//                       ? Icons.school
//                       : Icons.notifications_active,
//                   color: isExam
//                       ? Colors.red
//                       : Colors.blue,
//                 ),
//
//                 const SizedBox(width: 10),
//
//                 Expanded(
//                   child: Text(
//                     event['title'].toString(),
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//
//                 if (overdue)
//                   const Chip(
//                     label: Text('Overdue'),
//                     backgroundColor: Colors.orange,
//                   )
//                 else if (isExam)
//                   const Chip(
//                     label: Text('Exam'),
//                     backgroundColor: Color(0xFFFFCDD2),
//                   )
//                 else
//                   const Chip(
//                     label: Text('Task'),
//                     backgroundColor: Color(0xFFBBDEFB),
//                   ),
//               ],
//             ),
//
//             const SizedBox(height: 8),
//
//             Text(
//               'Subject: ${event['subject_name']}',
//             ),
//
//             Text(
//               'Date: ${formatDate(event['date'].toString())}',
//             ),
//
//             if (startTime.isNotEmpty)
//               Text(
//                 isExam
//                     ? 'Exam time: $startTime'
//                     : 'Study time: $startTime - $endTime',
//               ),
//
//             if (!isExam)
//               Text(
//                 'Priority: ${event['priority']}',
//               ),
//
//             if (!isExam)
//               Text(
//                 'Status: ${event['status']}',
//               ),
//
//             const SizedBox(height: 5),
//
//             Text(
//               isExam
//                   ? 'Reminder: One day before the examination'
//                   : startTime.isNotEmpty
//                   ? 'Reminder: 15 minutes before the study session'
//                   : 'Reminder: 9 AM on the due date',
//               style: const TextStyle(
//                 color: Colors.blue,
//                 fontSize: 12,
//               ),
//             ),
//           ],
//         ),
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
//         title: const Text('Study Reminders'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//         actions: [
//
//           IconButton(
//             onPressed: isLoading ? null : loadReminders,
//             icon: const Icon(Icons.refresh),
//           ),
//         ],
//       ),
//
//       body: Column(
//         children: [
//
//           if (isLoading)
//             const LinearProgressIndicator(),
//
//           if (kIsWeb)
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(12),
//               color: Colors.orange.shade50,
//               child: const Text(
//                 'Browser preview: reminders are displayed here. '
//                     'Scheduled notifications require the Android app.',
//                 textAlign: TextAlign.center,
//               ),
//             ),
//
//           Expanded(
//             child: errorMessage != null
//
//                 ? Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Text(
//                   errorMessage!,
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             )
//
//                 : events.isEmpty && !isLoading
//
//                 ? const Center(
//               child: Text(
//                 'No upcoming reminders found.',
//                 style: TextStyle(fontSize: 16),
//               ),
//             )
//
//                 : ListView(
//               padding: const EdgeInsets.only(
//                 top: 10,
//                 bottom: 20,
//               ),
//               children: [
//
//                 Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Text(
//                     'Upcoming Tasks and Examinations: ${events.length}',
//                     style: const TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//
//                 ...events.map(
//                       (event) => buildReminderCard(event),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }











import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final FlutterLocalNotificationsPlugin notifications =
  FlutterLocalNotificationsPlugin();

  List<Map<String, dynamic>> events = [];
  bool isLoading = false;
  bool notificationsReady = false;
  String? errorMessage;

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _coral = Color(0xFFF43F5E);
  static const Color _amber = Color(0xFFF59E0B);
  static const Color _green = Color(0xFF059669);

  @override
  void initState() {
    super.initState();
    loadReminders();
  }

  Future<void> initializeNotifications() async {
    if (kIsWeb || notificationsReady) return;

    tz.initializeTimeZones();
    String zoneName = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(zoneName));

    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings =
    InitializationSettings(android: androidSettings);

    await notifications.initialize(settings);
    await notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    notificationsReady = true;
  }

  Future<void> loadReminders() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/view_reminders'),
        body: {'uid': uid},
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        List<dynamic> result = data['events'] ?? [];
        List<Map<String, dynamic>> loadedEvents =
        result.map((e) => Map<String, dynamic>.from(e)).toList();

        if (!mounted) return;
        setState(() => events = loadedEvents);

        await scheduleNotifications(loadedEvents);
      } else {
        throw Exception(data['message'] ?? 'Unable to load reminders');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() =>
      errorMessage = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  DateTime? getReminderDate(Map<String, dynamic> event) {
    try {
      DateTime eventDate = DateTime.parse(event['date'].toString());
      bool isExam = event['event_type'] == 'exam';
      String startTime = (event['start_time'] ?? '').toString();

      if (isExam) {
        return DateTime(
            eventDate.year, eventDate.month, eventDate.day - 1, 9, 0);
      }
      if (startTime.isNotEmpty) {
        List<String> parts = startTime.split(':');
        if (parts.length == 2) {
          int hour = int.parse(parts[0]);
          int minute = int.parse(parts[1]);
          return DateTime(
              eventDate.year, eventDate.month, eventDate.day, hour, minute)
              .subtract(const Duration(minutes: 15));
        }
      }
      return DateTime(eventDate.year, eventDate.month, eventDate.day, 9, 0);
    } catch (e) {
      return null;
    }
  }

  Future<void> scheduleNotifications(
      List<Map<String, dynamic>> eventList) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;

    try {
      await initializeNotifications();
      await notifications.cancelAll();

      for (var event in eventList) {
        bool isExam = event['event_type'] == 'exam';

        if (!isExam &&
            event['status'].toString().toLowerCase() == 'completed') {
          continue;
        }

        DateTime? reminderDate = getReminderDate(event);
        if (reminderDate == null || !reminderDate.isAfter(DateTime.now())) {
          continue;
        }

        int eventId = int.tryParse(event['id'].toString()) ?? 0;
        if (eventId <= 0) continue;

        int notificationId = eventId * 2 + (isExam ? 1 : 0);
        String title = isExam ? 'Upcoming Examination' : 'Study Reminder';
        String body = '${event['title']} - ${event['subject_name']}';

        await notifications.zonedSchedule(
          notificationId,
          title,
          body,
          tz.TZDateTime.from(reminderDate, tz.local),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'studdy_reminders',
              'Study Reminders',
              channelDescription:
              'Notifications for study tasks and examinations',
              importance: Importance.max,
              priority: Priority.high,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          payload: '${event['event_type']}:${event['id']}',
        );
      }
    } catch (e) {
      debugPrint('Notification scheduling error: $e');
    }
  }

  String formatDate(String value) {
    try {
      DateTime date = DateTime.parse(value);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return value;
    }
  }

  bool isOverdue(Map<String, dynamic> event) {
    if (event['event_type'] == 'exam') return false;
    if (event['status'].toString().toLowerCase() == 'completed') return false;

    DateTime eventDate = DateTime.parse(event['date'].toString());
    DateTime today = DateTime.now();

    return DateTime(eventDate.year, eventDate.month, eventDate.day)
        .isBefore(DateTime(today.year, today.month, today.day));
  }

  // ---------- UI HELPERS ----------

  Widget _statItem(IconData icon, Color color, String value, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11.5, color: _textGrey),
          ),
        ],
      ),
    );
  }

  Widget _statsCard() {
    int examCount = events.where((e) => e['event_type'] == 'exam').length;
    int taskCount = events.length - examCount;
    int overdueCount = events.where((e) => isOverdue(e)).length;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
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
      child: Row(
        children: [
          _statItem(Icons.school_rounded, _primary, '$examCount', 'Exams'),
          _statItem(Icons.assignment_rounded, _primary, '$taskCount', 'Tasks'),
          if (overdueCount > 0)
            _statItem(Icons.warning_amber_rounded, _coral, '$overdueCount',
                'Overdue'),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 15, color: _textGrey),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: _textGrey,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _textDark,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildReminderCard(Map<String, dynamic> event) {
    bool isExam = event['event_type'] == 'exam';
    bool overdue = isOverdue(event);
    String startTime = (event['start_time'] ?? '').toString();
    String endTime = (event['end_time'] ?? '').toString();
    bool isCompleted = event['status'].toString().toLowerCase() == 'completed';

    Color accentColor;
    IconData icon;
    String chipText;

    if (overdue) {
      accentColor = _coral;
      icon = Icons.warning_amber_rounded;
      chipText = 'Overdue';
    } else if (isExam) {
      accentColor = _coral;
      icon = Icons.school_rounded;
      chipText = 'Exam';
    } else if (isCompleted) {
      accentColor = _green;
      icon = Icons.check_circle_rounded;
      chipText = 'Done';
    } else {
      accentColor = _primary;
      icon = Icons.assignment_rounded;
      chipText = 'Task';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: overdue
            ? Border.all(color: _coral.withOpacity(0.4), width: 1.2)
            : null,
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
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accentColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  event['title'].toString(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  chipText,
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _row(Icons.book_rounded, 'Subject',
              event['subject_name'].toString()),
          const SizedBox(height: 6),
          _row(Icons.calendar_today_rounded, 'Date',
              formatDate(event['date'].toString())),
          if (startTime.isNotEmpty) ...[
            const SizedBox(height: 6),
            _row(
              Icons.schedule_rounded,
              isExam ? 'Exam time' : 'Study time',
              isExam ? startTime : '$startTime - $endTime',
            ),
          ],
          if (!isExam && event['priority'] != null) ...[
            const SizedBox(height: 6),
            _row(Icons.flag_rounded, 'Priority', event['priority'].toString()),
          ],
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_active_rounded,
                  size: 15,
                  color: _primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isExam
                        ? 'Reminder: 1 day before exam at 9 AM'
                        : startTime.isNotEmpty
                        ? 'Reminder: 15 minutes before session'
                        : 'Reminder: 9 AM on due date',
                    style: const TextStyle(
                      color: _primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Padding(
      padding: const EdgeInsets.all(60),
      child: Column(
        children: [
          Container(
            height: 88,
            width: 88,
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              size: 42,
              color: _primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No reminders yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your upcoming tasks and exams will appear here',
            style: TextStyle(fontSize: 12.5, color: _textGrey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Padding(
      padding: const EdgeInsets.all(60),
      child: Column(
        children: [
          const Icon(Icons.error_outline_rounded, size: 48, color: _coral),
          const SizedBox(height: 12),
          Text(
            errorMessage ?? 'Unable to load reminders',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _textGrey),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: loadReminders,
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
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
        title: const Text(
          'Study Reminders',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: isLoading ? null : loadReminders,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (isLoading)
              const LinearProgressIndicator(
                minHeight: 3,
                color: _primary,
                backgroundColor: _border,
              ),

            if (kIsWeb)
              Container(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _amber.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Browser preview: reminders shown here. Scheduled notifications require the Android app.',
                  style: TextStyle(fontSize: 12, color: _textDark),
                  textAlign: TextAlign.center,
                ),
              ),

            if (errorMessage != null)
              Expanded(child: _buildError())
            else if (isLoading && events.isEmpty)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (events.isEmpty)
                Expanded(child: _buildEmpty())
              else
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _statsCard(),
                        const SizedBox(height: 16),
                        ...events.map((e) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildReminderCard(e),
                        )),
                      ],
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}