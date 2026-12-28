
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class StudyAnalytics extends StatefulWidget {
  const StudyAnalytics({super.key});

  @override
  State<StudyAnalytics> createState() => _StudyAnalyticsState();
}

class _StudyAnalyticsState extends State<StudyAnalytics> {

  bool isLoading = false;
  String? errorMessage;

  Map<String, dynamic> summary = {};

  List<dynamic> subjects = [];
  List<dynamic> completedList = [];
  List<dynamic> overdueList = [];
  List<dynamic> upcomingList = [];

  @override
  void initState() {
    super.initState();
    loadAnalytics();
  }

  // Get integer safely
  int getInt(dynamic value) {
    return int.tryParse(value.toString()) ?? 0;
  }

  // Get decimal safely
  double getDouble(dynamic value) {
    return double.tryParse(value.toString()) ?? 0;
  }

  // Load analytics from Django
  Future<void> loadAnalytics() async {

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
        Uri.parse(baseUrl + '/study_analytics'),
        body: {
          'uid': uid,
        },
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        if (!mounted) return;

        setState(() {

          summary = Map<String, dynamic>.from(
            data['summary'] ?? {},
          );

          subjects = data['subjects'] ?? [];
          completedList = data['completed_list'] ?? [];
          overdueList = data['overdue_list'] ?? [];
          upcomingList = data['upcoming_list'] ?? [];

        });

      } else {

        throw Exception(
          data['message'] ?? 'Unable to load analytics',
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

  // Statistics card
  Widget buildStatCard(
      String title,
      String value,
      IconData icon,
      Color color) {

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Icon(
              icon,
              color: color,
              size: 28,
            ),

            const SizedBox(height: 12),

            Text(
              value,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Subject progress
  Widget buildSubjectProgress(dynamic item) {

    double progress = getDouble(
      item['progress_percentage'],
    );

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

            Text(
              item['subject_name'].toString(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: (progress.clamp(0, 100)) / 100,
              minHeight: 9,
              backgroundColor: Colors.grey.shade300,
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  '${item['completed_tasks']} completed',
                  style: const TextStyle(
                    color: Colors.green,
                  ),
                ),

                Text(
                  '${item['pending_tasks']} pending',
                  style: const TextStyle(
                    color: Colors.orange,
                  ),
                ),

                Text(
                  '${progress.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Task history and task lists
  Widget buildTaskCard(dynamic item, Color color) {

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      child: ListTile(

        leading: Icon(
          Icons.menu_book,
          color: color,
        ),

        title: Text(
          item['task_name'].toString(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          'Subject: ${item['subject_name']}\n'
              'Due date: ${item['due_date']}',
        ),

        isThreeLine: true,
      ),
    );
  }

  // Section heading
  Widget sectionHeading(String title) {

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        15, 20, 15, 8,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    double percentage = getDouble(
      summary['progress_percentage'] ?? 0,
    );

    return Scaffold(

      appBar: AppBar(
        title: const Text('Study Analytics'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [

          IconButton(
            onPressed: isLoading ? null : loadAnalytics,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: isLoading

          ? const Center(
        child: CircularProgressIndicator(),
      )

          : errorMessage != null

          ? Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                errorMessage!,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: loadAnalytics,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      )

          : RefreshIndicator(
        onRefresh: loadAnalytics,
        child: ListView(
          padding: const EdgeInsets.only(
            top: 10,
            bottom: 25,
          ),
          children: [

            // Overall progress
            Card(
              margin: const EdgeInsets.all(12),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [

                    const Text(
                      'Overall Study Progress',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: 130,
                      height: 130,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [

                          CircularProgressIndicator(
                            value: percentage
                                .clamp(0, 100) /
                                100,
                            strokeWidth: 12,
                            backgroundColor:
                            Colors.grey.shade300,
                            color: Colors.blue,
                          ),

                          Center(
                            child: Text(
                              '${percentage.toStringAsFixed(1)}%',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Study Plans: ${summary['total_study_plans'] ?? 0}',
                    ),
                  ],
                ),
              ),
            ),

            // Statistics
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.4,
              children: [

                buildStatCard(
                  'Total Tasks',
                  '${summary['total_tasks'] ?? 0}',
                  Icons.task_alt,
                  Colors.blue,
                ),

                buildStatCard(
                  'Completed',
                  '${summary['completed_tasks'] ?? 0}',
                  Icons.check_circle,
                  Colors.green,
                ),

                buildStatCard(
                  'Pending',
                  '${summary['pending_tasks'] ?? 0}',
                  Icons.pending_actions,
                  Colors.orange,
                ),

                buildStatCard(
                  'Overdue',
                  '${summary['overdue_tasks'] ?? 0}',
                  Icons.warning,
                  Colors.red,
                ),
              ],
            ),

            // Subject progress
            sectionHeading('Subject-wise Progress'),

            if (subjects.isEmpty)
              const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  'No subjects available.',
                ),
              ),

            ...subjects.map(
                  (item) => buildSubjectProgress(item),
            ),

            // Overdue tasks
            sectionHeading('Overdue Tasks'),

            if (overdueList.isEmpty)
              const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  'No overdue tasks. Great work!',
                ),
              ),

            ...overdueList.map(
                  (item) => buildTaskCard(
                item,
                Colors.red,
              ),
            ),

            // Upcoming tasks
            sectionHeading('Upcoming Tasks'),

            if (upcomingList.isEmpty)
              const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  'No upcoming pending tasks.',
                ),
              ),

            ...upcomingList.map(
                  (item) => buildTaskCard(
                item,
                Colors.orange,
              ),
            ),

            // Completed tasks
            sectionHeading('Completed Tasks'),

            if (completedList.isEmpty)
              const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  'No completed tasks yet.',
                ),
              ),

            ...completedList.map(
                  (item) => buildTaskCard(
                item,
                Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
