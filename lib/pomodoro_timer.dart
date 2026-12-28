
import 'dart:async';
import 'package:flutter/material.dart';

class PomodoroTimer extends StatefulWidget {
  const PomodoroTimer({super.key});

  @override
  State<PomodoroTimer> createState() => _PomodoroTimerState();
}

class _PomodoroTimerState extends State<PomodoroTimer> {

  static const int focusMinutes = 25;
  static const int shortBreakMinutes = 5;
  static const int longBreakMinutes = 15;

  Timer? timer;

  int remainingSeconds = focusMinutes * 60;

  int completedSessions = 0;

  int currentBreakMinutes = shortBreakMinutes;

  bool isRunning = false;
  bool isBreak = false;

  int get totalSeconds {
    return isBreak
        ? currentBreakMinutes * 60
        : focusMinutes * 60;
  }

  // Start timer
  void startTimer() {

    if (isRunning) return;

    setState(() {
      isRunning = true;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (Timer t) {

        if (!mounted) {
          t.cancel();
          return;
        }

        if (remainingSeconds > 0) {

          setState(() {
            remainingSeconds--;
          });

        } else {

          t.cancel();

          setState(() {

            isRunning = false;

            if (!isBreak) {

              // Focus session completed
              completedSessions++;

              // Long break after every four focus sessions
              currentBreakMinutes =
              completedSessions % 4 == 0
                  ? longBreakMinutes
                  : shortBreakMinutes;

              isBreak = true;

              remainingSeconds =
                  currentBreakMinutes * 60;

            } else {

              // Break completed, return to focus session
              isBreak = false;

              remainingSeconds =
                  focusMinutes * 60;
            }
          });

          showCompletionDialog();
        }
      },
    );
  }

  // Pause timer
  void pauseTimer() {

    timer?.cancel();

    setState(() {
      isRunning = false;
    });
  }

  // Reset current timer
  void resetTimer() {

    timer?.cancel();

    setState(() {

      isRunning = false;

      remainingSeconds =
      isBreak
          ? currentBreakMinutes * 60
          : focusMinutes * 60;
    });
  }

  // Show completion message
  void showCompletionDialog() {

    String title = isBreak
        ? 'Break Completed!'
        : 'Focus Session Completed!';

    String message = isBreak
        ? 'Great! You are refreshed. Start your next study session.'
        : completedSessions % 4 == 0
        ? 'Excellent work! You completed four focus sessions. Take a 15-minute break.'
        : 'Well done! Take a ${currentBreakMinutes}-minute break.';

    showDialog(
      context: context,
      builder: (dialogContext) {

        return AlertDialog(

          title: Text(title),

          content: Text(message),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Convert seconds into MM:SS
  String formatTime(int seconds) {

    int minutes = seconds ~/ 60;
    int remaining = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remaining.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {

    double progress = totalSeconds > 0
        ? remainingSeconds / totalSeconds
        : 0;

    Color timerColor = isBreak
        ? Colors.green
        : Colors.blue;

    return Scaffold(

      appBar: AppBar(
        title: const Text('Pomodoro Study Timer'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const SizedBox(height: 20),

            // Timer title
            Text(
              isBreak
                  ? 'Break Time'
                  : 'Focus Time',

              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: timerColor,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              isBreak
                  ? 'Relax and refresh your mind.'
                  : 'Concentrate on your study task.',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            // Circular countdown timer
            SizedBox(
              height: 240,
              width: 240,

              child: Stack(
                alignment: Alignment.center,
                children: [

                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 13,
                      backgroundColor: Colors.grey.shade300,
                      color: timerColor,
                    ),
                  ),

                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      Icon(
                        isBreak
                            ? Icons.coffee
                            : Icons.menu_book,
                        size: 38,
                        color: timerColor,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        formatTime(remainingSeconds),
                        style: const TextStyle(
                          fontSize: 43,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        isRunning ? 'Running' : 'Paused',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // Start and pause buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton.icon(

                  onPressed: isRunning
                      ? pauseTimer
                      : startTimer,

                  icon: Icon(
                    isRunning
                        ? Icons.pause
                        : Icons.play_arrow,
                  ),

                  label: Text(
                    isRunning ? 'Pause' : 'Start',
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: timerColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                OutlinedButton.icon(

                  onPressed: resetTimer,

                  icon: const Icon(Icons.refresh),

                  label: const Text('Reset'),

                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Completed focus sessions
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 30,
                    ),

                    const SizedBox(width: 12),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          'Completed Focus Sessions',
                          style: TextStyle(
                            fontSize: 14,
                          ),
                        ),

                        Text(
                          '$completedSessions',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Pomodoro instructions
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'How Pomodoro Works',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            instructionRow(
              Icons.menu_book,
              'Study for 25 minutes',
            ),

            instructionRow(
              Icons.coffee,
              'Take a 5-minute break',
            ),

            instructionRow(
              Icons.repeat,
              'Repeat four focus sessions',
            ),

            instructionRow(
              Icons.self_improvement,
              'Take a 15-minute long break',
            ),

          ],
        ),
      ),
    );
  }

  // Instruction row
  Widget instructionRow(
      IconData icon,
      String title) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.blue,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(title),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}
