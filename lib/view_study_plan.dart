// // //
// // // import 'dart:convert';
// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:http/http.dart' as http;
// // // import 'package:shared_preferences/shared_preferences.dart';
// // //
// // // class ViewStudyPlan extends StatefulWidget {
// // //   final String planId;
// // //
// // //   const ViewStudyPlan({
// // //     super.key,
// // //     required this.planId,
// // //   });
// // //
// // //   @override
// // //   State<ViewStudyPlan> createState() => _ViewStudyPlanState();
// // // }
// // //
// // // class _ViewStudyPlanState extends State<ViewStudyPlan> {
// // //
// // //   late Future<Map<String, dynamic>> planData;
// // //
// // //   Set<String> updatingTaskIds = {};
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     planData = getStudyPlan();
// // //   }
// // //
// // //   // VIEW STUDY PLAN
// // //   Future<Map<String, dynamic>> getStudyPlan() async {
// // //
// // //     SharedPreferences sh = await SharedPreferences.getInstance();
// // //
// // //     var response = await http.post(
// // //       Uri.parse('${sh.getString('ip')}/view_study_plan'),
// // //       body: {
// // //         'uid': sh.getString('uid').toString(),
// // //         'plan_id': widget.planId,
// // //       },
// // //     );
// // //
// // //     if (response.statusCode != 200) {
// // //       throw Exception('Unable to load study plan');
// // //     }
// // //
// // //     var decoded = jsonDecode(response.body);
// // //
// // //     if (decoded['status'] != 'ok') {
// // //       throw Exception(
// // //           decoded['message'] ?? 'Failed to load study plan'
// // //       );
// // //     }
// // //
// // //     return Map<String, dynamic>.from(decoded);
// // //   }
// // //
// // //
// // //   // COMPLETE TASK
// // //   Future<void> completeTask(String taskId) async {
// // //
// // //     setState(() {
// // //       updatingTaskIds.add(taskId);
// // //     });
// // //
// // //     try {
// // //
// // //       SharedPreferences sh = await SharedPreferences.getInstance();
// // //
// // //       var response = await http.post(
// // //         Uri.parse('${sh.getString('ip')}/update_task_status'),
// // //         body: {
// // //           'uid': sh.getString('uid').toString(),
// // //           'task_id': taskId,
// // //         },
// // //       );
// // //
// // //       var decoded = jsonDecode(response.body);
// // //
// // //       if (response.statusCode == 200 &&
// // //           decoded['status'] == 'ok') {
// // //
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           SnackBar(
// // //             content: Text('Task completed successfully'),
// // //           ),
// // //         );
// // //
// // //         // Reload plan and updated progress
// // //         setState(() {
// // //           planData = getStudyPlan();
// // //         });
// // //
// // //       } else {
// // //
// // //         ScaffoldMessenger.of(context).showSnackBar(
// // //           SnackBar(
// // //             content: Text(
// // //                 decoded['message'] ?? 'Failed to complete task'
// // //             ),
// // //           ),
// // //         );
// // //
// // //       }
// // //
// // //     } catch (e) {
// // //
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(
// // //           content: Text('Error: $e'),
// // //         ),
// // //       );
// // //
// // //     } finally {
// // //
// // //       if (mounted) {
// // //         setState(() {
// // //           updatingTaskIds.remove(taskId);
// // //         });
// // //       }
// // //     }
// // //   }
// // //
// // //
// // //   // REFRESH STUDY PLAN
// // //   void refreshPlan() {
// // //
// // //     setState(() {
// // //       planData = getStudyPlan();
// // //     });
// // //
// // //   }
// // //
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //
// // //     return Scaffold(
// // //
// // //       appBar: AppBar(
// // //         title: Text('My AI Study Plan'),
// // //
// // //         actions: [
// // //
// // //           IconButton(
// // //             onPressed: refreshPlan,
// // //             icon: Icon(Icons.refresh),
// // //           ),
// // //
// // //         ],
// // //       ),
// // //
// // //       body: FutureBuilder<Map<String, dynamic>>(
// // //
// // //         future: planData,
// // //
// // //         builder: (context, snapshot) {
// // //
// // //           if (snapshot.connectionState == ConnectionState.waiting) {
// // //
// // //             return Center(
// // //               child: CircularProgressIndicator(),
// // //             );
// // //
// // //           }
// // //
// // //           if (snapshot.hasError) {
// // //
// // //             return Center(
// // //               child: Column(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 children: [
// // //
// // //                   Text(
// // //                     'Unable to load study plan',
// // //                     style: TextStyle(fontSize: 18),
// // //                   ),
// // //
// // //                   SizedBox(height: 10),
// // //
// // //                   ElevatedButton(
// // //                     onPressed: refreshPlan,
// // //                     child: Text('Retry'),
// // //                   ),
// // //
// // //                 ],
// // //               ),
// // //             );
// // //
// // //           }
// // //
// // //           if (snapshot.data == null) {
// // //             return Center(
// // //               child: Text('No study plan found'),
// // //             );
// // //           }
// // //
// // //           var data = snapshot.data!;
// // //
// // //           var plan = Map<String, dynamic>.from(
// // //               data['plan'] as Map
// // //           );
// // //
// // //           List tasks = data['tasks'] ?? [];
// // //
// // //           var progress = data['progress'] == null
// // //               ? null
// // //               : Map<String, dynamic>.from(
// // //               data['progress'] as Map
// // //           );
// // //
// // //           double percentage = progress == null
// // //               ? 0
// // //               : double.tryParse(
// // //               progress['progress_percentage'].toString()
// // //           ) ?? 0;
// // //
// // //           double progressValue =
// // //           (percentage / 100).clamp(0.0, 1.0).toDouble();
// // //
// // //
// // //           return SingleChildScrollView(
// // //
// // //             padding: EdgeInsets.all(15),
// // //
// // //             child: Column(
// // //
// // //               crossAxisAlignment: CrossAxisAlignment.start,
// // //
// // //               children: [
// // //
// // //                 // STUDY PLAN DETAILS
// // //                 Card(
// // //                   elevation: 3,
// // //
// // //                   child: Padding(
// // //                     padding: EdgeInsets.all(16),
// // //
// // //                     child: Column(
// // //
// // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // //
// // //                       children: [
// // //
// // //                         Text(
// // //                           plan['plan_title'].toString(),
// // //
// // //                           style: TextStyle(
// // //                             fontSize: 22,
// // //                             fontWeight: FontWeight.bold,
// // //                           ),
// // //                         ),
// // //
// // //                         SizedBox(height: 15),
// // //
// // //                         Text(
// // //                           'Subject: ${plan['subject']}',
// // //                         ),
// // //
// // //                         Text(
// // //                           'Start Date: ${plan['start_date']}',
// // //                         ),
// // //
// // //                         Text(
// // //                           'End Date: ${plan['end_date']}',
// // //                         ),
// // //
// // //                         Text(
// // //                           'Study Hours: ${plan['study_hours']}',
// // //                         ),
// // //
// // //                         Text(
// // //                           'Status: ${plan['status']}',
// // //                         ),
// // //
// // //                       ],
// // //                     ),
// // //                   ),
// // //                 ),
// // //
// // //
// // //                 SizedBox(height: 20),
// // //
// // //
// // //                 // STUDY PROGRESS
// // //                 Text(
// // //                   'Study Progress',
// // //
// // //                   style: TextStyle(
// // //                     fontSize: 20,
// // //                     fontWeight: FontWeight.bold,
// // //                   ),
// // //                 ),
// // //
// // //                 SizedBox(height: 10),
// // //
// // //                 if (progress != null) ...[
// // //
// // //                   Text(
// // //                     'Completed: ${progress['completed_task']} / ${progress['total_task']}',
// // //                   ),
// // //
// // //                   SizedBox(height: 10),
// // //
// // //                   LinearProgressIndicator(
// // //                     value: progressValue,
// // //                     minHeight: 10,
// // //                   ),
// // //
// // //                   SizedBox(height: 8),
// // //
// // //                   Text(
// // //                     '${percentage}% Completed',
// // //                   ),
// // //
// // //                 ] else ...[
// // //
// // //                   Text('Progress not available'),
// // //
// // //                 ],
// // //
// // //
// // //                 SizedBox(height: 25),
// // //
// // //
// // //                 // AI GENERATED TASKS
// // //                 Text(
// // //                   'AI Generated Tasks',
// // //
// // //                   style: TextStyle(
// // //                     fontSize: 20,
// // //                     fontWeight: FontWeight.bold,
// // //                   ),
// // //                 ),
// // //
// // //                 SizedBox(height: 10),
// // //
// // //
// // //                 if (tasks.isEmpty)
// // //
// // //                   Text('No tasks available'),
// // //
// // //
// // //                 ...tasks.map((item) {
// // //
// // //                   var task = Map<String, dynamic>.from(
// // //                       item as Map
// // //                   );
// // //
// // //                   String taskId = task['id'].toString();
// // //
// // //                   bool isCompleted =
// // //                       task['status'].toString().toLowerCase() ==
// // //                           'completed';
// // //
// // //                   bool isUpdating =
// // //                   updatingTaskIds.contains(taskId);
// // //
// // //
// // //                   return Card(
// // //
// // //                     elevation: 3,
// // //
// // //                     margin: EdgeInsets.only(bottom: 12),
// // //
// // //                     child: Padding(
// // //
// // //                       padding: EdgeInsets.all(12),
// // //
// // //                       child: Column(
// // //
// // //                         crossAxisAlignment: CrossAxisAlignment.start,
// // //
// // //                         children: [
// // //
// // //                           Text(
// // //                             task['task_name'].toString(),
// // //
// // //                             style: TextStyle(
// // //                               fontSize: 17,
// // //                               fontWeight: FontWeight.bold,
// // //                             ),
// // //                           ),
// // //
// // //                           SizedBox(height: 8),
// // //
// // //                           Text(
// // //                             task['description'].toString(),
// // //                           ),
// // //
// // //                           SizedBox(height: 8),
// // //
// // //                           Text(
// // //                             'Due Date: ${task['due_date']}',
// // //                           ),
// // //
// // //                           Text(
// // //                             'Priority: ${task['priority']}',
// // //                           ),
// // //
// // //                           Text(
// // //                             'Status: ${task['status']}',
// // //                           ),
// // //
// // //                           SizedBox(height: 10),
// // //
// // //
// // //                           // COMPLETE BUTTON
// // //                           Align(
// // //                             alignment: Alignment.centerRight,
// // //
// // //                             child: ElevatedButton(
// // //
// // //                               onPressed:
// // //                               (isCompleted || isUpdating)
// // //                                   ? null
// // //                                   : () {
// // //                                 completeTask(taskId);
// // //                               },
// // //
// // //                               child: isUpdating
// // //
// // //                                   ? SizedBox(
// // //                                 height: 18,
// // //                                 width: 18,
// // //
// // //                                 child: CircularProgressIndicator(
// // //                                   strokeWidth: 2,
// // //                                 ),
// // //                               )
// // //
// // //                                   : Text(
// // //                                 isCompleted
// // //                                     ? 'Completed'
// // //                                     : 'Complete',
// // //                               ),
// // //                             ),
// // //                           ),
// // //
// // //                         ],
// // //                       ),
// // //                     ),
// // //                   );
// // //
// // //                 }).toList(),
// // //
// // //               ],
// // //             ),
// // //           );
// // //
// // //         },
// // //       ),
// // //     );
// // //   }
// // // }
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// //
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // class ViewStudyPlan extends StatefulWidget {
// //   final String planId;
// //
// //   const ViewStudyPlan({
// //     super.key,
// //     required this.planId,
// //   });
// //
// //   @override
// //   State<ViewStudyPlan> createState() => _ViewStudyPlanState();
// // }
// //
// // class _ViewStudyPlanState extends State<ViewStudyPlan> {
// //
// //   late Future<Map<String, dynamic>> planData;
// //
// //   Set<String> updatingTaskIds = {};
// //
// //   bool isGenerating = false;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     planData = getStudyPlan();
// //   }
// //
// //   // Load study plan
// //   Future<Map<String, dynamic>> getStudyPlan() async {
// //
// //     SharedPreferences sh =
// //     await SharedPreferences.getInstance();
// //
// //     String baseUrl = sh.getString('ip') ?? '';
// //     String uid = sh.getString('uid') ?? '';
// //
// //     if (baseUrl.isEmpty || uid.isEmpty) {
// //       throw Exception('Student ID or server IP not found');
// //     }
// //
// //     var response = await http.post(
// //       Uri.parse('$baseUrl/view_study_plan'),
// //       body: {
// //         'uid': uid,
// //         'plan_id': widget.planId,
// //       },
// //     );
// //
// //     if (response.statusCode != 200) {
// //       throw Exception('Unable to load study plan');
// //     }
// //
// //     var decoded = jsonDecode(response.body);
// //
// //     if (decoded['status'] != 'ok') {
// //       throw Exception(
// //         decoded['message'] ?? 'Failed to load study plan',
// //       );
// //     }
// //
// //     return Map<String, dynamic>.from(decoded);
// //   }
// //
// //   // Generate automatic timetable
// //   Future<void> generateAutomaticTimetable() async {
// //
// //     if (isGenerating) return;
// //
// //     setState(() {
// //       isGenerating = true;
// //     });
// //
// //     try {
// //
// //       SharedPreferences sh =
// //       await SharedPreferences.getInstance();
// //
// //       String baseUrl = sh.getString('ip') ?? '';
// //       String uid = sh.getString('uid') ?? '';
// //
// //       if (baseUrl.isEmpty || uid.isEmpty) {
// //         throw Exception('Student ID or server IP not found');
// //       }
// //
// //       var response = await http.post(
// //         Uri.parse('$baseUrl/generate_automatic_timetable'),
// //         body: {
// //           'uid': uid,
// //           'plan_id': widget.planId,
// //         },
// //       ).timeout(const Duration(seconds: 60));
// //
// //       var decoded = jsonDecode(response.body);
// //
// //       if (response.statusCode == 200 &&
// //           decoded['status'] == 'ok') {
// //
// //         int scheduledCount =
// //             int.tryParse(
// //               decoded['scheduled_count'].toString(),
// //             ) ?? 0;
// //
// //         int unscheduledCount =
// //             int.tryParse(
// //               decoded['unscheduled_count'].toString(),
// //             ) ?? 0;
// //
// //         List<dynamic> unscheduledTasks =
// //             decoded['unscheduled_tasks'] ?? [];
// //
// //         // Reload plan to display generated times
// //         if (mounted) {
// //           setState(() {
// //             planData = getStudyPlan();
// //           });
// //         }
// //
// //         if (!mounted) return;
// //
// //         String details = '';
// //
// //         for (var item in unscheduledTasks) {
// //           details +=
// //           '\n\n${item['task_name']}\nReason: ${item['reason']}';
// //         }
// //
// //         await showDialog(
// //           context: context,
// //           builder: (dialogContext) {
// //
// //             return AlertDialog(
// //               title: const Text(
// //                 'Timetable Generation Result',
// //               ),
// //
// //               content: SingleChildScrollView(
// //                 child: Text(
// //                   'Successfully scheduled: $scheduledCount tasks\n\n'
// //                       'Unable to schedule: $unscheduledCount tasks'
// //                       '$details',
// //                 ),
// //               ),
// //
// //               actions: [
// //                 TextButton(
// //                   onPressed: () {
// //                     Navigator.pop(dialogContext);
// //                   },
// //                   child: const Text('OK'),
// //                 ),
// //               ],
// //             );
// //           },
// //         );
// //
// //       } else {
// //
// //         throw Exception(
// //           decoded['message'] ??
// //               'Unable to generate automatic timetable',
// //         );
// //       }
// //
// //     } catch (e) {
// //
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text(
// //               'Error: ${e.toString().replaceFirst('Exception: ', '')}',
// //             ),
// //           ),
// //         );
// //       }
// //
// //     } finally {
// //
// //       if (mounted) {
// //         setState(() {
// //           isGenerating = false;
// //         });
// //       }
// //     }
// //   }
// //
// //   // Complete task
// //   Future<void> completeTask(String taskId) async {
// //
// //     setState(() {
// //       updatingTaskIds.add(taskId);
// //     });
// //
// //     try {
// //
// //       SharedPreferences sh =
// //       await SharedPreferences.getInstance();
// //
// //       var response = await http.post(
// //         Uri.parse(
// //           '${sh.getString('ip')}/update_task_status',
// //         ),
// //         body: {
// //           'uid': sh.getString('uid').toString(),
// //           'task_id': taskId,
// //         },
// //       );
// //
// //       var decoded = jsonDecode(response.body);
// //
// //       if (response.statusCode == 200 &&
// //           decoded['status'] == 'ok') {
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(
// //             content: Text('Task completed successfully'),
// //           ),
// //         );
// //
// //         refreshPlan();
// //
// //       } else {
// //
// //         throw Exception(
// //           decoded['message'] ?? 'Failed to complete task',
// //         );
// //       }
// //
// //     } catch (e) {
// //
// //       if (mounted) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text('Error: $e'),
// //           ),
// //         );
// //       }
// //
// //     } finally {
// //
// //       if (mounted) {
// //         setState(() {
// //           updatingTaskIds.remove(taskId);
// //         });
// //       }
// //     }
// //   }
// //
// //   // Refresh study plan
// //   void refreshPlan() {
// //
// //     setState(() {
// //       planData = getStudyPlan();
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //
// //       appBar: AppBar(
// //         title: const Text('My AI Study Plan'),
// //         actions: [
// //
// //           IconButton(
// //             onPressed: refreshPlan,
// //             icon: const Icon(Icons.refresh),
// //           ),
// //         ],
// //       ),
// //
// //       body: FutureBuilder<Map<String, dynamic>>(
// //         future: planData,
// //
// //         builder: (context, snapshot) {
// //
// //           if (snapshot.connectionState ==
// //               ConnectionState.waiting) {
// //
// //             return const Center(
// //               child: CircularProgressIndicator(),
// //             );
// //           }
// //
// //           if (snapshot.hasError) {
// //
// //             return Center(
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //
// //                   const Text(
// //                     'Unable to load study plan',
// //                     style: TextStyle(fontSize: 18),
// //                   ),
// //
// //                   const SizedBox(height: 10),
// //
// //                   ElevatedButton(
// //                     onPressed: refreshPlan,
// //                     child: const Text('Retry'),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }
// //
// //           if (snapshot.data == null) {
// //             return const Center(
// //               child: Text('No study plan found'),
// //             );
// //           }
// //
// //           var data = snapshot.data!;
// //
// //           var plan = Map<String, dynamic>.from(
// //             data['plan'] as Map,
// //           );
// //
// //           List tasks = data['tasks'] ?? [];
// //
// //           var progress = data['progress'] == null
// //               ? null
// //               : Map<String, dynamic>.from(
// //             data['progress'] as Map,
// //           );
// //
// //           double percentage = progress == null
// //               ? 0
// //               : double.tryParse(
// //             progress['progress_percentage'].toString(),
// //           ) ?? 0;
// //
// //           double progressValue =
// //           (percentage / 100).clamp(0.0, 1.0).toDouble();
// //
// //           return SingleChildScrollView(
// //
// //             padding: const EdgeInsets.all(15),
// //
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //
// //                 // Study plan details
// //                 Card(
// //                   elevation: 3,
// //
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(16),
// //
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //
// //                         Text(
// //                           plan['plan_title'].toString(),
// //                           style: const TextStyle(
// //                             fontSize: 22,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //
// //                         const SizedBox(height: 15),
// //
// //                         Text('Subject: ${plan['subject']}'),
// //
// //                         Text('Start Date: ${plan['start_date']}'),
// //
// //                         Text('End Date: ${plan['end_date']}'),
// //
// //                         Text('Study Hours: ${plan['study_hours']}'),
// //
// //                         Text('Status: ${plan['status']}'),
// //
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 15),
// //
// //                 // Automatic timetable button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton.icon(
// //
// //                     onPressed: isGenerating
// //                         ? null
// //                         : generateAutomaticTimetable,
// //
// //                     icon: isGenerating
// //                         ? const SizedBox(
// //                       height: 18,
// //                       width: 18,
// //                       child: CircularProgressIndicator(
// //                         strokeWidth: 2,
// //                         color: Colors.white,
// //                       ),
// //                     )
// //                         : const Icon(Icons.calendar_month),
// //
// //                     label: Text(
// //                       isGenerating
// //                           ? 'Generating Timetable...'
// //                           : 'Generate Automatic Timetable',
// //                     ),
// //
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.blue,
// //                       foregroundColor: Colors.white,
// //                       padding: const EdgeInsets.all(15),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 8),
// //
// //                 const Text(
// //                   'This will arrange pending tasks using your saved study availability. '
// //                       'Existing scheduled sessions will be preserved.',
// //                   style: TextStyle(
// //                     color: Colors.grey,
// //                     fontSize: 12,
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 25),
// //
// //                 // Study progress
// //                 const Text(
// //                   'Study Progress',
// //                   style: TextStyle(
// //                     fontSize: 20,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 10),
// //
// //                 if (progress != null) ...[
// //
// //                   Text(
// //                     'Completed: ${progress['completed_task']} / ${progress['total_task']}',
// //                   ),
// //
// //                   const SizedBox(height: 10),
// //
// //                   LinearProgressIndicator(
// //                     value: progressValue,
// //                     minHeight: 10,
// //                   ),
// //
// //                   const SizedBox(height: 8),
// //
// //                   Text('$percentage% Completed'),
// //
// //                 ] else ...[
// //
// //                   const Text('Progress not available'),
// //
// //                 ],
// //
// //                 const SizedBox(height: 25),
// //
// //                 // AI generated tasks
// //                 const Text(
// //                   'AI Generated Tasks',
// //                   style: TextStyle(
// //                     fontSize: 20,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //
// //                 const SizedBox(height: 10),
// //
// //                 if (tasks.isEmpty)
// //                   const Text('No tasks available'),
// //
// //                 ...tasks.map((item) {
// //
// //                   var task = Map<String, dynamic>.from(
// //                     item as Map,
// //                   );
// //
// //                   String taskId = task['id'].toString();
// //
// //                   bool isCompleted =
// //                       task['status'].toString().toLowerCase() ==
// //                           'completed';
// //
// //                   bool isUpdating =
// //                   updatingTaskIds.contains(taskId);
// //
// //                   String startTime =
// //                   (task['start_time'] ?? '').toString();
// //
// //                   String endTime =
// //                   (task['end_time'] ?? '').toString();
// //
// //                   String studyTime =
// //                   startTime.isNotEmpty && endTime.isNotEmpty
// //                       ? '$startTime - $endTime'
// //                       : 'Not scheduled';
// //
// //                   return Card(
// //                     elevation: 3,
// //                     margin: const EdgeInsets.only(bottom: 12),
// //
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(12),
// //
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //
// //                           Text(
// //                             task['task_name'].toString(),
// //                             style: const TextStyle(
// //                               fontSize: 17,
// //                               fontWeight: FontWeight.bold,
// //                             ),
// //                           ),
// //
// //                           const SizedBox(height: 8),
// //
// //                           Text(
// //                             task['description'].toString(),
// //                           ),
// //
// //                           const SizedBox(height: 8),
// //
// //                           Text('Due Date: ${task['due_date']}'),
// //
// //                           Text('Study Time: $studyTime'),
// //
// //                           Text('Priority: ${task['priority']}'),
// //
// //                           Text('Status: ${task['status']}'),
// //
// //                           const SizedBox(height: 10),
// //
// //                           Align(
// //                             alignment: Alignment.centerRight,
// //
// //                             child: ElevatedButton(
// //
// //                               onPressed:
// //                               (isCompleted || isUpdating)
// //                                   ? null
// //                                   : () => completeTask(taskId),
// //
// //                               child: isUpdating
// //
// //                                   ? const SizedBox(
// //                                 height: 18,
// //                                 width: 18,
// //                                 child: CircularProgressIndicator(
// //                                   strokeWidth: 2,
// //                                 ),
// //                               )
// //
// //                                   : Text(
// //                                 isCompleted
// //                                     ? 'Completed'
// //                                     : 'Complete',
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 }).toList(),
// //
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
//
//
//
//
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ViewStudyPlan extends StatefulWidget {
//   final String planId;
//
//   const ViewStudyPlan({
//     super.key,
//     required this.planId,
//   });
//
//   @override
//   State<ViewStudyPlan> createState() => _ViewStudyPlanState();
// }
//
// class _ViewStudyPlanState extends State<ViewStudyPlan> {
//   late Future<Map<String, dynamic>> planData;
//
//   Set<String> updatingTaskIds = {};
//   bool isGenerating = false;
//
//   static const Color _primary = Color(0xFF5B4BFF);
//   static const Color _primaryDark = Color(0xFF3D2FD9);
//   static const Color _bg = Color(0xFFF7F8FC);
//   static const Color _textDark = Color(0xFF1A1A2E);
//   static const Color _textGrey = Color(0xFF8A8AA3);
//   static const Color _border = Color(0xFFF0F0F8);
//   static const Color _accent = Color(0xFF2EC4B6);
//   static const Color _amber = Color(0xFFFFB020);
//
//   @override
//   void initState() {
//     super.initState();
//     planData = getStudyPlan();
//   }
//
//   Future<Map<String, dynamic>> getStudyPlan() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//
//     String baseUrl = sh.getString('ip') ?? '';
//     String uid = sh.getString('uid') ?? '';
//
//     if (baseUrl.isEmpty || uid.isEmpty) {
//       throw Exception('Student ID or server IP not found');
//     }
//
//     var response = await http.post(
//       Uri.parse('$baseUrl/view_study_plan'),
//       body: {
//         'uid': uid,
//         'plan_id': widget.planId,
//       },
//     );
//
//     if (response.statusCode != 200) {
//       throw Exception('Unable to load study plan');
//     }
//
//     var decoded = jsonDecode(response.body);
//
//     if (decoded['status'] != 'ok') {
//       throw Exception(decoded['message'] ?? 'Failed to load study plan');
//     }
//
//     return Map<String, dynamic>.from(decoded);
//   }
//
//   Future<void> generateAutomaticTimetable() async {
//     if (isGenerating) return;
//
//     setState(() => isGenerating = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//
//       String baseUrl = sh.getString('ip') ?? '';
//       String uid = sh.getString('uid') ?? '';
//
//       if (baseUrl.isEmpty || uid.isEmpty) {
//         throw Exception('Student ID or server IP not found');
//       }
//
//       var response = await http.post(
//         Uri.parse('$baseUrl/generate_automatic_timetable'),
//         body: {
//           'uid': uid,
//           'plan_id': widget.planId,
//         },
//       ).timeout(const Duration(seconds: 60));
//
//       var decoded = jsonDecode(response.body);
//
//       if (response.statusCode == 200 && decoded['status'] == 'ok') {
//         int scheduledCount =
//             int.tryParse(decoded['scheduled_count'].toString()) ?? 0;
//         int unscheduledCount =
//             int.tryParse(decoded['unscheduled_count'].toString()) ?? 0;
//         List<dynamic> unscheduledTasks = decoded['unscheduled_tasks'] ?? [];
//
//         if (mounted) {
//           setState(() {
//             planData = getStudyPlan();
//           });
//         }
//
//         if (!mounted) return;
//
//         String details = '';
//         for (var item in unscheduledTasks) {
//           details += '\n\n${item['task_name']}\nReason: ${item['reason']}';
//         }
//
//         await showDialog(
//           context: context,
//           builder: (dialogContext) {
//             return AlertDialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               title: const Text('Timetable Generation Result'),
//               content: SingleChildScrollView(
//                 child: Text(
//                   'Successfully scheduled: $scheduledCount tasks\n\n'
//                       'Unable to schedule: $unscheduledCount tasks'
//                       '$details',
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(dialogContext),
//                   child: const Text('OK'),
//                 ),
//               ],
//             );
//           },
//         );
//       } else {
//         throw Exception(
//           decoded['message'] ?? 'Unable to generate automatic timetable',
//         );
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Error: ${e.toString().replaceFirst('Exception: ', '')}',
//             ),
//           ),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => isGenerating = false);
//     }
//   }
//
//   Future<void> completeTask(String taskId) async {
//     setState(() => updatingTaskIds.add(taskId));
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//
//       var response = await http.post(
//         Uri.parse('${sh.getString('ip')}/update_task_status'),
//         body: {
//           'uid': sh.getString('uid').toString(),
//           'task_id': taskId,
//         },
//       );
//
//       var decoded = jsonDecode(response.body);
//
//       if (response.statusCode == 200 && decoded['status'] == 'ok') {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             backgroundColor: Colors.green,
//             content: Text('Task completed successfully'),
//           ),
//         );
//         refreshPlan();
//       } else {
//         throw Exception(decoded['message'] ?? 'Failed to complete task');
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e')),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => updatingTaskIds.remove(taskId));
//     }
//   }
//
//   void refreshPlan() {
//     setState(() {
//       planData = getStudyPlan();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _bg,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: _textDark,
//         centerTitle: true,
//         title: const Text(
//           'My AI Study Plan',
//           style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
//         ),
//         actions: [
//           IconButton(
//             onPressed: refreshPlan,
//             icon: const Icon(Icons.refresh_rounded),
//           ),
//         ],
//       ),
//       body: FutureBuilder<Map<String, dynamic>>(
//         future: planData,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (snapshot.hasError) {
//             return Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Icon(Icons.error_outline_rounded,
//                       size: 48, color: Colors.redAccent),
//                   const SizedBox(height: 12),
//                   const Text(
//                     'Unable to load study plan',
//                     style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 12),
//                   ElevatedButton(
//                     onPressed: refreshPlan,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: _primary,
//                       foregroundColor: Colors.white,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             );
//           }
//
//           if (snapshot.data == null) {
//             return const Center(child: Text('No study plan found'));
//           }
//
//           var data = snapshot.data!;
//           var plan = Map<String, dynamic>.from(data['plan'] as Map);
//           List tasks = data['tasks'] ?? [];
//           var progress = data['progress'] == null
//               ? null
//               : Map<String, dynamic>.from(data['progress'] as Map);
//
//           double percentage = progress == null
//               ? 0
//               : double.tryParse(progress['progress_percentage'].toString()) ?? 0;
//
//           double progressValue = (percentage / 100).clamp(0.0, 1.0).toDouble();
//
//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Plan details card
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [_primary, _primaryDark],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: _primary.withOpacity(0.30),
//                         blurRadius: 20,
//                         offset: const Offset(0, 10),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 10, vertical: 5),
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.22),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               plan['status'].toString().toUpperCase(),
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 10.5,
//                                 fontWeight: FontWeight.w800,
//                                 letterSpacing: 0.6,
//                               ),
//                             ),
//                           ),
//                           const Spacer(),
//                           const Icon(Icons.auto_awesome_rounded,
//                               color: Colors.white, size: 22),
//                         ],
//                       ),
//                       const SizedBox(height: 14),
//                       Text(
//                         plan['plan_title'].toString(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 22,
//                           fontWeight: FontWeight.w800,
//                           letterSpacing: -0.4,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         'Subject: ${plan['subject']}',
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.9),
//                           fontSize: 13.5,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       Row(
//                         children: [
//                           _planMeta(Icons.calendar_today_rounded,
//                               'Start', plan['start_date'].toString()),
//                           const SizedBox(width: 16),
//                           _planMeta(Icons.event_rounded, 'End',
//                               plan['end_date'].toString()),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//                       Row(
//                         children: [
//                           _planMeta(Icons.timer_rounded, 'Hours',
//                               plan['study_hours'].toString()),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 // Generate timetable button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 52,
//                   child: ElevatedButton.icon(
//                     onPressed:
//                     isGenerating ? null : generateAutomaticTimetable,
//                     icon: isGenerating
//                         ? const SizedBox(
//                       height: 18,
//                       width: 18,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     )
//                         : const Icon(Icons.calendar_month_rounded),
//                     label: Text(
//                       isGenerating
//                           ? 'Generating Timetable...'
//                           : 'Generate Automatic Timetable',
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: _primary,
//                       foregroundColor: Colors.white,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const Text(
//                   'This will arrange pending tasks using your saved study availability. Existing scheduled sessions will be preserved.',
//                   style: TextStyle(color: _textGrey, fontSize: 12, height: 1.35),
//                 ),
//
//                 const SizedBox(height: 22),
//
//                 // Progress card
//                 Container(
//                   padding: const EdgeInsets.all(18),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(color: _border),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xFF1A1A2E).withOpacity(0.05),
//                         blurRadius: 14,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'Study Progress',
//                         style: TextStyle(
//                           fontSize: 17,
//                           fontWeight: FontWeight.w800,
//                           color: _textDark,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       if (progress != null) ...[
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               'Completed: ${progress['completed_task']} / ${progress['total_task']}',
//                               style: const TextStyle(
//                                 fontSize: 13.5,
//                                 color: _textDark,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             Text(
//                               '$percentage%',
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w800,
//                                 color: _primary,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         ClipRRect(
//                           borderRadius: BorderRadius.circular(20),
//                           child: LinearProgressIndicator(
//                             value: progressValue,
//                             minHeight: 10,
//                             backgroundColor: _primary.withOpacity(0.12),
//                             valueColor: const AlwaysStoppedAnimation<Color>(
//                                 _primary),
//                           ),
//                         ),
//                       ] else
//                         const Text(
//                           'Progress not available',
//                           style: TextStyle(color: _textGrey),
//                         ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 22),
//
//                 // Tasks header
//                 const Text(
//                   'AI Generated Tasks',
//                   style: TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.w800,
//                     color: _textDark,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//
//                 if (tasks.isEmpty)
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(color: _border),
//                     ),
//                     child: const Center(
//                       child: Text(
//                         'No tasks available',
//                         style: TextStyle(color: _textGrey),
//                       ),
//                     ),
//                   ),
//
//                 ...tasks.map((item) {
//                   var task = Map<String, dynamic>.from(item as Map);
//                   String taskId = task['id'].toString();
//                   bool isCompleted =
//                       task['status'].toString().toLowerCase() == 'completed';
//                   bool isUpdating = updatingTaskIds.contains(taskId);
//
//                   String startTime = (task['start_time'] ?? '').toString();
//                   String endTime = (task['end_time'] ?? '').toString();
//                   String studyTime =
//                   startTime.isNotEmpty && endTime.isNotEmpty
//                       ? '$startTime - $endTime'
//                       : 'Not scheduled';
//
//                   return _buildTaskCard(
//                     task: task,
//                     taskId: taskId,
//                     isCompleted: isCompleted,
//                     isUpdating: isUpdating,
//                     studyTime: studyTime,
//                   );
//                 }).toList(),
//
//                 const SizedBox(height: 20),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _planMeta(IconData icon, String label, String value) {
//     return Expanded(
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.white70, size: 15),
//           const SizedBox(width: 6),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.7),
//                     fontSize: 10.5,
//                   ),
//                 ),
//                 Text(
//                   value,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 12.5,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTaskCard({
//     required Map<String, dynamic> task,
//     required String taskId,
//     required bool isCompleted,
//     required bool isUpdating,
//     required String studyTime,
//   }) {
//     String priority = task['priority'].toString();
//     Color priorityColor = _amber;
//     if (priority.toLowerCase() == 'high') priorityColor = Colors.redAccent;
//     if (priority.toLowerCase() == 'low') priorityColor = _accent;
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _border),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFF1A1A2E).withOpacity(0.04),
//             blurRadius: 12,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 40,
//                 width: 40,
//                 decoration: BoxDecoration(
//                   color: (isCompleted ? _accent : _primary).withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Icon(
//                   isCompleted
//                       ? Icons.check_circle_rounded
//                       : Icons.assignment_rounded,
//                   color: isCompleted ? _accent : _primary,
//                   size: 20,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       task['task_name'].toString(),
//                       style: const TextStyle(
//                         fontSize: 15.5,
//                         fontWeight: FontWeight.w700,
//                         color: _textDark,
//                       ),
//                     ),
//                     const SizedBox(height: 3),
//                     Text(
//                       task['description'].toString(),
//                       style: const TextStyle(
//                         fontSize: 13,
//                         color: _textGrey,
//                         height: 1.35,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             children: [
//               _chip(Icons.event_rounded, 'Due: ${task['due_date']}',
//                   _primary.withOpacity(0.10), _primary),
//               _chip(Icons.schedule_rounded, studyTime, _accent.withOpacity(0.12),
//                   _accent),
//               _chip(Icons.flag_rounded, 'Priority: $priority',
//                   priorityColor.withOpacity(0.12), priorityColor),
//               _chip(
//                 Icons.info_outline_rounded,
//                 'Status: ${task['status']}',
//                 isCompleted
//                     ? _accent.withOpacity(0.12)
//                     : _amber.withOpacity(0.14),
//                 isCompleted ? _accent : _amber,
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),
//           Align(
//             alignment: Alignment.centerRight,
//             child: SizedBox(
//               height: 38,
//               child: ElevatedButton(
//                 onPressed: (isCompleted || isUpdating)
//                     ? null
//                     : () => completeTask(taskId),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor:
//                   isCompleted ? Colors.grey.shade200 : _primary,
//                   foregroundColor:
//                   isCompleted ? _textGrey : Colors.white,
//                   elevation: 0,
//                   padding: const EdgeInsets.symmetric(horizontal: 18),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: isUpdating
//                     ? const SizedBox(
//                   height: 16,
//                   width: 16,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2,
//                     color: Colors.white,
//                   ),
//                 )
//                     : Text(
//                   isCompleted ? 'Completed' : 'Mark Complete',
//                   style: const TextStyle(
//                     fontSize: 12.5,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _chip(IconData icon, String label, Color bg, Color fg) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 13, color: fg),
//           const SizedBox(width: 5),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11.5,
//               fontWeight: FontWeight.w600,
//               color: fg,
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
  bool isGenerating = false;

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);
  static const Color _accent = Color(0xFF059669);
  static const Color _amber = Color(0xFFF59E0B);
  static const Color _red = Color(0xFFF43F5E);

  @override
  void initState() {
    super.initState();
    planData = getStudyPlan();
  }

  Future<Map<String, dynamic>> getStudyPlan() async {
    SharedPreferences sh = await SharedPreferences.getInstance();

    String baseUrl = sh.getString('ip') ?? '';
    String uid = sh.getString('uid') ?? '';

    if (baseUrl.isEmpty || uid.isEmpty) {
      throw Exception('Student ID or server IP not found');
    }

    var response = await http.post(
      Uri.parse('$baseUrl/view_study_plan'),
      body: {
        'uid': uid,
        'plan_id': widget.planId,
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to load study plan');
    }

    var decoded = jsonDecode(response.body);

    if (decoded['status'] != 'ok') {
      throw Exception(decoded['message'] ?? 'Failed to load study plan');
    }

    return Map<String, dynamic>.from(decoded);
  }

  Future<void> generateAutomaticTimetable() async {
    if (isGenerating) return;

    setState(() => isGenerating = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();

      String baseUrl = sh.getString('ip') ?? '';
      String uid = sh.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse('$baseUrl/generate_automatic_timetable'),
        body: {
          'uid': uid,
          'plan_id': widget.planId,
        },
      ).timeout(const Duration(seconds: 60));

      var decoded = jsonDecode(response.body);

      if (response.statusCode == 200 && decoded['status'] == 'ok') {
        int scheduledCount =
            int.tryParse(decoded['scheduled_count'].toString()) ?? 0;
        int unscheduledCount =
            int.tryParse(decoded['unscheduled_count'].toString()) ?? 0;
        List<dynamic> unscheduledTasks = decoded['unscheduled_tasks'] ?? [];

        if (mounted) {
          setState(() {
            planData = getStudyPlan();
          });
        }

        if (!mounted) return;

        String details = '';
        for (var item in unscheduledTasks) {
          details += '\n\n${item['task_name']}\nReason: ${item['reason']}';
        }

        await showDialog(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Text(
                'Timetable Generation Result',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              content: SingleChildScrollView(
                child: Text(
                  'Successfully scheduled: $scheduledCount tasks\n\n'
                      'Unable to schedule: $unscheduledCount tasks'
                      '$details',
                  style: const TextStyle(color: _textDark, height: 1.4),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  style: TextButton.styleFrom(foregroundColor: _primary),
                  child: const Text(
                    'OK',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            );
          },
        );
      } else {
        throw Exception(
          decoded['message'] ?? 'Unable to generate automatic timetable',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error: ${e.toString().replaceFirst('Exception: ', '')}',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isGenerating = false);
    }
  }

  Future<void> completeTask(String taskId) async {
    setState(() => updatingTaskIds.add(taskId));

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

      if (response.statusCode == 200 && decoded['status'] == 'ok') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: _accent,
            content: Text('Task completed successfully'),
          ),
        );
        refreshPlan();
      } else {
        throw Exception(decoded['message'] ?? 'Failed to complete task');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => updatingTaskIds.remove(taskId));
    }
  }

  void refreshPlan() {
    setState(() {
      planData = getStudyPlan();
    });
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
          'My AI Study Plan',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: refreshPlan,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<Map<String, dynamic>>(
          future: planData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return _buildError();
            }

            if (snapshot.data == null) {
              return const Center(child: Text('No study plan found'));
            }

            var data = snapshot.data!;
            var plan = Map<String, dynamic>.from(data['plan'] as Map);
            List tasks = data['tasks'] ?? [];
            var progress = data['progress'] == null
                ? null
                : Map<String, dynamic>.from(data['progress'] as Map);

            double percentage = progress == null
                ? 0
                : double.tryParse(
                progress['progress_percentage'].toString()) ??
                0;

            double progressValue =
            (percentage / 100).clamp(0.0, 1.0).toDouble();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plan details card
                  _buildPlanCard(plan),

                  const SizedBox(height: 16),

                  // Generate timetable button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed:
                      isGenerating ? null : generateAutomaticTimetable,
                      icon: isGenerating
                          ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Colors.white,
                        ),
                      )
                          : const Icon(Icons.calendar_month_rounded, size: 20),
                      label: Text(
                        isGenerating
                            ? 'Generating Timetable...'
                            : 'Generate Automatic Timetable',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This will arrange pending tasks using your saved study availability. Existing scheduled sessions will be preserved.',
                    style: TextStyle(
                        color: _textGrey, fontSize: 12, height: 1.35),
                  ),

                  const SizedBox(height: 22),

                  // Progress card
                  _buildProgressCard(progress, percentage, progressValue),

                  const SizedBox(height: 22),

                  // Tasks header
                  Row(
                    children: [
                      Container(
                        height: 6,
                        width: 6,
                        decoration: const BoxDecoration(
                          color: _primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'AI Generated Tasks',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  if (tasks.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: _border),
                      ),
                      child: const Center(
                        child: Text(
                          'No tasks available',
                          style: TextStyle(color: _textGrey),
                        ),
                      ),
                    ),

                  ...tasks.map((item) {
                    var task = Map<String, dynamic>.from(item as Map);
                    String taskId = task['id'].toString();
                    bool isCompleted =
                        task['status'].toString().toLowerCase() == 'completed';
                    bool isUpdating = updatingTaskIds.contains(taskId);

                    String startTime = (task['start_time'] ?? '').toString();
                    String endTime = (task['end_time'] ?? '').toString();
                    String studyTime =
                    startTime.isNotEmpty && endTime.isNotEmpty
                        ? '$startTime - $endTime'
                        : 'Not scheduled';

                    return _buildTaskCard(
                      task: task,
                      taskId: taskId,
                      isCompleted: isCompleted,
                      isUpdating: isUpdating,
                      studyTime: studyTime,
                    );
                  }).toList(),

                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ---------- PLAN CARD ----------

  Widget _buildPlanCard(Map<String, dynamic> plan) {
    final String status = plan['status'].toString();
    final bool isActive = status.toLowerCase() == 'active';
    final Color statusColor = isActive ? _accent : _textGrey;

    return Container(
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: _primary, width: 5),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: _primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      plan['plan_title'].toString(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(Icons.menu_book_rounded,
                      color: _textGrey, size: 15),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Subject: ${plan['subject']}',
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: _textDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _planMeta(Icons.calendar_today_rounded, 'Start',
                        plan['start_date'].toString()),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _planMeta(Icons.event_rounded, 'End',
                        plan['end_date'].toString()),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _planMeta(Icons.timer_rounded, 'Study Hours',
                        plan['study_hours'].toString()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _planMeta(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: _primary, size: 15),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: _textGrey,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------- PROGRESS CARD ----------

  Widget _buildProgressCard(
      Map<String, dynamic>? progress,
      double percentage,
      double progressValue,
      ) {
    return Container(
      padding: const EdgeInsets.all(18),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.trending_up_rounded,
                  color: _primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Study Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (progress != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Completed: ${progress['completed_task']} / ${progress['total_task']}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: _textDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: progressValue,
                minHeight: 10,
                backgroundColor: _border,
                valueColor: const AlwaysStoppedAnimation<Color>(_primary),
              ),
            ),
          ] else
            const Text(
              'Progress not available',
              style: TextStyle(color: _textGrey),
            ),
        ],
      ),
    );
  }

  // ---------- TASK CARD ----------

  Widget _buildTaskCard({
    required Map<String, dynamic> task,
    required String taskId,
    required bool isCompleted,
    required bool isUpdating,
    required String studyTime,
  }) {
    String priority = task['priority'].toString();
    Color priorityColor = _amber;
    if (priority.toLowerCase() == 'high') priorityColor = _red;
    if (priority.toLowerCase() == 'low') priorityColor = _accent;

    final Color iconColor = isCompleted ? _accent : _primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.assignment_rounded,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task['task_name'].toString(),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      task['description'].toString(),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: _textGrey,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip(
                Icons.event_rounded,
                'Due: ${task['due_date']}',
                _primary.withOpacity(0.10),
                _primary,
              ),
              _chip(
                Icons.schedule_rounded,
                studyTime,
                _accent.withOpacity(0.12),
                _accent,
              ),
              _chip(
                Icons.flag_rounded,
                'Priority: $priority',
                priorityColor.withOpacity(0.12),
                priorityColor,
              ),
              _chip(
                Icons.info_outline_rounded,
                'Status: ${task['status']}',
                isCompleted
                    ? _accent.withOpacity(0.12)
                    : _amber.withOpacity(0.14),
                isCompleted ? _accent : _amber,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              height: 38,
              child: ElevatedButton(
                onPressed: (isCompleted || isUpdating)
                    ? null
                    : () => completeTask(taskId),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  isCompleted ? const Color(0xFFF3F4F6) : _primary,
                  foregroundColor:
                  isCompleted ? _textGrey : Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  disabledBackgroundColor: const Color(0xFFF3F4F6),
                  disabledForegroundColor: _textGrey,
                ),
                child: isUpdating
                    ? const SizedBox(
                  height: 16,
                  width: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: Colors.white,
                  ),
                )
                    : Text(
                  isCompleted ? 'Completed' : 'Mark Complete',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  // ---------- ERROR ----------

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 48, color: _red),
            const SizedBox(height: 12),
            const Text(
              'Unable to load study plan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textDark,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: refreshPlan,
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
    );
  }
}