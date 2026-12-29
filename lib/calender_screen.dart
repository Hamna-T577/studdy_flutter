// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:table_calendar/table_calendar.dart';
//
// class CalendarScreen extends StatefulWidget {
//   const CalendarScreen({super.key});
//
//   @override
//   State<CalendarScreen> createState() => _CalendarScreenState();
// }
//
// class _CalendarScreenState extends State<CalendarScreen> {
//
//   DateTime focusedDay = DateTime.now();
//   DateTime? selectedDay;
//
//   bool isLoading = false;
//   String? errorMessage;
//
//   Map<String, List<Map<String, dynamic>>> eventsByDate = {};
//
//   @override
//   void initState() {
//     super.initState();
//
//     selectedDay = DateTime.now();
//     loadCalendar(focusedDay);
//   }
//
//   // Convert date into YYYY-MM-DD
//   String dateKey(DateTime date) {
//     return '${date.year.toString().padLeft(4, '0')}-'
//         '${date.month.toString().padLeft(2, '0')}-'
//         '${date.day.toString().padLeft(2, '0')}';
//   }
//
//   // Display selected date
//   String displayDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }
//
//   // Load monthly calendar events from Django
//   Future<void> loadCalendar(DateTime date) async {
//
//     if (!mounted) return;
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
//         Uri.parse(baseUrl + '/view_calendar'),
//         body: {
//           'uid': uid,
//           'date': dateKey(date),
//         },
//       ).timeout(const Duration(seconds: 30));
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         List<dynamic> eventList = data['events'] ?? [];
//
//         Map<String, List<Map<String, dynamic>>> tempEvents = {};
//
//         for (var item in eventList) {
//
//           Map<String, dynamic> event =
//           Map<String, dynamic>.from(item);
//
//           String eventDate = event['date'].toString();
//
//           if (!tempEvents.containsKey(eventDate)) {
//             tempEvents[eventDate] = [];
//           }
//
//           tempEvents[eventDate]!.add(event);
//         }
//
//         if (!mounted) return;
//
//         setState(() {
//           eventsByDate = tempEvents;
//         });
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to load calendar',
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
//   // Get events for selected date
//   List<Map<String, dynamic>> getSelectedEvents() {
//
//     DateTime date = selectedDay ?? focusedDay;
//
//     return eventsByDate[dateKey(date)] ?? [];
//   }
//
//   // Display event details
//   Widget buildEventCard(Map<String, dynamic> event) {
//
//     bool isExam = event['event_type'] == 'exam';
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
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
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
//                       : Icons.menu_book,
//                   color: isExam
//                       ? Colors.red
//                       : Colors.blue,
//                 ),
//
//                 const SizedBox(width: 8),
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
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 9,
//                     vertical: 5,
//                   ),
//                   decoration: BoxDecoration(
//                     color: isExam
//                         ? Colors.red.shade100
//                         : Colors.blue.shade100,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Text(
//                     isExam ? 'EXAM' : 'TASK',
//                     style: TextStyle(
//                       fontSize: 11,
//                       fontWeight: FontWeight.bold,
//                       color: isExam
//                           ? Colors.red.shade900
//                           : Colors.blue.shade900,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 8),
//
//             Text(
//               'Subject: ${event['subject_name']}',
//             ),
//
//             if (startTime.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 5),
//                 child: Text(
//                   isExam
//                       ? 'Exam time: $startTime'
//                       : 'Study time: $startTime - $endTime',
//                 ),
//               ),
//
//             if (!isExam) ...[
//
//               const SizedBox(height: 5),
//
//               Text(
//                 'Priority: ${event['priority']}',
//               ),
//
//               Text(
//                 'Status: ${event['status']}',
//                 style: TextStyle(
//                   color: event['status']
//                       .toString()
//                       .toLowerCase() == 'completed'
//                       ? Colors.green
//                       : Colors.orange,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     List<Map<String, dynamic>> selectedEvents =
//     getSelectedEvents();
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('Academic Calendar'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//         actions: [
//
//           IconButton(
//             onPressed: isLoading
//                 ? null
//                 : () => loadCalendar(focusedDay),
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
//           // Monthly calendar
//           TableCalendar<Map<String, dynamic>>(
//
//             firstDay: DateTime(2000, 1, 1),
//             lastDay: DateTime(2100, 12, 31),
//
//             focusedDay: focusedDay,
//
//             calendarFormat: CalendarFormat.month,
//
//             headerStyle: const HeaderStyle(
//               titleCentered: true,
//               formatButtonVisible: false,
//             ),
//
//             calendarStyle: CalendarStyle(
//               todayDecoration: BoxDecoration(
//                 color: Colors.blue.shade200,
//                 shape: BoxShape.circle,
//               ),
//
//               selectedDecoration: const BoxDecoration(
//                 color: Colors.blue,
//                 shape: BoxShape.circle,
//               ),
//
//               markerDecoration: const BoxDecoration(
//                 color: Colors.orange,
//                 shape: BoxShape.circle,
//               ),
//
//               markersMaxCount: 3,
//             ),
//
//             selectedDayPredicate: (day) {
//               return isSameDay(selectedDay, day);
//             },
//
//             eventLoader: (day) {
//               return eventsByDate[dateKey(day)] ?? [];
//             },
//
//             onDaySelected: (selected, focused) {
//
//               setState(() {
//                 selectedDay = selected;
//                 focusedDay = focused;
//               });
//             },
//
//             onPageChanged: (focused) {
//
//               focusedDay = focused;
//               loadCalendar(focused);
//             },
//           ),
//
//           const Divider(),
//
//           // Selected date
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//
//                 Expanded(
//                   child: Text(
//                     'Events on ${displayDate(selectedDay ?? focusedDay)}',
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//
//                 Text(
//                   '${selectedEvents.length} events',
//                   style: const TextStyle(
//                     color: Colors.blue,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Event list
//           Expanded(
//             child: errorMessage != null
//
//                 ? Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//
//                     Text(
//                       errorMessage!,
//                       textAlign: TextAlign.center,
//                     ),
//
//                     const SizedBox(height: 10),
//
//                     ElevatedButton(
//                       onPressed: () =>
//                           loadCalendar(focusedDay),
//                       child: const Text('Retry'),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//
//                 : selectedEvents.isEmpty
//
//                 ? const Center(
//               child: Text(
//                 'No tasks or examinations on this date.',
//                 style: TextStyle(fontSize: 15),
//               ),
//             )
//
//                 : ListView.builder(
//               itemCount: selectedEvents.length,
//
//               itemBuilder: (context, index) {
//                 return buildEventCard(
//                   selectedEvents[index],
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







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

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _examColor = Color(0xFFF43F5E);
  static const Color _amber = Color(0xFFF59E0B);

  @override
  void initState() {
    super.initState();
    selectedDay = DateTime.now();
    loadCalendar(focusedDay);
  }

  String dateKey(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  String displayDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> loadCalendar(DateTime date) async {
    if (!mounted) return;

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
        Uri.parse(baseUrl + '/view_calendar'),
        body: {'uid': uid, 'date': dateKey(date)},
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        List<dynamic> eventList = data['events'] ?? [];
        Map<String, List<Map<String, dynamic>>> tempEvents = {};

        for (var item in eventList) {
          Map<String, dynamic> event = Map<String, dynamic>.from(item);
          String eventDate = event['date'].toString();
          if (!tempEvents.containsKey(eventDate)) {
            tempEvents[eventDate] = [];
          }
          tempEvents[eventDate]!.add(event);
        }

        if (!mounted) return;
        setState(() => eventsByDate = tempEvents);
      } else {
        throw Exception(data['message'] ?? 'Unable to load calendar');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  List<Map<String, dynamic>> getSelectedEvents() {
    DateTime date = selectedDay ?? focusedDay;
    return eventsByDate[dateKey(date)] ?? [];
  }

  Widget buildEventCard(Map<String, dynamic> event) {
    final bool isExam = event['event_type'] == 'exam';

    final String startTime = (event['start_time'] ?? '').toString();
    final String endTime = (event['end_time'] ?? '').toString();

    final Color color = isExam ? _examColor : _primary;

    final String status = (event['status'] ?? '').toString();
    final bool isCompleted = status.toLowerCase() == 'completed';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: color, width: 5)),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isExam
                          ? Icons.school_rounded
                          : Icons.menu_book_rounded,
                      color: color,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event['title'].toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Subject: ${event['subject_name']}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: _textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isExam ? 'EXAM' : 'TASK',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
              if (startTime.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 16,
                        color: _textGrey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isExam
                            ? 'Exam time: $startTime'
                            : 'Study time: $startTime - $endTime',
                        style: const TextStyle(
                          fontSize: 13,
                          color: _textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              if (!isExam) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _bg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Priority: ${event['priority']}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _textGrey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: (isCompleted ? _primary : _amber)
                            .withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isCompleted ? _primary : _amber,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> selectedEvents = getSelectedEvents();
    final DateTime activeDate = selectedDay ?? focusedDay;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: _textDark,
        centerTitle: true,
        title: const Text(
          'Academic Calendar',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: isLoading ? null : () => loadCalendar(focusedDay),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          if (isLoading)
            const LinearProgressIndicator(
              minHeight: 3,
              color: _primary,
              backgroundColor: _border,
            ),

          // Monthly calendar
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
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
              child: TableCalendar<Map<String, dynamic>>(
                firstDay: DateTime(2000, 1, 1),
                lastDay: DateTime(2100, 12, 31),
                focusedDay: focusedDay,
                rowHeight: 42,
                calendarFormat: CalendarFormat.month,
                availableCalendarFormats: const {
                  CalendarFormat.month: 'Month',
                },
                headerStyle: const HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  leftChevronIcon: Icon(
                    Icons.chevron_left_rounded,
                    color: _textDark,
                  ),
                  rightChevronIcon: Icon(
                    Icons.chevron_right_rounded,
                    color: _textDark,
                  ),
                ),
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: _primary.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  todayTextStyle: const TextStyle(
                    color: _textDark,
                    fontWeight: FontWeight.bold,
                  ),
                  selectedDecoration: const BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: const BoxDecoration(
                    color: _amber,
                    shape: BoxShape.circle,
                  ),
                  markersMaxCount: 3,
                  outsideDaysVisible: false,
                ),
                selectedDayPredicate: (day) {
                  return isSameDay(selectedDay, day);
                },
                eventLoader: (day) {
                  return eventsByDate[dateKey(day)] ??
                      <Map<String, dynamic>>[];
                },
                onDaySelected: (selected, focused) {
                  setState(() {
                    selectedDay = selected;
                    focusedDay = focused;
                  });
                },
                onPageChanged: (focused) {
                  setState(() => focusedDay = focused);
                  loadCalendar(focused);
                },
              ),
            ),
          ),

          // Selected date header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Row(
              children: [
                const Icon(Icons.event_rounded, size: 18, color: _primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Events on ${displayDate(activeDate)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: _textDark,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${selectedEvents.length} events',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _primary,
                    ),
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
                    const Icon(
                      Icons.error_outline_rounded,
                      color: _examColor,
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: _textGrey),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => loadCalendar(focusedDay),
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
              ),
            )
                : selectedEvents.isEmpty
                ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.event_busy_rounded,
                    size: 40,
                    color: _textGrey,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'No tasks or examinations on this date.',
                    style: TextStyle(fontSize: 14, color: _textGrey),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.only(bottom: 16),
              itemCount: selectedEvents.length,
              itemBuilder: (context, index) {
                return buildEventCard(selectedEvents[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}