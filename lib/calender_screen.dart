import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  bool isLoading = false;
  String? errorMessage;

  Map<String, List<Map<String, dynamic>>> eventsByDate = {};

  @override
  void initState() {
    super.initState();

    selectedDay = DateTime.now();
    loadCalendar(focusedDay);
  }

  // Convert date into YYYY-MM-DD
  String dateKey(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  // Display selected date
  String displayDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Load monthly calendar events from Django
  Future<void> loadCalendar(DateTime date) async {

    if (!mounted) return;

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
        Uri.parse(baseUrl + '/view_calendar'),
        body: {
          'uid': uid,
          'date': dateKey(date),
        },
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        List<dynamic> eventList = data['events'] ?? [];

        Map<String, List<Map<String, dynamic>>> tempEvents = {};

        for (var item in eventList) {

          Map<String, dynamic> event =
          Map<String, dynamic>.from(item);

          String eventDate = event['date'].toString();

          if (!tempEvents.containsKey(eventDate)) {
            tempEvents[eventDate] = [];
          }

          tempEvents[eventDate]!.add(event);
        }

        if (!mounted) return;

        setState(() {
          eventsByDate = tempEvents;
        });

      } else {

        throw Exception(
          data['message'] ?? 'Unable to load calendar',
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

  // Get events for selected date
  List<Map<String, dynamic>> getSelectedEvents() {

    DateTime date = selectedDay ?? focusedDay;

    return eventsByDate[dateKey(date)] ?? [];
  }

  // Display event details
  Widget buildEventCard(Map<String, dynamic> event) {

    bool isExam = event['event_type'] == 'exam';

    String startTime =
    (event['start_time'] ?? '').toString();

    String endTime =
    (event['end_time'] ?? '').toString();

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                Icon(
                  isExam
                      ? Icons.school
                      : Icons.menu_book,
                  color: isExam
                      ? Colors.red
                      : Colors.blue,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    event['title'].toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isExam
                        ? Colors.red.shade100
                        : Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    isExam ? 'EXAM' : 'TASK',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isExam
                          ? Colors.red.shade900
                          : Colors.blue.shade900,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Subject: ${event['subject_name']}',
            ),

            if (startTime.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: Text(
                  isExam
                      ? 'Exam time: $startTime'
                      : 'Study time: $startTime - $endTime',
                ),
              ),

            if (!isExam) ...[

              const SizedBox(height: 5),

              Text(
                'Priority: ${event['priority']}',
              ),

              Text(
                'Status: ${event['status']}',
                style: TextStyle(
                  color: event['status']
                      .toString()
                      .toLowerCase() == 'completed'
                      ? Colors.green
                      : Colors.orange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    List<Map<String, dynamic>> selectedEvents =
    getSelectedEvents();

    return Scaffold(

      appBar: AppBar(
        title: const Text('Academic Calendar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [

          IconButton(
            onPressed: isLoading
                ? null
                : () => loadCalendar(focusedDay),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [

          if (isLoading)
            const LinearProgressIndicator(),

          // Monthly calendar
          TableCalendar<Map<String, dynamic>>(

            firstDay: DateTime(2000, 1, 1),
            lastDay: DateTime(2100, 12, 31),

            focusedDay: focusedDay,

            calendarFormat: CalendarFormat.month,

            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
            ),

            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.blue.shade200,
                shape: BoxShape.circle,
              ),

              selectedDecoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),

              markerDecoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),

              markersMaxCount: 3,
            ),

            selectedDayPredicate: (day) {
              return isSameDay(selectedDay, day);
            },

            eventLoader: (day) {
              return eventsByDate[dateKey(day)] ?? [];
            },

            onDaySelected: (selected, focused) {

              setState(() {
                selectedDay = selected;
                focusedDay = focused;
              });
            },

            onPageChanged: (focused) {

              focusedDay = focused;
              loadCalendar(focused);
            },
          ),

          const Divider(),

          // Selected date
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Expanded(
                  child: Text(
                    'Events on ${displayDate(selectedDay ?? focusedDay)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Text(
                  '${selectedEvents.length} events',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Event list
          Expanded(
            child: errorMessage != null

                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      onPressed: () =>
                          loadCalendar(focusedDay),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            )

                : selectedEvents.isEmpty

                ? const Center(
              child: Text(
                'No tasks or examinations on this date.',
                style: TextStyle(fontSize: 15),
              ),
            )

                : ListView.builder(
              itemCount: selectedEvents.length,

              itemBuilder: (context, index) {
                return buildEventCard(
                  selectedEvents[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}