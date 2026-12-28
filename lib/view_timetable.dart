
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

  @override
  void initState() {
    super.initState();
    loadTimetable();
  }

  // Convert date into YYYY-MM-DD format
  String getApiDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  // Convert date into readable format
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

  // Load timetable from Django
  Future<void> loadTimetable() async {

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
        Uri.parse(baseUrl + "/view_timetable"),
        body: {
          'uid': uid,
          'view_type': viewType,
          'date': getApiDate(selectedDate),
        },
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        if (!mounted) return;

        setState(() {
          tasks = data['tasks'] ?? [];
          startDate = data['start_date'] ?? '';
          endDate = data['end_date'] ?? '';
        });

      } else {
        throw Exception(
            data['message'] ?? 'Unable to load timetable');
      }

    } catch (e) {

      if (!mounted) return;

      setState(() {
        errorMessage = e.toString().replaceFirst('Exception: ', '');
        tasks = [];
      });

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Change day or week
  void changeDate(int value) {

    setState(() {
      if (viewType == 'daily') {
        selectedDate = selectedDate.add(
          Duration(days: value),
        );
      } else {
        selectedDate = selectedDate.add(
          Duration(days: value * 7),
        );
      }
    });

    loadTimetable();
  }

  // Pick a date from calendar
  Future<void> pickDate() async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });

      loadTimetable();
    }
  }

  // Display tasks grouped by date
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
          padding: const EdgeInsets.only(
            top: 14,
            bottom: 6,
          ),
          child: Text(
            formatDate(date),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      );

      for (var task in groupedTasks[date]!) {

        widgets.add(
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    task['task_name'].toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Subject: ${task['subject_name']}',
                  ),

                  Text(
                    'Study Plan: ${task['plan_title']}',
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Priority: ${task['priority']}',
                    style: const TextStyle(
                      color: Colors.deepOrange,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Status: ${task['status']}',
                    style: TextStyle(
                      color: task['status']
                          .toString()
                          .toLowerCase() == 'completed'
                          ? Colors.green
                          : Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    }

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: widgets,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Study Timetable'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: isLoading ? null : loadTimetable,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [

          const SizedBox(height: 12),

          // Daily and Weekly selection
          Row(
            children: [

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ElevatedButton(
                    onPressed: isLoading ? null : () {
                      setState(() {
                        viewType = 'daily';
                      });
                      loadTimetable();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: viewType == 'daily'
                          ? Colors.blue
                          : Colors.grey.shade200,
                      foregroundColor: viewType == 'daily'
                          ? Colors.white
                          : Colors.black,
                    ),
                    child: const Text('Daily View'),
                  ),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ElevatedButton(
                    onPressed: isLoading ? null : () {
                      setState(() {
                        viewType = 'weekly';
                      });
                      loadTimetable();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: viewType == 'weekly'
                          ? Colors.blue
                          : Colors.grey.shade200,
                      foregroundColor: viewType == 'weekly'
                          ? Colors.white
                          : Colors.black,
                    ),
                    child: const Text('Weekly View'),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Date navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                onPressed: isLoading ? null : () => changeDate(-1),
                icon: const Icon(Icons.arrow_back_ios),
              ),

              Expanded(
                child: InkWell(
                  onTap: pickDate,
                  child: Column(
                    children: [

                      Text(
                        viewType == 'daily'
                            ? formatDate(getApiDate(selectedDate))
                            : 'Select a week',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      if (viewType == 'weekly' &&
                          startDate.isNotEmpty &&
                          endDate.isNotEmpty)
                        Text(
                          '${formatDate(startDate)}\n'
                              'to ${formatDate(endDate)}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              IconButton(
                onPressed: isLoading ? null : () => changeDate(1),
                icon: const Icon(Icons.arrow_forward_ios),
              ),

              IconButton(
                onPressed: isLoading ? null : pickDate,
                icon: const Icon(Icons.calendar_month),
              ),
            ],
          ),

          const Divider(),

          // Task count
          Padding(
            padding: const EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Total Tasks: ${tasks.length}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Timetable contents
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : errorMessage != null
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                ),
              ),
            )
                : tasks.isEmpty
                ? const Center(
              child: Text(
                'No study tasks found for this period.',
                style: TextStyle(fontSize: 16),
              ),
            )
                : buildTaskList(),
          ),
        ],
      ),
    );
  }
}
