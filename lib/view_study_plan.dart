
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ViewStudyPlan extends StatefulWidget {
  final String planId;

  const ViewStudyPlan({
    super.key,
    required this.planId,
  });

  @override
  State<ViewStudyPlan> createState() => _ViewStudyPlanState();
}

class _ViewStudyPlanState extends State<ViewStudyPlan> {

  late Future<Map<String, dynamic>> planData;

  Set<String> updatingTaskIds = {};

  @override
  void initState() {
    super.initState();
    planData = getStudyPlan();
  }

  // VIEW STUDY PLAN
  Future<Map<String, dynamic>> getStudyPlan() async {

    SharedPreferences sh = await SharedPreferences.getInstance();

    var response = await http.post(
      Uri.parse('${sh.getString('ip')}/view_study_plan'),
      body: {
        'uid': sh.getString('uid').toString(),
        'plan_id': widget.planId,
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to load study plan');
    }

    var decoded = jsonDecode(response.body);

    if (decoded['status'] != 'ok') {
      throw Exception(
          decoded['message'] ?? 'Failed to load study plan'
      );
    }

    return Map<String, dynamic>.from(decoded);
  }


  // COMPLETE TASK
  Future<void> completeTask(String taskId) async {

    setState(() {
      updatingTaskIds.add(taskId);
    });

    try {

      SharedPreferences sh = await SharedPreferences.getInstance();

      var response = await http.post(
        Uri.parse('${sh.getString('ip')}/update_task_status'),
        body: {
          'uid': sh.getString('uid').toString(),
          'task_id': taskId,
        },
      );

      var decoded = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          decoded['status'] == 'ok') {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Task completed successfully'),
          ),
        );

        // Reload plan and updated progress
        setState(() {
          planData = getStudyPlan();
        });

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                decoded['message'] ?? 'Failed to complete task'
            ),
          ),
        );

      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          updatingTaskIds.remove(taskId);
        });
      }
    }
  }


  // REFRESH STUDY PLAN
  void refreshPlan() {

    setState(() {
      planData = getStudyPlan();
    });

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text('My AI Study Plan'),

        actions: [

          IconButton(
            onPressed: refreshPlan,
            icon: Icon(Icons.refresh),
          ),

        ],
      ),

      body: FutureBuilder<Map<String, dynamic>>(

        future: planData,

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {

            return Center(
              child: CircularProgressIndicator(),
            );

          }

          if (snapshot.hasError) {

            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    'Unable to load study plan',
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: refreshPlan,
                    child: Text('Retry'),
                  ),

                ],
              ),
            );

          }

          if (snapshot.data == null) {
            return Center(
              child: Text('No study plan found'),
            );
          }

          var data = snapshot.data!;

          var plan = Map<String, dynamic>.from(
              data['plan'] as Map
          );

          List tasks = data['tasks'] ?? [];

          var progress = data['progress'] == null
              ? null
              : Map<String, dynamic>.from(
              data['progress'] as Map
          );

          double percentage = progress == null
              ? 0
              : double.tryParse(
              progress['progress_percentage'].toString()
          ) ?? 0;

          double progressValue =
          (percentage / 100).clamp(0.0, 1.0).toDouble();


          return SingleChildScrollView(

            padding: EdgeInsets.all(15),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // STUDY PLAN DETAILS
                Card(
                  elevation: 3,

                  child: Padding(
                    padding: EdgeInsets.all(16),

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          plan['plan_title'].toString(),

                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Subject: ${plan['subject']}',
                        ),

                        Text(
                          'Start Date: ${plan['start_date']}',
                        ),

                        Text(
                          'End Date: ${plan['end_date']}',
                        ),

                        Text(
                          'Study Hours: ${plan['study_hours']}',
                        ),

                        Text(
                          'Status: ${plan['status']}',
                        ),

                      ],
                    ),
                  ),
                ),


                SizedBox(height: 20),


                // STUDY PROGRESS
                Text(
                  'Study Progress',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                if (progress != null) ...[

                  Text(
                    'Completed: ${progress['completed_task']} / ${progress['total_task']}',
                  ),

                  SizedBox(height: 10),

                  LinearProgressIndicator(
                    value: progressValue,
                    minHeight: 10,
                  ),

                  SizedBox(height: 8),

                  Text(
                    '${percentage}% Completed',
                  ),

                ] else ...[

                  Text('Progress not available'),

                ],


                SizedBox(height: 25),


                // AI GENERATED TASKS
                Text(
                  'AI Generated Tasks',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),


                if (tasks.isEmpty)

                  Text('No tasks available'),


                ...tasks.map((item) {

                  var task = Map<String, dynamic>.from(
                      item as Map
                  );

                  String taskId = task['id'].toString();

                  bool isCompleted =
                      task['status'].toString().toLowerCase() ==
                          'completed';

                  bool isUpdating =
                  updatingTaskIds.contains(taskId);


                  return Card(

                    elevation: 3,

                    margin: EdgeInsets.only(bottom: 12),

                    child: Padding(

                      padding: EdgeInsets.all(12),

                      child: Column(

                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text(
                            task['task_name'].toString(),

                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            task['description'].toString(),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Due Date: ${task['due_date']}',
                          ),

                          Text(
                            'Priority: ${task['priority']}',
                          ),

                          Text(
                            'Status: ${task['status']}',
                          ),

                          SizedBox(height: 10),


                          // COMPLETE BUTTON
                          Align(
                            alignment: Alignment.centerRight,

                            child: ElevatedButton(

                              onPressed:
                              (isCompleted || isUpdating)
                                  ? null
                                  : () {
                                completeTask(taskId);
                              },

                              child: isUpdating

                                  ? SizedBox(
                                height: 18,
                                width: 18,

                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )

                                  : Text(
                                isCompleted
                                    ? 'Completed'
                                    : 'Complete',
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                  );

                }).toList(),

              ],
            ),
          );

        },
      ),
    );
  }
}
