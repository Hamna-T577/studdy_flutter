// //
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;
// // import 'package:shared_preferences/shared_preferences.dart';
// //
// // class AIChatbot extends StatefulWidget {
// //   const AIChatbot({super.key});
// //
// //   @override
// //   State<AIChatbot> createState() => _AIChatbotState();
// // }
// //
// // class _AIChatbotState extends State<AIChatbot> {
// //
// //   TextEditingController messageController = TextEditingController();
// //   ScrollController scrollController = ScrollController();
// //
// //   List<Map<String, String>> messages = [];
// //
// //   bool isLoading = false;
// //
// //   // Store proposed task details
// //   String? pendingTaskId;
// //   String? pendingTaskName;
// //   String? pendingOldDate;
// //   String? pendingNewDate;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     loadChatHistory();
// //   }
// //
// //   // Load previous chat messages
// //   Future<void> loadChatHistory() async {
// //
// //     setState(() {
// //       isLoading = true;
// //     });
// //
// //     try {
// //
// //       SharedPreferences prefs =
// //       await SharedPreferences.getInstance();
// //
// //       String baseUrl = prefs.getString('ip') ?? '';
// //       String uid = prefs.getString('uid') ?? '';
// //
// //       if (baseUrl.isEmpty || uid.isEmpty) {
// //         throw Exception('Student ID or server IP not found');
// //       }
// //
// //       var response = await http.post(
// //         Uri.parse(baseUrl + "/view_ai_chat"),
// //         body: {
// //           'uid': uid,
// //         },
// //       );
// //
// //       var data = jsonDecode(response.body);
// //
// //       if (response.statusCode == 200 &&
// //           data['status'] == 'ok') {
// //
// //         List<dynamic> chatData = data['message'];
// //
// //         List<Map<String, String>> loadedMessages = [];
// //
// //         for (var item in chatData) {
// //           loadedMessages.add({
// //             'sender': item['sender'].toString(),
// //             'message': item['message'].toString(),
// //           });
// //         }
// //
// //         if (loadedMessages.isEmpty) {
// //           loadedMessages.add({
// //             'sender': 'ai',
// //             'message': 'Hello! I am your AI Study Assistant. Ask me anything about your studies.'
// //           });
// //         }
// //
// //         if (mounted) {
// //           setState(() {
// //             messages = loadedMessages;
// //           });
// //         }
// //
// //       } else {
// //         throw Exception(
// //             data['message'] ?? 'Unable to load chat history'
// //         );
// //       }
// //
// //     } catch (e) {
// //
// //       if (mounted) {
// //         setState(() {
// //           messages = [
// //             {
// //               'sender': 'ai',
// //               'message': 'Hello! I am your AI Study Assistant. Ask me anything about your studies.'
// //             }
// //           ];
// //         });
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text('Chat history could not be loaded: $e'),
// //           ),
// //         );
// //       }
// //
// //     } finally {
// //
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //
// //         scrollToBottom();
// //       }
// //     }
// //   }
// //
// //   // Scroll to latest message
// //   void scrollToBottom() {
// //
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //
// //       if (scrollController.hasClients) {
// //
// //         scrollController.animateTo(
// //           scrollController.position.maxScrollExtent,
// //           duration: const Duration(milliseconds: 300),
// //           curve: Curves.easeOut,
// //         );
// //       }
// //     });
// //   }
// //
// //   // Add AI message to chat
// //   void addAIMessage(String text) {
// //
// //     if (!mounted) return;
// //
// //     setState(() {
// //       messages.add({
// //         'sender': 'ai',
// //         'message': text
// //       });
// //     });
// //
// //     scrollToBottom();
// //   }
// //
// //   // Send student message
// //   Future<void> sendMessage() async {
// //
// //     String text = messageController.text.trim();
// //
// //     if (text.isEmpty || isLoading) {
// //       return;
// //     }
// //
// //     messageController.clear();
// //
// //     setState(() {
// //
// //       messages.add({
// //         'sender': 'user',
// //         'message': text
// //       });
// //
// //       isLoading = true;
// //     });
// //
// //     scrollToBottom();
// //
// //     try {
// //
// //       SharedPreferences prefs =
// //       await SharedPreferences.getInstance();
// //
// //       String baseUrl = prefs.getString('ip') ?? '';
// //       String uid = prefs.getString('uid') ?? '';
// //
// //       if (baseUrl.isEmpty || uid.isEmpty) {
// //         throw Exception('Student ID or server IP not found');
// //       }
// //
// //       // First check whether the student wants to reschedule a task
// //       var scheduleResponse = await http.post(
// //         Uri.parse(baseUrl + "/prepare_task_schedule_change"),
// //         body: {
// //           'uid': uid,
// //           'message': text,
// //         },
// //       );
// //
// //       var scheduleData = jsonDecode(scheduleResponse.body);
// //
// //       if (scheduleResponse.statusCode != 200) {
// //         throw Exception('Unable to process schedule request');
// //       }
// //
// //       // Normal study question: send to regular Gemini chatbot
// //       if (scheduleData['status'] == 'not_reschedule') {
// //
// //         var response = await http.post(
// //           Uri.parse(baseUrl + "/add_ai_chat"),
// //           body: {
// //             'uid': uid,
// //             'message': text,
// //           },
// //         );
// //
// //         var data = jsonDecode(response.body);
// //
// //         if (response.statusCode == 200 &&
// //             data['status'] == 'ok') {
// //
// //           addAIMessage(data['ai_message'].toString());
// //
// //         } else {
// //
// //           throw Exception(
// //               data['message'] ?? 'Unable to get AI response'
// //           );
// //         }
// //       }
// //
// //       // Gemini needs clarification
// //       else if (scheduleData['status'] == 'clarification') {
// //
// //         addAIMessage(
// //             scheduleData['message'].toString()
// //         );
// //       }
// //
// //       // Gemini identified a task and proposed a date
// //       else if (scheduleData['status'] ==
// //           'confirmation_required') {
// //
// //         setState(() {
// //
// //           pendingTaskId = scheduleData['task_id'].toString();
// //           pendingTaskName = scheduleData['task_name'].toString();
// //           pendingOldDate = scheduleData['old_due_date'].toString();
// //           pendingNewDate = scheduleData['new_due_date'].toString();
// //
// //           messages.add({
// //             'sender': 'ai',
// //             'message':
// //             'I found your task "${pendingTaskName!}" in the subject "${scheduleData['subject_name']}". Please review the proposed date below.'
// //           });
// //         });
// //
// //         scrollToBottom();
// //       }
// //
// //       else {
// //
// //         throw Exception(
// //             scheduleData['message'] ?? 'Unexpected response from server'
// //         );
// //       }
// //
// //     } catch (e) {
// //
// //       addAIMessage(
// //           'Error: ${e.toString().replaceFirst('Exception: ', '')}'
// //       );
// //
// //     } finally {
// //
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //
// //         scrollToBottom();
// //       }
// //     }
// //   }
// //
// //   // Confirm task rescheduling
// //   Future<void> confirmTaskChange() async {
// //
// //     if (pendingTaskId == null || pendingNewDate == null) {
// //       return;
// //     }
// //
// //     setState(() {
// //       isLoading = true;
// //     });
// //
// //     try {
// //
// //       SharedPreferences prefs =
// //       await SharedPreferences.getInstance();
// //
// //       String baseUrl = prefs.getString('ip') ?? '';
// //       String uid = prefs.getString('uid') ?? '';
// //
// //       var response = await http.post(
// //         Uri.parse(baseUrl + "/modify_task_schedule"),
// //         body: {
// //           'uid': uid,
// //           'task_id': pendingTaskId!,
// //           'new_due_date': pendingNewDate!,
// //         },
// //       );
// //
// //       var data = jsonDecode(response.body);
// //
// //       if (response.statusCode == 200 &&
// //           data['status'] == 'ok') {
// //
// //         String successMessage =
// //             'Successfully rescheduled "${data['task_name']}" to ${data['new_due_date']}.';
// //
// //         setState(() {
// //
// //           // Clear pending proposal
// //           pendingTaskId = null;
// //           pendingTaskName = null;
// //           pendingOldDate = null;
// //           pendingNewDate = null;
// //
// //           messages.add({
// //             'sender': 'ai',
// //             'message': successMessage,
// //           });
// //         });
// //
// //       } else {
// //
// //         throw Exception(
// //             data['message'] ?? 'Unable to update task'
// //         );
// //       }
// //
// //     } catch (e) {
// //
// //       addAIMessage(
// //           'Error: ${e.toString().replaceFirst('Exception: ', '')}'
// //       );
// //
// //     } finally {
// //
// //       if (mounted) {
// //         setState(() {
// //           isLoading = false;
// //         });
// //
// //         scrollToBottom();
// //       }
// //     }
// //   }
// //
// //   // Cancel task rescheduling
// //   void cancelTaskChange() {
// //
// //     setState(() {
// //
// //       pendingTaskId = null;
// //       pendingTaskName = null;
// //       pendingOldDate = null;
// //       pendingNewDate = null;
// //
// //       messages.add({
// //         'sender': 'ai',
// //         'message': 'Okay! Your task has not been changed.'
// //       });
// //     });
// //
// //     scrollToBottom();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return Scaffold(
// //
// //       appBar: AppBar(
// //         title: const Text('AI Study Assistant'),
// //         backgroundColor: Colors.blue,
// //         foregroundColor: Colors.white,
// //       ),
// //
// //       body: Column(
// //         children: [
// //
// //           // Chat messages
// //           Expanded(
// //             child: ListView.builder(
// //               controller: scrollController,
// //               padding: const EdgeInsets.all(12),
// //               itemCount: messages.length,
// //
// //               itemBuilder: (context, index) {
// //
// //                 String sender = messages[index]['sender']!;
// //                 String message = messages[index]['message']!;
// //
// //                 bool isUser = sender == 'user';
// //
// //                 return Align(
// //
// //                   alignment: isUser
// //                       ? Alignment.centerRight
// //                       : Alignment.centerLeft,
// //
// //                   child: Container(
// //
// //                     constraints: BoxConstraints(
// //                       maxWidth:
// //                       MediaQuery.of(context).size.width * 0.75,
// //                     ),
// //
// //                     margin: const EdgeInsets.symmetric(
// //                       vertical: 6,
// //                     ),
// //
// //                     padding: const EdgeInsets.all(12),
// //
// //                     decoration: BoxDecoration(
// //
// //                       color: isUser
// //                           ? Colors.blue
// //                           : Colors.grey.shade200,
// //
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //
// //                     child: Text(
// //                       message,
// //                       style: TextStyle(
// //                         color: isUser
// //                             ? Colors.white
// //                             : Colors.black,
// //                         fontSize: 15,
// //                       ),
// //                     ),
// //                   ),
// //                 );
// //               },
// //             ),
// //           ),
// //
// //           // Task rescheduling confirmation
// //           if (pendingTaskId != null)
// //             Container(
// //               width: double.infinity,
// //               margin: const EdgeInsets.all(10),
// //               padding: const EdgeInsets.all(14),
// //
// //               decoration: BoxDecoration(
// //                 color: Colors.blue.shade50,
// //                 borderRadius: BorderRadius.circular(12),
// //                 border: Border.all(color: Colors.blue.shade200),
// //               ),
// //
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //
// //                   const Text(
// //                     'Confirm Task Rescheduling',
// //                     style: TextStyle(
// //                       fontSize: 17,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 10),
// //
// //                   Text('Task: $pendingTaskName'),
// //
// //                   Text('Current due date: $pendingOldDate'),
// //
// //                   Text('New due date: $pendingNewDate'),
// //
// //                   const SizedBox(height: 12),
// //
// //                   Row(
// //                     children: [
// //
// //                       Expanded(
// //                         child: OutlinedButton(
// //                           onPressed: isLoading
// //                               ? null
// //                               : cancelTaskChange,
// //                           child: const Text('Cancel'),
// //                         ),
// //                       ),
// //
// //                       const SizedBox(width: 10),
// //
// //                       Expanded(
// //                         child: ElevatedButton(
// //                           onPressed: isLoading
// //                               ? null
// //                               : confirmTaskChange,
// //                           child: const Text('Confirm'),
// //                         ),
// //                       ),
// //
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //
// //           // Loading indicator
// //           if (isLoading)
// //             const Padding(
// //               padding: EdgeInsets.all(8),
// //               child: LinearProgressIndicator(),
// //             ),
// //
// //           // Message input
// //           Container(
// //
// //             padding: const EdgeInsets.all(10),
// //             color: Colors.grey.shade100,
// //
// //             child: Row(
// //               children: [
// //
// //                 Expanded(
// //                   child: TextField(
// //                     controller: messageController,
// //                     enabled: !isLoading,
// //                     maxLines: 3,
// //                     minLines: 1,
// //
// //                     decoration: InputDecoration(
// //                       hintText: 'Ask your study question...',
// //
// //                       border: OutlineInputBorder(
// //                         borderRadius: BorderRadius.circular(25),
// //                       ),
// //
// //                       contentPadding:
// //                       const EdgeInsets.symmetric(
// //                         horizontal: 15,
// //                         vertical: 10,
// //                       ),
// //                     ),
// //
// //                     onSubmitted: (_) => sendMessage(),
// //                   ),
// //                 ),
// //
// //                 const SizedBox(width: 8),
// //
// //                 IconButton(
// //                   onPressed: isLoading ? null : sendMessage,
// //                   icon: const Icon(Icons.send),
// //                   color: Colors.blue,
// //                   iconSize: 30,
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   @override
// //   void dispose() {
// //     messageController.dispose();
// //     scrollController.dispose();
// //     super.dispose();
// //   }
// // }
//
//
//
//
//
//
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
// class AIChatbot extends StatefulWidget {
//   const AIChatbot({super.key});
//
//   @override
//   State<AIChatbot> createState() => _AIChatbotState();
// }
//
// class _AIChatbotState extends State<AIChatbot> {
//
//   TextEditingController messageController = TextEditingController();
//   ScrollController scrollController = ScrollController();
//
//   List<Map<String, String>> messages = [];
//
//   bool isLoading = false;
//
//   // Pending task modification details
//   String? pendingTaskId;
//   String? pendingTaskName;
//   String? pendingSubjectName;
//
//   String? pendingOldDate;
//   String? pendingNewDate;
//
//   String? pendingOldStartTime;
//   String? pendingOldEndTime;
//
//   String? pendingNewStartTime;
//   String? pendingNewEndTime;
//
//   @override
//   void initState() {
//     super.initState();
//     loadChatHistory();
//   }
//
//   // Load previous conversation
//   Future<void> loadChatHistory() async {
//
//     setState(() {
//       isLoading = true;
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
//         Uri.parse(baseUrl + "/view_ai_chat"),
//         body: {
//           'uid': uid,
//         },
//       );
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         List<dynamic> chatData = data['message'];
//
//         List<Map<String, String>> loadedMessages = [];
//
//         for (var item in chatData) {
//
//           loadedMessages.add({
//             'sender': item['sender'].toString(),
//             'message': item['message'].toString(),
//           });
//         }
//
//         if (loadedMessages.isEmpty) {
//           loadedMessages.add({
//             'sender': 'ai',
//             'message':
//             'Hello! I am your AI Study Assistant. Ask me anything about your studies.',
//           });
//         }
//
//         if (mounted) {
//           setState(() {
//             messages = loadedMessages;
//           });
//         }
//
//       } else {
//         throw Exception(
//           data['message'] ?? 'Unable to load chat history',
//         );
//       }
//
//     } catch (e) {
//
//       if (mounted) {
//
//         setState(() {
//           messages = [
//             {
//               'sender': 'ai',
//               'message':
//               'Hello! I am your AI Study Assistant. Ask me anything about your studies.',
//             }
//           ];
//         });
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Chat history could not be loaded: $e'),
//           ),
//         );
//       }
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//
//         scrollToBottom();
//       }
//     }
//   }
//
//   // Scroll to latest message
//   void scrollToBottom() {
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//
//       if (scrollController.hasClients) {
//
//         scrollController.animateTo(
//           scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   // Add AI response
//   void addAIMessage(String text) {
//
//     if (!mounted) return;
//
//     setState(() {
//       messages.add({
//         'sender': 'ai',
//         'message': text,
//       });
//     });
//
//     scrollToBottom();
//   }
//
//   // Display a readable session time
//   String showSessionTime(String? start, String? end) {
//
//     if (start == null || end == null ||
//         start.isEmpty || end.isEmpty) {
//       return 'Not scheduled';
//     }
//
//     return '$start - $end';
//   }
//
//   // Send student message
//   Future<void> sendMessage() async {
//
//     String text = messageController.text.trim();
//
//     if (text.isEmpty || isLoading) {
//       return;
//     }
//
//     messageController.clear();
//
//     setState(() {
//
//       messages.add({
//         'sender': 'user',
//         'message': text,
//       });
//
//       isLoading = true;
//     });
//
//     scrollToBottom();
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
//       // Check whether the student wants to modify a task
//       var scheduleResponse = await http.post(
//         Uri.parse(baseUrl + "/prepare_task_schedule_change"),
//         body: {
//           'uid': uid,
//           'message': text,
//         },
//       );
//
//       var scheduleData = jsonDecode(scheduleResponse.body);
//
//       if (scheduleResponse.statusCode != 200) {
//         throw Exception('Unable to process schedule request');
//       }
//
//       // Normal study question
//       if (scheduleData['status'] == 'not_reschedule') {
//
//         var response = await http.post(
//           Uri.parse(baseUrl + "/add_ai_chat"),
//           body: {
//             'uid': uid,
//             'message': text,
//           },
//         );
//
//         var data = jsonDecode(response.body);
//
//         if (response.statusCode == 200 &&
//             data['status'] == 'ok') {
//
//           addAIMessage(
//             data['ai_message'].toString(),
//           );
//
//         } else {
//
//           throw Exception(
//             data['message'] ?? 'Unable to get AI response',
//           );
//         }
//       }
//
//       // AI needs clarification
//       else if (scheduleData['status'] == 'clarification') {
//
//         addAIMessage(
//           scheduleData['message'].toString(),
//         );
//       }
//
//       // AI identified the task and proposed modifications
//       else if (scheduleData['status'] == 'confirmation_required') {
//
//         setState(() {
//
//           pendingTaskId = scheduleData['task_id'].toString();
//
//           pendingTaskName =
//               scheduleData['task_name'].toString();
//
//           pendingSubjectName =
//               scheduleData['subject_name'].toString();
//
//           pendingOldDate =
//               scheduleData['old_due_date'].toString();
//
//           pendingNewDate =
//               scheduleData['new_due_date'].toString();
//
//           pendingOldStartTime =
//               scheduleData['old_start_time']?.toString() ?? '';
//
//           pendingOldEndTime =
//               scheduleData['old_end_time']?.toString() ?? '';
//
//           pendingNewStartTime =
//               scheduleData['new_start_time']?.toString() ?? '';
//
//           pendingNewEndTime =
//               scheduleData['new_end_time']?.toString() ?? '';
//
//           messages.add({
//             'sender': 'ai',
//             'message':
//             'I found your task "$pendingTaskName" in "$pendingSubjectName". Please review the proposed timetable changes below.',
//           });
//         });
//
//         scrollToBottom();
//       }
//
//       else {
//
//         throw Exception(
//           scheduleData['message'] ??
//               'Unexpected response from server',
//         );
//       }
//
//     } catch (e) {
//
//       addAIMessage(
//         'Error: ${e.toString().replaceFirst('Exception: ', '')}',
//       );
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//
//         scrollToBottom();
//       }
//     }
//   }
//
//   // Confirm and save date and time changes
//   Future<void> confirmTaskChange() async {
//
//     if (pendingTaskId == null || pendingNewDate == null) {
//       return;
//     }
//
//     setState(() {
//       isLoading = true;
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
//       var response = await http.post(
//         Uri.parse(baseUrl + "/modify_task_schedule"),
//         body: {
//           'uid': uid,
//           'task_id': pendingTaskId!,
//           'new_due_date': pendingNewDate!,
//           'new_start_time': pendingNewStartTime ?? '',
//           'new_end_time': pendingNewEndTime ?? '',
//         },
//       );
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         String successMessage =
//             'Successfully updated "${data['task_name']}".\n'
//             'New date: ${data['new_due_date']}\n'
//             'New study time: ${showSessionTime(
//           data['new_start_time']?.toString(),
//           data['new_end_time']?.toString(),
//         )}';
//
//         setState(() {
//
//           clearPendingDetails();
//
//           messages.add({
//             'sender': 'ai',
//             'message': successMessage,
//           });
//         });
//
//       } else {
//
//         throw Exception(
//           data['message'] ?? 'Unable to update task schedule',
//         );
//       }
//
//     } catch (e) {
//
//       addAIMessage(
//         'Error: ${e.toString().replaceFirst('Exception: ', '')}',
//       );
//
//     } finally {
//
//       if (mounted) {
//         setState(() {
//           isLoading = false;
//         });
//
//         scrollToBottom();
//       }
//     }
//   }
//
//   // Clear proposed changes
//   void clearPendingDetails() {
//
//     pendingTaskId = null;
//     pendingTaskName = null;
//     pendingSubjectName = null;
//
//     pendingOldDate = null;
//     pendingNewDate = null;
//
//     pendingOldStartTime = null;
//     pendingOldEndTime = null;
//
//     pendingNewStartTime = null;
//     pendingNewEndTime = null;
//   }
//
//   // Cancel proposed changes
//   void cancelTaskChange() {
//
//     setState(() {
//
//       clearPendingDetails();
//
//       messages.add({
//         'sender': 'ai',
//         'message': 'Okay! Your timetable has not been changed.',
//       });
//     });
//
//     scrollToBottom();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//
//       appBar: AppBar(
//         title: const Text('AI Study Assistant'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//
//       body: Column(
//         children: [
//
//           // Chat messages
//           Expanded(
//             child: ListView.builder(
//               controller: scrollController,
//               padding: const EdgeInsets.all(12),
//               itemCount: messages.length,
//
//               itemBuilder: (context, index) {
//
//                 String sender = messages[index]['sender']!;
//                 String message = messages[index]['message']!;
//
//                 bool isUser = sender == 'user';
//
//                 return Align(
//
//                   alignment: isUser
//                       ? Alignment.centerRight
//                       : Alignment.centerLeft,
//
//                   child: Container(
//
//                     constraints: BoxConstraints(
//                       maxWidth:
//                       MediaQuery.of(context).size.width * 0.75,
//                     ),
//
//                     margin: const EdgeInsets.symmetric(
//                       vertical: 6,
//                     ),
//
//                     padding: const EdgeInsets.all(12),
//
//                     decoration: BoxDecoration(
//                       color: isUser
//                           ? Colors.blue
//                           : Colors.grey.shade200,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//
//                     child: Text(
//                       message,
//                       style: TextStyle(
//                         color: isUser
//                             ? Colors.white
//                             : Colors.black,
//                         fontSize: 15,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           // Task modification confirmation panel
//           if (pendingTaskId != null)
//
//             Container(
//               width: double.infinity,
//               margin: const EdgeInsets.all(10),
//               padding: const EdgeInsets.all(14),
//
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade50,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: Colors.blue.shade200,
//                 ),
//               ),
//
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   const Text(
//                     'Confirm Timetable Changes',
//                     style: TextStyle(
//                       fontSize: 17,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   Text('Task: $pendingTaskName'),
//
//                   Text('Subject: $pendingSubjectName'),
//
//                   const Divider(),
//
//                   const Text(
//                     'Current Schedule',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   Text('Date: $pendingOldDate'),
//
//                   Text(
//                     'Time: ${showSessionTime(
//                       pendingOldStartTime,
//                       pendingOldEndTime,
//                     )}',
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   const Text(
//                     'Proposed Schedule',
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//
//                   Text('Date: $pendingNewDate'),
//
//                   Text(
//                     'Time: ${showSessionTime(
//                       pendingNewStartTime,
//                       pendingNewEndTime,
//                     )}',
//                   ),
//
//                   const SizedBox(height: 14),
//
//                   Row(
//                     children: [
//
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: isLoading
//                               ? null
//                               : cancelTaskChange,
//                           child: const Text('Cancel'),
//                         ),
//                       ),
//
//                       const SizedBox(width: 10),
//
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: isLoading
//                               ? null
//                               : confirmTaskChange,
//                           child: const Text('Confirm'),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//           // Loading indicator
//           if (isLoading)
//             const Padding(
//               padding: EdgeInsets.all(8),
//               child: LinearProgressIndicator(),
//             ),
//
//           // Message input
//           Container(
//
//             padding: const EdgeInsets.all(10),
//             color: Colors.grey.shade100,
//
//             child: Row(
//               children: [
//
//                 Expanded(
//                   child: TextField(
//                     controller: messageController,
//                     enabled: !isLoading,
//                     maxLines: 3,
//                     minLines: 1,
//
//                     decoration: InputDecoration(
//                       hintText: 'Ask your study question...',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                       contentPadding:
//                       const EdgeInsets.symmetric(
//                         horizontal: 15,
//                         vertical: 10,
//                       ),
//                     ),
//
//                     onSubmitted: (_) => sendMessage(),
//                   ),
//                 ),
//
//                 const SizedBox(width: 8),
//
//                 IconButton(
//                   onPressed: isLoading ? null : sendMessage,
//                   icon: const Icon(Icons.send),
//                   color: Colors.blue,
//                   iconSize: 30,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     messageController.dispose();
//     scrollController.dispose();
//     super.dispose();
//   }
// }













import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AIChatbot extends StatefulWidget {
  const AIChatbot({super.key});

  @override
  State<AIChatbot> createState() => _AIChatbotState();
}

class _AIChatbotState extends State<AIChatbot> {
  TextEditingController messageController = TextEditingController();
  ScrollController scrollController = ScrollController();

  List<Map<String, String>> messages = [];

  bool isLoading = false;

  // Pending task modification details
  String? pendingTaskId;
  String? pendingTaskName;
  String? pendingSubjectName;

  String? pendingOldDate;
  String? pendingNewDate;

  String? pendingOldStartTime;
  String? pendingOldEndTime;

  String? pendingNewStartTime;
  String? pendingNewEndTime;

  // ---------- userhome.dart palette ----------
  static const Color _primary = Color(0xFF059669);
  static const Color _primaryDark = Color(0xFF064E3B);
  static const Color _bg = Color(0xFFF6F9F8);
  static const Color _textDark = Color(0xFF16221E);
  static const Color _textGrey = Color(0xFF7B8A85);
  static const Color _border = Color(0xFFE9F0ED);

  @override
  void initState() {
    super.initState();
    loadChatHistory();
  }

  // Load previous conversation
  Future<void> loadChatHistory() async {
    setState(() => isLoading = true);

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      var response = await http.post(
        Uri.parse(baseUrl + "/view_ai_chat"),
        body: {'uid': uid},
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        List<dynamic> chatData = data['message'];
        List<Map<String, String>> loadedMessages = [];

        for (var item in chatData) {
          loadedMessages.add({
            'sender': item['sender'].toString(),
            'message': item['message'].toString(),
          });
        }

        if (loadedMessages.isEmpty) {
          loadedMessages.add({
            'sender': 'ai',
            'message':
            'Hello! I am your AI Study Assistant. Ask me anything about your studies.',
          });
        }

        if (mounted) {
          setState(() => messages = loadedMessages);
        }
      } else {
        throw Exception(data['message'] ?? 'Unable to load chat history');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          messages = [
            {
              'sender': 'ai',
              'message':
              'Hello! I am your AI Study Assistant. Ask me anything about your studies.',
            }
          ];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Chat history could not be loaded: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
        scrollToBottom();
      }
    }
  }

  // Scroll to latest message
  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Add AI response
  void addAIMessage(String text) {
    if (!mounted) return;

    setState(() {
      messages.add({'sender': 'ai', 'message': text});
    });

    scrollToBottom();
  }

  // Display a readable session time
  String showSessionTime(String? start, String? end) {
    if (start == null || end == null || start.isEmpty || end.isEmpty) {
      return 'Not scheduled';
    }
    return '$start - $end';
  }

  // Send student message
  Future<void> sendMessage() async {
    String text = messageController.text.trim();

    if (text.isEmpty || isLoading) return;

    messageController.clear();

    setState(() {
      messages.add({'sender': 'user', 'message': text});
      isLoading = true;
    });

    scrollToBottom();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      // Check whether the student wants to modify a task
      var scheduleResponse = await http.post(
        Uri.parse(baseUrl + "/prepare_task_schedule_change"),
        body: {'uid': uid, 'message': text},
      );

      var scheduleData = jsonDecode(scheduleResponse.body);

      if (scheduleResponse.statusCode != 200) {
        throw Exception('Unable to process schedule request');
      }

      // Normal study question
      if (scheduleData['status'] == 'not_reschedule') {
        var response = await http.post(
          Uri.parse(baseUrl + "/add_ai_chat"),
          body: {'uid': uid, 'message': text},
        );

        var data = jsonDecode(response.body);

        if (response.statusCode == 200 && data['status'] == 'ok') {
          addAIMessage(data['ai_message'].toString());
        } else {
          throw Exception(data['message'] ?? 'Unable to get AI response');
        }
      }

      // AI needs clarification
      else if (scheduleData['status'] == 'clarification') {
        addAIMessage(scheduleData['message'].toString());
      }

      // AI identified the task and proposed modifications
      else if (scheduleData['status'] == 'confirmation_required') {
        setState(() {
          pendingTaskId = scheduleData['task_id'].toString();
          pendingTaskName = scheduleData['task_name'].toString();
          pendingSubjectName = scheduleData['subject_name'].toString();
          pendingOldDate = scheduleData['old_due_date'].toString();
          pendingNewDate = scheduleData['new_due_date'].toString();
          pendingOldStartTime =
              scheduleData['old_start_time']?.toString() ?? '';
          pendingOldEndTime = scheduleData['old_end_time']?.toString() ?? '';
          pendingNewStartTime =
              scheduleData['new_start_time']?.toString() ?? '';
          pendingNewEndTime = scheduleData['new_end_time']?.toString() ?? '';

          messages.add({
            'sender': 'ai',
            'message':
            'I found your task "$pendingTaskName" in "$pendingSubjectName". Please review the proposed timetable changes below.',
          });
        });

        scrollToBottom();
      } else {
        throw Exception(
            scheduleData['message'] ?? 'Unexpected response from server');
      }
    } catch (e) {
      addAIMessage('Error: ${e.toString().replaceFirst('Exception: ', '')}');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
        scrollToBottom();
      }
    }
  }

  // Confirm and save date and time changes
  Future<void> confirmTaskChange() async {
    if (pendingTaskId == null || pendingNewDate == null) return;

    setState(() => isLoading = true);

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      var response = await http.post(
        Uri.parse(baseUrl + "/modify_task_schedule"),
        body: {
          'uid': uid,
          'task_id': pendingTaskId!,
          'new_due_date': pendingNewDate!,
          'new_start_time': pendingNewStartTime ?? '',
          'new_end_time': pendingNewEndTime ?? '',
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'ok') {
        String successMessage =
            'Successfully updated "${data['task_name']}".\n'
            'New date: ${data['new_due_date']}\n'
            'New study time: ${showSessionTime(
          data['new_start_time']?.toString(),
          data['new_end_time']?.toString(),
        )}';

        setState(() {
          clearPendingDetails();
          messages.add({'sender': 'ai', 'message': successMessage});
        });
      } else {
        throw Exception(data['message'] ?? 'Unable to update task schedule');
      }
    } catch (e) {
      addAIMessage('Error: ${e.toString().replaceFirst('Exception: ', '')}');
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
        scrollToBottom();
      }
    }
  }

  // Clear proposed changes
  void clearPendingDetails() {
    pendingTaskId = null;
    pendingTaskName = null;
    pendingSubjectName = null;
    pendingOldDate = null;
    pendingNewDate = null;
    pendingOldStartTime = null;
    pendingOldEndTime = null;
    pendingNewStartTime = null;
    pendingNewEndTime = null;
  }

  // Cancel proposed changes
  void cancelTaskChange() {
    setState(() {
      clearPendingDetails();
      messages.add({
        'sender': 'ai',
        'message': 'Okay! Your timetable has not been changed.',
      });
    });

    scrollToBottom();
  }

  // ---------- UI HELPERS ----------

  Widget _avatar(IconData icon, Color color) {
    return Container(
      height: 34,
      width: 34,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }

  Widget _buildMessage(Map<String, String> msg) {
    final bool isUser = msg['sender'] == 'user';
    final String text = msg['message'] ?? '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment:
        isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) _avatar(Icons.smart_toy_rounded, _primary),
          if (!isUser) const SizedBox(width: 8),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.72,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isUser ? _primary : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF16221E).withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: isUser ? Colors.white : _textDark,
                  fontSize: 15,
                  height: 1.35,
                ),
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 8),
          if (isUser) _avatar(Icons.person_rounded, const Color(0xFF64748B)),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 68,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: _textGrey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationPanel() {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 280),
      child: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _primary.withOpacity(0.06),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _primary.withOpacity(0.22)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.event_available_rounded,
                    color: _primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Confirm Timetable Changes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _primaryDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _infoRow('Task', pendingTaskName ?? '-'),
              _infoRow('Subject', pendingSubjectName ?? '-'),
              const Divider(height: 22, color: _border),
              const Text(
                'Current Schedule',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
              _infoRow('Date', pendingOldDate ?? '-'),
              _infoRow(
                'Time',
                showSessionTime(pendingOldStartTime, pendingOldEndTime),
              ),
              const SizedBox(height: 10),
              const Text(
                'Proposed Schedule',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: _primary,
                ),
              ),
              _infoRow('Date', pendingNewDate ?? '-'),
              _infoRow(
                'Time',
                showSessionTime(pendingNewStartTime, pendingNewEndTime),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: isLoading ? null : cancelTaskChange,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _primary,
                        side: const BorderSide(color: _primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : confirmTaskChange,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Confirm'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16221E).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: messageController,
                enabled: !isLoading,
                maxLines: 3,
                minLines: 1,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Ask your study question...',
                  hintStyle: const TextStyle(
                    color: _textGrey,
                    fontSize: 14,
                  ),
                  filled: true,
                  fillColor: _bg,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: _primary, width: 1.4),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: isLoading ? null : sendMessage,
              child: Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: isLoading ? Colors.grey.shade300 : _primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: Colors.white,
                  size: 22,
                ),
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
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: _textDark,
        centerTitle: true,
        title: const Text(
          'AI Study Assistant',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 16,
              ),
              itemCount: messages.length,
              itemBuilder: (context, index) => _buildMessage(messages[index]),
            ),
          ),

          // Task modification confirmation panel
          if (pendingTaskId != null) _buildConfirmationPanel(),

          // Loading indicator
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: LinearProgressIndicator(
                minHeight: 3,
                color: _primary,
                backgroundColor: _border,
              ),
            ),

          // Message input
          _buildInputBar(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}