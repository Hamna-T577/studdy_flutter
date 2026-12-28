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
//   // Store proposed task details
//   String? pendingTaskId;
//   String? pendingTaskName;
//   String? pendingOldDate;
//   String? pendingNewDate;
//
//   @override
//   void initState() {
//     super.initState();
//     loadChatHistory();
//   }
//
//   // Load previous chat messages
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
//           loadedMessages.add({
//             'sender': item['sender'].toString(),
//             'message': item['message'].toString(),
//           });
//         }
//
//         if (loadedMessages.isEmpty) {
//           loadedMessages.add({
//             'sender': 'ai',
//             'message': 'Hello! I am your AI Study Assistant. Ask me anything about your studies.'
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
//             data['message'] ?? 'Unable to load chat history'
//         );
//       }
//
//     } catch (e) {
//
//       if (mounted) {
//         setState(() {
//           messages = [
//             {
//               'sender': 'ai',
//               'message': 'Hello! I am your AI Study Assistant. Ask me anything about your studies.'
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
//   // Add AI message to chat
//   void addAIMessage(String text) {
//
//     if (!mounted) return;
//
//     setState(() {
//       messages.add({
//         'sender': 'ai',
//         'message': text
//       });
//     });
//
//     scrollToBottom();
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
//         'message': text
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
//       // First check whether the student wants to reschedule a task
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
//       // Normal study question: send to regular Gemini chatbot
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
//           addAIMessage(data['ai_message'].toString());
//
//         } else {
//
//           throw Exception(
//               data['message'] ?? 'Unable to get AI response'
//           );
//         }
//       }
//
//       // Gemini needs clarification
//       else if (scheduleData['status'] == 'clarification') {
//
//         addAIMessage(
//             scheduleData['message'].toString()
//         );
//       }
//
//       // Gemini identified a task and proposed a date
//       else if (scheduleData['status'] ==
//           'confirmation_required') {
//
//         setState(() {
//
//           pendingTaskId = scheduleData['task_id'].toString();
//           pendingTaskName = scheduleData['task_name'].toString();
//           pendingOldDate = scheduleData['old_due_date'].toString();
//           pendingNewDate = scheduleData['new_due_date'].toString();
//
//           messages.add({
//             'sender': 'ai',
//             'message':
//             'I found your task "${pendingTaskName!}" in the subject "${scheduleData['subject_name']}". Please review the proposed date below.'
//           });
//         });
//
//         scrollToBottom();
//       }
//
//       else {
//
//         throw Exception(
//             scheduleData['message'] ?? 'Unexpected response from server'
//         );
//       }
//
//     } catch (e) {
//
//       addAIMessage(
//           'Error: ${e.toString().replaceFirst('Exception: ', '')}'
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
//   // Confirm task rescheduling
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
//         },
//       );
//
//       var data = jsonDecode(response.body);
//
//       if (response.statusCode == 200 &&
//           data['status'] == 'ok') {
//
//         String successMessage =
//             'Successfully rescheduled "${data['task_name']}" to ${data['new_due_date']}.';
//
//         setState(() {
//
//           // Clear pending proposal
//           pendingTaskId = null;
//           pendingTaskName = null;
//           pendingOldDate = null;
//           pendingNewDate = null;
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
//             data['message'] ?? 'Unable to update task'
//         );
//       }
//
//     } catch (e) {
//
//       addAIMessage(
//           'Error: ${e.toString().replaceFirst('Exception: ', '')}'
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
//   // Cancel task rescheduling
//   void cancelTaskChange() {
//
//     setState(() {
//
//       pendingTaskId = null;
//       pendingTaskName = null;
//       pendingOldDate = null;
//       pendingNewDate = null;
//
//       messages.add({
//         'sender': 'ai',
//         'message': 'Okay! Your task has not been changed.'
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
//
//                       color: isUser
//                           ? Colors.blue
//                           : Colors.grey.shade200,
//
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
//           // Task rescheduling confirmation
//           if (pendingTaskId != null)
//             Container(
//               width: double.infinity,
//               margin: const EdgeInsets.all(10),
//               padding: const EdgeInsets.all(14),
//
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade50,
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(color: Colors.blue.shade200),
//               ),
//
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   const Text(
//                     'Confirm Task Rescheduling',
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
//                   Text('Current due date: $pendingOldDate'),
//
//                   Text('New due date: $pendingNewDate'),
//
//                   const SizedBox(height: 12),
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
//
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
//
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//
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

  @override
  void initState() {
    super.initState();
    loadChatHistory();
  }

  // Load previous conversation
  Future<void> loadChatHistory() async {

    setState(() {
      isLoading = true;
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
        Uri.parse(baseUrl + "/view_ai_chat"),
        body: {
          'uid': uid,
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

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
          setState(() {
            messages = loadedMessages;
          });
        }

      } else {
        throw Exception(
          data['message'] ?? 'Unable to load chat history',
        );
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
          SnackBar(
            content: Text('Chat history could not be loaded: $e'),
          ),
        );
      }

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });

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
      messages.add({
        'sender': 'ai',
        'message': text,
      });
    });

    scrollToBottom();
  }

  // Display a readable session time
  String showSessionTime(String? start, String? end) {

    if (start == null || end == null ||
        start.isEmpty || end.isEmpty) {
      return 'Not scheduled';
    }

    return '$start - $end';
  }

  // Send student message
  Future<void> sendMessage() async {

    String text = messageController.text.trim();

    if (text.isEmpty || isLoading) {
      return;
    }

    messageController.clear();

    setState(() {

      messages.add({
        'sender': 'user',
        'message': text,
      });

      isLoading = true;
    });

    scrollToBottom();

    try {

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      String baseUrl = prefs.getString('ip') ?? '';
      String uid = prefs.getString('uid') ?? '';

      if (baseUrl.isEmpty || uid.isEmpty) {
        throw Exception('Student ID or server IP not found');
      }

      // Check whether the student wants to modify a task
      var scheduleResponse = await http.post(
        Uri.parse(baseUrl + "/prepare_task_schedule_change"),
        body: {
          'uid': uid,
          'message': text,
        },
      );

      var scheduleData = jsonDecode(scheduleResponse.body);

      if (scheduleResponse.statusCode != 200) {
        throw Exception('Unable to process schedule request');
      }

      // Normal study question
      if (scheduleData['status'] == 'not_reschedule') {

        var response = await http.post(
          Uri.parse(baseUrl + "/add_ai_chat"),
          body: {
            'uid': uid,
            'message': text,
          },
        );

        var data = jsonDecode(response.body);

        if (response.statusCode == 200 &&
            data['status'] == 'ok') {

          addAIMessage(
            data['ai_message'].toString(),
          );

        } else {

          throw Exception(
            data['message'] ?? 'Unable to get AI response',
          );
        }
      }

      // AI needs clarification
      else if (scheduleData['status'] == 'clarification') {

        addAIMessage(
          scheduleData['message'].toString(),
        );
      }

      // AI identified the task and proposed modifications
      else if (scheduleData['status'] == 'confirmation_required') {

        setState(() {

          pendingTaskId = scheduleData['task_id'].toString();

          pendingTaskName =
              scheduleData['task_name'].toString();

          pendingSubjectName =
              scheduleData['subject_name'].toString();

          pendingOldDate =
              scheduleData['old_due_date'].toString();

          pendingNewDate =
              scheduleData['new_due_date'].toString();

          pendingOldStartTime =
              scheduleData['old_start_time']?.toString() ?? '';

          pendingOldEndTime =
              scheduleData['old_end_time']?.toString() ?? '';

          pendingNewStartTime =
              scheduleData['new_start_time']?.toString() ?? '';

          pendingNewEndTime =
              scheduleData['new_end_time']?.toString() ?? '';

          messages.add({
            'sender': 'ai',
            'message':
            'I found your task "$pendingTaskName" in "$pendingSubjectName". Please review the proposed timetable changes below.',
          });
        });

        scrollToBottom();
      }

      else {

        throw Exception(
          scheduleData['message'] ??
              'Unexpected response from server',
        );
      }

    } catch (e) {

      addAIMessage(
        'Error: ${e.toString().replaceFirst('Exception: ', '')}',
      );

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });

        scrollToBottom();
      }
    }
  }

  // Confirm and save date and time changes
  Future<void> confirmTaskChange() async {

    if (pendingTaskId == null || pendingNewDate == null) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      SharedPreferences prefs =
      await SharedPreferences.getInstance();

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

      if (response.statusCode == 200 &&
          data['status'] == 'ok') {

        String successMessage =
            'Successfully updated "${data['task_name']}".\n'
            'New date: ${data['new_due_date']}\n'
            'New study time: ${showSessionTime(
          data['new_start_time']?.toString(),
          data['new_end_time']?.toString(),
        )}';

        setState(() {

          clearPendingDetails();

          messages.add({
            'sender': 'ai',
            'message': successMessage,
          });
        });

      } else {

        throw Exception(
          data['message'] ?? 'Unable to update task schedule',
        );
      }

    } catch (e) {

      addAIMessage(
        'Error: ${e.toString().replaceFirst('Exception: ', '')}',
      );

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });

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

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('AI Study Assistant'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [

          // Chat messages
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,

              itemBuilder: (context, index) {

                String sender = messages[index]['sender']!;
                String message = messages[index]['message']!;

                bool isUser = sender == 'user';

                return Align(

                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(

                    constraints: BoxConstraints(
                      maxWidth:
                      MediaQuery.of(context).size.width * 0.75,
                    ),

                    margin: const EdgeInsets.symmetric(
                      vertical: 6,
                    ),

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: isUser
                          ? Colors.blue
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Text(
                      message,
                      style: TextStyle(
                        color: isUser
                            ? Colors.white
                            : Colors.black,
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Task modification confirmation panel
          if (pendingTaskId != null)

            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue.shade200,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    'Confirm Timetable Changes',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('Task: $pendingTaskName'),

                  Text('Subject: $pendingSubjectName'),

                  const Divider(),

                  const Text(
                    'Current Schedule',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text('Date: $pendingOldDate'),

                  Text(
                    'Time: ${showSessionTime(
                      pendingOldStartTime,
                      pendingOldEndTime,
                    )}',
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Proposed Schedule',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),

                  Text('Date: $pendingNewDate'),

                  Text(
                    'Time: ${showSessionTime(
                      pendingNewStartTime,
                      pendingNewEndTime,
                    )}',
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [

                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading
                              ? null
                              : cancelTaskChange,
                          child: const Text('Cancel'),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : confirmTaskChange,
                          child: const Text('Confirm'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          // Loading indicator
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(8),
              child: LinearProgressIndicator(),
            ),

          // Message input
          Container(

            padding: const EdgeInsets.all(10),
            color: Colors.grey.shade100,

            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: messageController,
                    enabled: !isLoading,
                    maxLines: 3,
                    minLines: 1,

                    decoration: InputDecoration(
                      hintText: 'Ask your study question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                    ),

                    onSubmitted: (_) => sendMessage(),
                  ),
                ),

                const SizedBox(width: 8),

                IconButton(
                  onPressed: isLoading ? null : sendMessage,
                  icon: const Icon(Icons.send),
                  color: Colors.blue,
                  iconSize: 30,
                ),
              ],
            ),
          ),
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
