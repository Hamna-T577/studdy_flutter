//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewTimetable extends StatefulWidget {
//   const ViewTimetable({super.key});
//
//   @override
//   State<ViewTimetable> createState() => _ViewTimetableState();
// }
//
// class _ViewTimetableState extends State<ViewTimetable> {
//
//   DateTime selectedDate = DateTime.now();
//
//   String viewType = 'weekly';
//
//   bool isLoading = false;
//
//   String? errorMessage;
//
//   String startDate = '';
//   String endDate = '';
//
//   List<dynamic> tasks = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadTimetable();
//   }
//
//   // Convert date into YYYY-MM-DD format
//   String getApiDate(DateTime date) {
//     return '${date.year.toString().padLeft(4, '0')}-'
//         '${date.month.toString().padLeft(2, '0')}-'
//         '${date.day.toString().padLeft(2, '0')}';
//   }
//
//   // Convert date into readable format
//   String formatDate(String value) {
//     try {
//       DateTime date = DateTime.parse(value);
//
//       const months = [
//         'January', 'February', 'March', 'April',
//         'May', 'June', 'July', 'August',
//         'September', 'October', 'November', 'December'
//       ];
//
//       const weekdays = [
//         'Monday', 'Tuesday', 'Wednesday',
//         'Thursday', 'Friday', 'Saturday', 'Sunday'
//       ];
//
//       return '${weekdays[date.weekday - 1]}, '
//           '${date.day} ${months[date.month - 1]} ${date.year}';
//
//     } catch (e) {
//       return value;
//     }
//   }
//
//   // Load timetable from Django
//   Future<void> loadTimetable() async {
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
//         Uri.parse(baseUrl + "/view_timetable"),
//         body: {
//           'uid': uid,
//           'view_type': viewType,
//           'date': getApiDate(selectedDate),
//         },
//       ).timeout(const Duration(seconds: 30));
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         if (!mounted) return;
//
//         setState(() {
//           tasks = data['tasks'] ?? [];
//           startDate = data['start_date'] ?? '';
//           endDate = data['end_date'] ?? '';
//         });
//
//       } else {
//         throw Exception(
//             data['message'] ?? 'Unable to load timetable');
//       }
//
//     } catch (e) {
//
//       if (!mounted) return;
//
//       setState(() {
//         errorMessage = e.toString().replaceFirst('Exception: ', '');
//         tasks = [];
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
//   // Change day or week
//   void changeDate(int value) {
//
//     setState(() {
//       if (viewType == 'daily') {
//         selectedDate = selectedDate.add(
//           Duration(days: value),
//         );
//       } else {
//         selectedDate = selectedDate.add(
//           Duration(days: value * 7),
//         );
//       }
//     });
//
//     loadTimetable();
//   }
//
//   // Pick a date from calendar
//   Future<void> pickDate() async {
//
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//
//     if (picked != null) {
//       setState(() {
//         selectedDate = picked;
//       });
//
//       loadTimetable();
//     }
//   }
//
//   // Display tasks grouped by date
//   Widget buildTaskList() {
//
//     Map<String, List<dynamic>> groupedTasks = {};
//
//     for (var task in tasks) {
//
//       String date = task['due_date'].toString();
//
//       if (!groupedTasks.containsKey(date)) {
//         groupedTasks[date] = [];
//       }
//
//       groupedTasks[date]!.add(task);
//     }
//
//     List<String> dates = groupedTasks.keys.toList()..sort();
//
//     List<Widget> widgets = [];
//
//     for (String date in dates) {
//
//       widgets.add(
//         Padding(
//           padding: const EdgeInsets.only(
//             top: 14,
//             bottom: 6,
//           ),
//           child: Text(
//             formatDate(date),
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.blue,
//             ),
//           ),
//         ),
//       );
//
//       for (var task in groupedTasks[date]!) {
//
//         widgets.add(
//           Card(
//             margin: const EdgeInsets.only(bottom: 10),
//             elevation: 2,
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   Text(
//                     task['task_name'].toString(),
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Text(
//                     'Subject: ${task['subject_name']}',
//                   ),
//
//                   Text(
//                     'Study Plan: ${task['plan_title']}',
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   Text(
//                     'Priority: ${task['priority']}',
//                     style: const TextStyle(
//                       color: Colors.deepOrange,
//                     ),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   Text(
//                     'Status: ${task['status']}',
//                     style: TextStyle(
//                       color: task['status']
//                           .toString()
//                           .toLowerCase() == 'completed'
//                           ? Colors.green
//                           : Colors.blue,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       }
//     }
//
//     return ListView(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       children: widgets,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('Study Timetable'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//         actions: [
//           IconButton(
//             onPressed: isLoading ? null : loadTimetable,
//             icon: const Icon(Icons.refresh),
//           ),
//         ],
//       ),
//
//       body: Column(
//         children: [
//
//           const SizedBox(height: 12),
//
//           // Daily and Weekly selection
//           Row(
//             children: [
//
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   child: ElevatedButton(
//                     onPressed: isLoading ? null : () {
//                       setState(() {
//                         viewType = 'daily';
//                       });
//                       loadTimetable();
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: viewType == 'daily'
//                           ? Colors.blue
//                           : Colors.grey.shade200,
//                       foregroundColor: viewType == 'daily'
//                           ? Colors.white
//                           : Colors.black,
//                     ),
//                     child: const Text('Daily View'),
//                   ),
//                 ),
//               ),
//
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8),
//                   child: ElevatedButton(
//                     onPressed: isLoading ? null : () {
//                       setState(() {
//                         viewType = 'weekly';
//                       });
//                       loadTimetable();
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: viewType == 'weekly'
//                           ? Colors.blue
//                           : Colors.grey.shade200,
//                       foregroundColor: viewType == 'weekly'
//                           ? Colors.white
//                           : Colors.black,
//                     ),
//                     child: const Text('Weekly View'),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 10),
//
//           // Date navigation
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//
//               IconButton(
//                 onPressed: isLoading ? null : () => changeDate(-1),
//                 icon: const Icon(Icons.arrow_back_ios),
//               ),
//
//               Expanded(
//                 child: InkWell(
//                   onTap: pickDate,
//                   child: Column(
//                     children: [
//
//                       Text(
//                         viewType == 'daily'
//                             ? formatDate(getApiDate(selectedDate))
//                             : 'Select a week',
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 15,
//                         ),
//                       ),
//
//                       if (viewType == 'weekly' &&
//                           startDate.isNotEmpty &&
//                           endDate.isNotEmpty)
//                         Text(
//                           '${formatDate(startDate)}\n'
//                               'to ${formatDate(endDate)}',
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontSize: 12,
//                             color: Colors.grey,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               IconButton(
//                 onPressed: isLoading ? null : () => changeDate(1),
//                 icon: const Icon(Icons.arrow_forward_ios),
//               ),
//
//               IconButton(
//                 onPressed: isLoading ? null : pickDate,
//                 icon: const Icon(Icons.calendar_month),
//               ),
//             ],
//           ),
//
//           const Divider(),
//
//           // Task count
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Total Tasks: ${tasks.length}',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//
//           // Timetable contents
//           Expanded(
//             child: isLoading
//                 ? const Center(
//               child: CircularProgressIndicator(),
//             )
//                 : errorMessage != null
//                 ? Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Text(
//                   errorMessage!,
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             )
//                 : tasks.isEmpty
//                 ? const Center(
//               child: Text(
//                 'No study tasks found for this period.',
//                 style: TextStyle(fontSize: 16),
//               ),
//             )
//                 : buildTaskList(),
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

class ViewTimetable extends StatefulWidget {
  const ViewTimetable({super.key});

  @override
  State<ViewTimetable> createState() => _ViewTimetableState();
}

class _ViewTimetableState extends State<ViewTimetable> {
  DateTime selectedDate = DateTime.now();
  String viewType = 'weekly';
  bool isLoading = false;
  String? errorMessage;
  String startDate = '';
  String endDate = '';
  List<dynamic> tasks = [];

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _amber = Color(0xFFF59E0B);
  static const Color _coral = Color(0xFFF43F5E);

  @override
  void initState() {
    super.initState();
    loadTimetable();
  }

  String getApiDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  String formatDate(String value) {
    try {
      DateTime date = DateTime.parse(value);

      const months = [
        'January', 'February', 'March', 'April',
        'May', 'June', 'July', 'August',
        'September', 'October', 'November', 'December'
      ];

      const weekdays = [
        'Monday', 'Tuesday', 'Wednesday',
        'Thursday', 'Friday', 'Saturday', 'Sunday'
      ];

      return '${weekdays[date.weekday - 1]}, '
          '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (e) {
      return value;
    }
  }

  Future<void> loadTimetable() async {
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
        Uri.parse(baseUrl + '/view_timetable'),
        body: {
          'uid': uid,
          'view_type': viewType,
          'date': getApiDate(selectedDate),
        },
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        if (!mounted) return;

        setState(() {
          tasks = data['tasks'] ?? [];
          startDate = data['start_date'] ?? '';
          endDate = data['end_date'] ?? '';
        });
      } else {
        throw Exception(data['message'] ?? 'Unable to load timetable');
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
        tasks = [];
      });
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void changeDate(int value) {
    setState(() {
      if (viewType == 'daily') {
        selectedDate = selectedDate.add(Duration(days: value));
      } else {
        selectedDate = selectedDate.add(Duration(days: value * 7));
      }
    });
    loadTimetable();
  }

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
      loadTimetable();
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
        title: const Text(
          'Study Timetable',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: isLoading ? null : loadTimetable,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // View toggle + Date navigation card
            Container(
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              padding: const EdgeInsets.all(14),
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
              child: Column(
                children: [
                  // Segmented toggle
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: _bg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: _toggleButton('Daily View', 'daily')),
                        Expanded(child: _toggleButton('Weekly View', 'weekly')),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Date navigator
                  Row(
                    children: [
                      _navButton(
                        icon: Icons.chevron_left_rounded,
                        onTap: isLoading ? null : () => changeDate(-1),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: isLoading ? null : pickDate,
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Column(
                              children: [
                                Text(
                                  viewType == 'daily'
                                      ? formatDate(getApiDate(selectedDate))
                                      : 'Select a week',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                    color: _textDark,
                                  ),
                                ),
                                if (viewType == 'weekly' &&
                                    startDate.isNotEmpty &&
                                    endDate.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3),
                                    child: Text(
                                      '${formatDate(startDate)}\nto ${formatDate(endDate)}',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: _textGrey,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      _navButton(
                        icon: Icons.chevron_right_rounded,
                        onTap: isLoading ? null : () => changeDate(1),
                      ),
                      const SizedBox(width: 6),
                      _navButton(
                        icon: Icons.calendar_month_rounded,
                        onTap: isLoading ? null : pickDate,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Task count bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
              child: Row(
                children: [
                  const Icon(Icons.list_alt_rounded,
                      size: 18, color: _primary),
                  const SizedBox(width: 8),
                  Text(
                    'Total Tasks: ${tasks.length}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _textDark,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : errorMessage != null
                  ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          size: 44, color: _coral),
                      const SizedBox(height: 10),
                      Text(
                        errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: _textGrey),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: loadTimetable,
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
                  : tasks.isEmpty
                  ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.event_busy_rounded,
                        size: 44, color: _textGrey),
                    SizedBox(height: 10),
                    Text(
                      'No study tasks found for this period.',
                      style: TextStyle(
                          fontSize: 14, color: _textGrey),
                    ),
                  ],
                ),
              )
                  : buildTaskList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggleButton(String label, String type) {
    bool active = viewType == type;
    return GestureDetector(
      onTap: isLoading
          ? null
          : () {
        setState(() => viewType = type);
        loadTimetable();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? _primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : _textGrey,
          ),
        ),
      ),
    );
  }

  Widget _navButton({required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, size: 20, color: _textDark),
      ),
    );
  }

  Widget buildTaskList() {
    Map<String, List<dynamic>> groupedTasks = {};

    for (var task in tasks) {
      String date = task['due_date'].toString();
      if (!groupedTasks.containsKey(date)) {
        groupedTasks[date] = [];
      }
      groupedTasks[date]!.add(task);
    }

    List<String> dates = groupedTasks.keys.toList()..sort();
    List<Widget> widgets = [];

    for (String date in dates) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Row(
            children: [
              Container(
                height: 8,
                width: 8,
                decoration: const BoxDecoration(
                  color: _primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                formatDate(date),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _primary,
                ),
              ),
            ],
          ),
        ),
      );

      for (var task in groupedTasks[date]!) {
        bool isCompleted =
            task['status'].toString().toLowerCase() == 'completed';
        String priority = task['priority'].toString();
        Color priorityColor = _amber;
        if (priority.toLowerCase() == 'high') priorityColor = _coral;
        if (priority.toLowerCase() == 'low') priorityColor = _primary;

        widgets.add(
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        task['task_name'].toString(),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: (isCompleted ? _primary : _textGrey)
                            .withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        task['status'].toString(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isCompleted ? _primary : _textGrey,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Subject: ${task['subject_name']}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: _textGrey,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Study Plan: ${task['plan_title']}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: _textGrey,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: priorityColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Priority: $priority',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: priorityColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: widgets,
    );
  }
}