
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

  @override
  void initState() {
    super.initState();
    planData = getStudyPlan();
  }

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
      throw Exception(decoded['message'] ?? 'Failed to load');
    }

    return Map<String, dynamic>.from(decoded);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text('My AI Study Plan'),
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
              child: Text('Error: ${snapshot.error}'),
            );
          }

          var data = snapshot.data!;

          var plan = data['plan'];

          List tasks = data['tasks'];

          var progress = data['progress'];

          return SingleChildScrollView(

            padding: EdgeInsets.all(15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          plan['plan_title'],
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 15),

                        Text('Subject: ${plan['subject']}'),

                        Text('Start Date: ${plan['start_date']}'),

                        Text('End Date: ${plan['end_date']}'),

                        Text('Study Hours: ${plan['study_hours']}'),

                        Text('Status: ${plan['status']}'),

                      ],
                    ),
                  ),
                ),

                SizedBox(height: 15),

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

                  SizedBox(height: 8),

                  LinearProgressIndicator(
                    value: (double.tryParse(
                        progress['progress_percentage'].toString()
                    ) ?? 0) / 100,
                  ),

                  SizedBox(height: 8),

                  Text(
                    '${progress['progress_percentage']}% Completed',
                  ),

                ],

                SizedBox(height: 20),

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

                ...tasks.map((task) {

                  return Card(

                    child: ListTile(

                      title: Text(task['task_name']),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          SizedBox(height: 5),

                          Text(task['description']),

                          SizedBox(height: 5),

                          Text('Due Date: ${task['due_date']}'),

                          Text('Priority: ${task['priority']}'),

                          Text('Status: ${task['status']}'),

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
