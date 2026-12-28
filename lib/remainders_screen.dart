
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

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

  @override
  void initState() {
    super.initState();
    loadReminders();
  }

  // Initialize Android notifications
  Future<void> initializeNotifications() async {

    if (kIsWeb || notificationsReady) {
      return;
    }

    tz.initializeTimeZones();

    String zoneName =
    await FlutterTimezone.getLocalTimezone();

    tz.setLocalLocation(
      tz.getLocation(zoneName),
    );

    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
    InitializationSettings(
      android: androidSettings,
    );

    await notifications.initialize(settings);

    // Ask permission on Android 13 and newer
    await notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    notificationsReady = true;
  }

  // Load reminders from Django
  Future<void> loadReminders() async {

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse(baseUrl + '/view_reminders'),
        body: {
          'uid': uid,
        },
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        List<dynamic> result = data['events'] ?? [];

        List<Map<String, dynamic>> loadedEvents =
        result.map((item) {
          return Map<String, dynamic>.from(item);
        }).toList();

        if (!mounted) return;

        setState(() {
          events = loadedEvents;
        });

        // Schedule local notifications on Android
        await scheduleNotifications(loadedEvents);

      } else {

        throw Exception(
          data['message'] ?? 'Unable to load reminders',
        );
      }

    } catch (e) {

      if (!mounted) return;

      setState(() {
        errorMessage =
            e.toString().replaceFirst('Exception: ', '');
      });

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Find when the notification should appear
  DateTime? getReminderDate(Map<String, dynamic> event) {

    try {

      DateTime eventDate = DateTime.parse(
        event['date'].toString(),
      );

      bool isExam = event['event_type'] == 'exam';

      String startTime =
      (event['start_time'] ?? '').toString();

      if (isExam) {

        // Examination reminder: one day before at 9 AM
        return DateTime(
          eventDate.year,
          eventDate.month,
          eventDate.day - 1,
          9,
          0,
        );
      }

      if (startTime.isNotEmpty) {

        // Study session reminder: 15 minutes before
        List<String> parts = startTime.split(':');

        if (parts.length == 2) {

          int hour = int.parse(parts[0]);
          int minute = int.parse(parts[1]);

          return DateTime(
            eventDate.year,
            eventDate.month,
            eventDate.day,
            hour,
            minute,
          ).subtract(const Duration(minutes: 15));
        }
      }

      // Task without a session time: remind at 9 AM
      return DateTime(
        eventDate.year,
        eventDate.month,
        eventDate.day,
        9,
        0,
      );

    } catch (e) {
      return null;
    }
  }

  // Schedule all upcoming notifications
  Future<void> scheduleNotifications(
      List<Map<String, dynamic>> eventList) async {

    // Chrome supports the reminder screen but not scheduled notifications.
    if (kIsWeb ||
        defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    try {

      await initializeNotifications();

      // Refresh the scheduled reminders
      await notifications.cancelAll();

      for (var event in eventList) {

        bool isExam = event['event_type'] == 'exam';

        if (!isExam &&
            event['status'].toString().toLowerCase() == 'completed') {
          continue;
        }

        DateTime? reminderDate =
        getReminderDate(event);

        if (reminderDate == null ||
            !reminderDate.isAfter(DateTime.now())) {
          continue;
        }

        int eventId =
            int.tryParse(event['id'].toString()) ?? 0;

        if (eventId <= 0) continue;

        // Give tasks and exams different notification IDs
        int notificationId =
            eventId * 2 + (isExam ? 1 : 0);

        String title = isExam
            ? 'Upcoming Examination'
            : 'Study Reminder';

        String body =
            '${event['title']} - ${event['subject_name']}';

        await notifications.zonedSchedule(
          notificationId,
          title,
          body,
          tz.TZDateTime.from(
            reminderDate,
            tz.local,
          ),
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
          androidScheduleMode:
          AndroidScheduleMode.inexactAllowWhileIdle,
          payload:
          '${event['event_type']}:${event['id']}',
        );
      }

    } catch (e) {
      debugPrint('Notification scheduling error: $e');
    }
  }

  // Format date
  String formatDate(String value) {

    try {

      DateTime date = DateTime.parse(value);

      return '${date.day}/${date.month}/${date.year}';

    } catch (e) {
      return value;
    }
  }

  // Check overdue task
  bool isOverdue(Map<String, dynamic> event) {

    if (event['event_type'] == 'exam') {
      return false;
    }

    if (event['status'].toString().toLowerCase() ==
        'completed') {
      return false;
    }

    DateTime eventDate =
    DateTime.parse(event['date'].toString());

    DateTime today = DateTime.now();

    return DateTime(
      eventDate.year,
      eventDate.month,
      eventDate.day,
    ).isBefore(
      DateTime(today.year, today.month, today.day),
    );
  }

  // Display reminder card
  Widget buildReminderCard(Map<String, dynamic> event) {

    bool isExam = event['event_type'] == 'exam';
    bool overdue = isOverdue(event);

    String startTime =
    (event['start_time'] ?? '').toString();

    String endTime =
    (event['end_time'] ?? '').toString();

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                Icon(
                  isExam
                      ? Icons.school
                      : Icons.notifications_active,
                  color: isExam
                      ? Colors.red
                      : Colors.blue,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    event['title'].toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                if (overdue)
                  const Chip(
                    label: Text('Overdue'),
                    backgroundColor: Colors.orange,
                  )
                else if (isExam)
                  const Chip(
                    label: Text('Exam'),
                    backgroundColor: Color(0xFFFFCDD2),
                  )
                else
                  const Chip(
                    label: Text('Task'),
                    backgroundColor: Color(0xFFBBDEFB),
                  ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Subject: ${event['subject_name']}',
            ),

            Text(
              'Date: ${formatDate(event['date'].toString())}',
            ),

            if (startTime.isNotEmpty)
              Text(
                isExam
                    ? 'Exam time: $startTime'
                    : 'Study time: $startTime - $endTime',
              ),

            if (!isExam)
              Text(
                'Priority: ${event['priority']}',
              ),

            if (!isExam)
              Text(
                'Status: ${event['status']}',
              ),

            const SizedBox(height: 5),

            Text(
              isExam
                  ? 'Reminder: One day before the examination'
                  : startTime.isNotEmpty
                  ? 'Reminder: 15 minutes before the study session'
                  : 'Reminder: 9 AM on the due date',
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Study Reminders'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [

          IconButton(
            onPressed: isLoading ? null : loadReminders,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [

          if (isLoading)
            const LinearProgressIndicator(),

          if (kIsWeb)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.orange.shade50,
              child: const Text(
                'Browser preview: reminders are displayed here. '
                    'Scheduled notifications require the Android app.',
                textAlign: TextAlign.center,
              ),
            ),

          Expanded(
            child: errorMessage != null

                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                ),
              ),
            )

                : events.isEmpty && !isLoading

                ? const Center(
              child: Text(
                'No upcoming reminders found.',
                style: TextStyle(fontSize: 16),
              ),
            )

                : ListView(
              padding: const EdgeInsets.only(
                top: 10,
                bottom: 20,
              ),
              children: [

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    'Upcoming Tasks and Examinations: ${events.length}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                ...events.map(
                      (event) => buildReminderCard(event),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
