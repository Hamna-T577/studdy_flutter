import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class MotiAvatarScreen extends StatefulWidget {
  const MotiAvatarScreen({super.key});

  @override
  State<MotiAvatarScreen> createState() => _MotiAvatarScreenState();
}

class _MotiAvatarScreenState extends State<MotiAvatarScreen> {
  final TextEditingController messageController =
  TextEditingController();

  String aiMessage = '';
  bool loading = false;

  Future<void> getMotivation() async {
    String studentMessage = messageController.text.trim();

    if (studentMessage.isEmpty) {
      studentMessage = 'Motivate me to study today.';
    }

    setState(() {
      loading = true;
      aiMessage = '';
    });

    try {
      SharedPreferences prefs =
      await SharedPreferences.getInstance();

      String? ip = prefs.getString('ip');
      String? uid = prefs.getString('uid');

      if (ip == null || uid == null) {
        throw Exception('Please login again.');
      }

      String baseUrl = ip.startsWith('http')
          ? ip
          : 'http://$ip:8000';

      Uri url = Uri.parse(baseUrl + "/add_ai_chat");

      String prompt = '''
You are MOTI, a friendly AI motivational study avatar.

The student's current feeling or request is:
$studentMessage

Give the student:
1. A positive and encouraging message.
2. One small study activity to complete today.
3. A friendly reminder to take breaks.
4. Motivation without making the student feel guilty.

Use simple English. Keep the response friendly and short.
''';

      var response = await http.post(
        url,
        body: {
          'uid': uid,
          'message': prompt,
        },
      );

      var data = jsonDecode(response.body);

      if (data['status'] == 'ok') {
        setState(() {
          aiMessage = data['ai_message'] ?? '';
        });
      } else {
        setState(() {
          aiMessage =
              data['message'] ?? 'Unable to get motivation.';
        });
      }
    } catch (e) {
      setState(() {
        aiMessage = 'Unable to connect to MOTI. Please try again.';
      });
    }

    setState(() {
      loading = false;
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MOTI - AI Motivational Avatar'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const CircleAvatar(
              radius: 65,
              backgroundColor: Colors.deepPurple,
              child: Icon(
                Icons.face_retouching_natural,
                color: Colors.white,
                size: 75,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Hi! I am MOTI',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              'Your personal AI study motivator',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: messageController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'How are you feeling today?',
                hintText: 'Example: I feel lazy to study...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: loading ? null : getMotivation,
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Motivate Me'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (loading)
              const CircularProgressIndicator(),

            if (aiMessage.isNotEmpty)
              Card(
                color: Colors.deepPurple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.favorite,
                        color: Colors.deepPurple,
                        size: 35,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'MOTI says:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        aiMessage,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}