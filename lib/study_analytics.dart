//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class StudyAnalytics extends StatefulWidget {
//   const StudyAnalytics({super.key});
//
//   @override
//   State<StudyAnalytics> createState() => _StudyAnalyticsState();
// }
//
// class _StudyAnalyticsState extends State<StudyAnalytics> {
//
//   bool isLoading = false;
//   String? errorMessage;
//
//   Map<String, dynamic> summary = {};
//
//   List<dynamic> subjects = [];
//   List<dynamic> completedList = [];
//   List<dynamic> overdueList = [];
//   List<dynamic> upcomingList = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadAnalytics();
//   }
//
//   // Get integer safely
//   int getInt(dynamic value) {
//     return int.tryParse(value.toString()) ?? 0;
//   }
//
//   // Get decimal safely
//   double getDouble(dynamic value) {
//     return double.tryParse(value.toString()) ?? 0;
//   }
//
//   // Load analytics from Django
//   Future<void> loadAnalytics() async {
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
//         Uri.parse(baseUrl + '/study_analytics'),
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
//         if (!mounted) return;
//
//         setState(() {
//
//           summary = Map<String, dynamic>.from(
//             data['summary'] ?? {},
//           );
//
//           subjects = data['subjects'] ?? [];
//           completedList = data['completed_list'] ?? [];
//           overdueList = data['overdue_list'] ?? [];
//           upcomingList = data['upcoming_list'] ?? [];
//
//         });
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to load analytics',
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
//   // Statistics card
//   Widget buildStatCard(
//       String title,
//       String value,
//       IconData icon,
//       Color color) {
//
//     return Card(
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Icon(
//               icon,
//               color: color,
//               size: 28,
//             ),
//
//             const SizedBox(height: 12),
//
//             Text(
//               value,
//               style: const TextStyle(
//                 fontSize: 25,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 5),
//
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 13,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Subject progress
//   Widget buildSubjectProgress(dynamic item) {
//
//     double progress = getDouble(
//       item['progress_percentage'],
//     );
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
//             Text(
//               item['subject_name'].toString(),
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             LinearProgressIndicator(
//               value: (progress.clamp(0, 100)) / 100,
//               minHeight: 9,
//               backgroundColor: Colors.grey.shade300,
//             ),
//
//             const SizedBox(height: 8),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//
//                 Text(
//                   '${item['completed_tasks']} completed',
//                   style: const TextStyle(
//                     color: Colors.green,
//                   ),
//                 ),
//
//                 Text(
//                   '${item['pending_tasks']} pending',
//                   style: const TextStyle(
//                     color: Colors.orange,
//                   ),
//                 ),
//
//                 Text(
//                   '${progress.toStringAsFixed(1)}%',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Task history and task lists
//   Widget buildTaskCard(dynamic item, Color color) {
//
//     return Card(
//       margin: const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 5,
//       ),
//       child: ListTile(
//
//         leading: Icon(
//           Icons.menu_book,
//           color: color,
//         ),
//
//         title: Text(
//           item['task_name'].toString(),
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//
//         subtitle: Text(
//           'Subject: ${item['subject_name']}\n'
//               'Due date: ${item['due_date']}',
//         ),
//
//         isThreeLine: true,
//       ),
//     );
//   }
//
//   // Section heading
//   Widget sectionHeading(String title) {
//
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(
//         15, 20, 15, 8,
//       ),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     double percentage = getDouble(
//       summary['progress_percentage'] ?? 0,
//     );
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('Study Analytics'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//         actions: [
//
//           IconButton(
//             onPressed: isLoading ? null : loadAnalytics,
//             icon: const Icon(Icons.refresh),
//           ),
//         ],
//       ),
//
//       body: isLoading
//
//           ? const Center(
//         child: CircularProgressIndicator(),
//       )
//
//           : errorMessage != null
//
//           ? Center(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//
//               Text(
//                 errorMessage!,
//                 textAlign: TextAlign.center,
//               ),
//
//               const SizedBox(height: 12),
//
//               ElevatedButton(
//                 onPressed: loadAnalytics,
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       )
//
//           : RefreshIndicator(
//         onRefresh: loadAnalytics,
//         child: ListView(
//           padding: const EdgeInsets.only(
//             top: 10,
//             bottom: 25,
//           ),
//           children: [
//
//             // Overall progress
//             Card(
//               margin: const EdgeInsets.all(12),
//               elevation: 3,
//               child: Padding(
//                 padding: const EdgeInsets.all(18),
//                 child: Column(
//                   children: [
//
//                     const Text(
//                       'Overall Study Progress',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     const SizedBox(height: 18),
//
//                     SizedBox(
//                       width: 130,
//                       height: 130,
//                       child: Stack(
//                         fit: StackFit.expand,
//                         children: [
//
//                           CircularProgressIndicator(
//                             value: percentage
//                                 .clamp(0, 100) /
//                                 100,
//                             strokeWidth: 12,
//                             backgroundColor:
//                             Colors.grey.shade300,
//                             color: Colors.blue,
//                           ),
//
//                           Center(
//                             child: Text(
//                               '${percentage.toStringAsFixed(1)}%',
//                               style: const TextStyle(
//                                 fontSize: 24,
//                                 fontWeight:
//                                 FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 12),
//
//                     Text(
//                       'Study Plans: ${summary['total_study_plans'] ?? 0}',
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             // Statistics
//             GridView.count(
//               crossAxisCount: 2,
//               shrinkWrap: true,
//               physics:
//               const NeverScrollableScrollPhysics(),
//               childAspectRatio: 1.4,
//               children: [
//
//                 buildStatCard(
//                   'Total Tasks',
//                   '${summary['total_tasks'] ?? 0}',
//                   Icons.task_alt,
//                   Colors.blue,
//                 ),
//
//                 buildStatCard(
//                   'Completed',
//                   '${summary['completed_tasks'] ?? 0}',
//                   Icons.check_circle,
//                   Colors.green,
//                 ),
//
//                 buildStatCard(
//                   'Pending',
//                   '${summary['pending_tasks'] ?? 0}',
//                   Icons.pending_actions,
//                   Colors.orange,
//                 ),
//
//                 buildStatCard(
//                   'Overdue',
//                   '${summary['overdue_tasks'] ?? 0}',
//                   Icons.warning,
//                   Colors.red,
//                 ),
//               ],
//             ),
//
//             // Subject progress
//             sectionHeading('Subject-wise Progress'),
//
//             if (subjects.isEmpty)
//               const Padding(
//                 padding: EdgeInsets.all(15),
//                 child: Text(
//                   'No subjects available.',
//                 ),
//               ),
//
//             ...subjects.map(
//                   (item) => buildSubjectProgress(item),
//             ),
//
//             // Overdue tasks
//             sectionHeading('Overdue Tasks'),
//
//             if (overdueList.isEmpty)
//               const Padding(
//                 padding: EdgeInsets.all(15),
//                 child: Text(
//                   'No overdue tasks. Great work!',
//                 ),
//               ),
//
//             ...overdueList.map(
//                   (item) => buildTaskCard(
//                 item,
//                 Colors.red,
//               ),
//             ),
//
//             // Upcoming tasks
//             sectionHeading('Upcoming Tasks'),
//
//             if (upcomingList.isEmpty)
//               const Padding(
//                 padding: EdgeInsets.all(15),
//                 child: Text(
//                   'No upcoming pending tasks.',
//                 ),
//               ),
//
//             ...upcomingList.map(
//                   (item) => buildTaskCard(
//                 item,
//                 Colors.orange,
//               ),
//             ),
//
//             // Completed tasks
//             sectionHeading('Completed Tasks'),
//
//             if (completedList.isEmpty)
//               const Padding(
//                 padding: EdgeInsets.all(15),
//                 child: Text(
//                   'No completed tasks yet.',
//                 ),
//               ),
//
//             ...completedList.map(
//                   (item) => buildTaskCard(
//                 item,
//                 Colors.green,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
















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

  static const Color _primary = Color(0xFF2563EB);
  static const Color _bg = Color(0xFFF4F6FB);
  static const Color _textDark = Color(0xFF1F2937);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _border = Color(0xFFE5E7EB);
  static const Color _red = Color(0xFFDC2626);
  static const Color _green = Color(0xFF16A34A);
  static const Color _amber = Color(0xFFF59E0B);

  @override
  void initState() {
    super.initState();
    loadAnalytics();
  }

  int getInt(dynamic v) => int.tryParse(v.toString()) ?? 0;
  double getDouble(dynamic v) => double.tryParse(v.toString()) ?? 0;

  Future<void> loadAnalytics() async {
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
        Uri.parse(baseUrl + '/study_analytics'),
        body: {'uid': uid},
      ).timeout(const Duration(seconds: 30));

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        if (!mounted) return;
        setState(() {
          summary = Map<String, dynamic>.from(data['summary'] ?? {});
          subjects = data['subjects'] ?? [];
          completedList = data['completed_list'] ?? [];
          overdueList = data['overdue_list'] ?? [];
          upcomingList = data['upcoming_list'] ?? [];
        });
      } else {
        throw Exception(data['message'] ?? 'Unable to load analytics');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() =>
      errorMessage = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double percentage = getDouble(summary['progress_percentage'] ?? 0);

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: _textDark,
        centerTitle: true,
        title: const Text(
          'Study Analytics',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: isLoading ? null : loadAnalytics,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage != null
            ? _buildError()
            : RefreshIndicator(
          onRefresh: loadAnalytics,
          color: _primary,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              _buildProgressCard(percentage),
              const SizedBox(height: 16),
              _buildStatGrid(),
              const SizedBox(height: 24),
              _sectionHeading('Subject-wise Progress'),
              if (subjects.isEmpty)
                _emptyNote('No subjects available')
              else
                ...subjects.map((s) => _subjectCard(s)),
              const SizedBox(height: 24),
              _sectionHeading('Overdue Tasks', color: _red),
              if (overdueList.isEmpty)
                _emptyNote('No overdue tasks. Great work!')
              else
                ...overdueList.map((t) => _taskCard(t, _red)),
              const SizedBox(height: 24),
              _sectionHeading('Upcoming Tasks', color: _amber),
              if (upcomingList.isEmpty)
                _emptyNote('No upcoming pending tasks')
              else
                ...upcomingList.map((t) => _taskCard(t, _amber)),
              const SizedBox(height: 24),
              _sectionHeading('Completed Tasks', color: _green),
              if (completedList.isEmpty)
                _emptyNote('No completed tasks yet')
              else
                ...completedList.map((t) => _taskCard(t, _green)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(double percentage) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: _primary.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.insights_rounded,
                  color: _primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Overall Study Progress',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: percentage.clamp(0, 100) / 100,
                  strokeWidth: 14,
                  backgroundColor: _border,
                  valueColor: const AlwaysStoppedAnimation<Color>(_primary),
                  strokeCap: StrokeCap.round,
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${percentage.toStringAsFixed(1)}%',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                      const Text(
                        'Complete',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: _primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Study Plans: ${summary['total_study_plans'] ?? 0}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: [
        _statCard('Total Tasks', '${summary['total_tasks'] ?? 0}',
            Icons.task_alt_rounded, _primary),
        _statCard('Completed', '${summary['completed_tasks'] ?? 0}',
            Icons.check_circle_rounded, _green),
        _statCard('Pending', '${summary['pending_tasks'] ?? 0}',
            Icons.pending_actions_rounded, _amber),
        _statCard('Overdue', '${summary['overdue_tasks'] ?? 0}',
            Icons.warning_rounded, _red),
      ],
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _subjectCard(dynamic item) {
    double progress = getDouble(item['progress_percentage']);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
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
                  item['subject_name'].toString(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
              ),
              Text(
                '${progress.toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: _primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress.clamp(0, 100) / 100,
              minHeight: 9,
              backgroundColor: _border,
              valueColor: const AlwaysStoppedAnimation<Color>(_primary),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _smallChip(Icons.check_circle_rounded, _green,
                  '${item['completed_tasks']} completed'),
              const SizedBox(width: 8),
              _smallChip(Icons.pending_actions_rounded, _amber,
                  '${item['pending_tasks']} pending'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallChip(IconData icon, Color color, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskCard(dynamic item, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.menu_book_rounded, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['task_name'].toString(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  '${item['subject_name']} • ${item['due_date']}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: _textGrey,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeading(String title, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(
              color: color ?? _primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyNote(String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12.5,
          color: _textGrey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 48, color: _red),
            const SizedBox(height: 12),
            Text(
              errorMessage ?? 'Unable to load analytics',
              textAlign: TextAlign.center,
              style: const TextStyle(color: _textGrey),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: loadAnalytics,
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