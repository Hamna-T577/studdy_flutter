
import 'package:flutter/material.dart';

class PlayQuestion {

  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const PlayQuestion({
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
}

class PlaySpace extends StatefulWidget {

  const PlaySpace({super.key});

  @override
  State<PlaySpace> createState() => _PlaySpaceState();
}

class _PlaySpaceState extends State<PlaySpace> {

  // Questions for the game
  final List<PlayQuestion> questions = const [

    PlayQuestion(
      question: 'Which data type stores multiple items in Python?',
      options: [
        'Integer',
        'List',
        'Float',
        'Boolean'
      ],
      answerIndex: 1,
      explanation:
      'A List stores multiple items in an ordered and changeable collection.',
    ),

    PlayQuestion(
      question: 'Which keyword is used to define a function in Python?',
      options: [
        'function',
        'define',
        'def',
        'fun'
      ],
      answerIndex: 2,
      explanation:
      'The def keyword is used to create a function in Python.',
    ),

    PlayQuestion(
      question: 'Which data structure stores key-value pairs?',
      options: [
        'List',
        'Tuple',
        'Set',
        'Dictionary'
      ],
      answerIndex: 3,
      explanation:
      'A Dictionary stores information as key-value pairs.',
    ),

    PlayQuestion(
      question: 'Which command displays output in Python?',
      options: [
        'display()',
        'print()',
        'show()',
        'output()'
      ],
      answerIndex: 1,
      explanation:
      'The print() function displays output in Python.',
    ),

    PlayQuestion(
      question: 'What does CPU stand for?',
      options: [
        'Central Processing Unit',
        'Computer Personal Unit',
        'Central Program Utility',
        'Control Processing User'
      ],
      answerIndex: 0,
      explanation:
      'CPU stands for Central Processing Unit.',
    ),

    PlayQuestion(
      question: 'Which tool is used for version control?',
      options: [
        'Flutter',
        'Git',
        'Django',
        'HTML'
      ],
      answerIndex: 1,
      explanation:
      'Git is a version control system used to track code changes.',
    ),

    PlayQuestion(
      question: 'What is the usual Pomodoro focus duration in this project?',
      options: [
        '5 minutes',
        '10 minutes',
        '25 minutes',
        '60 minutes'
      ],
      answerIndex: 2,
      explanation:
      'The timer uses a 25-minute focus session.',
    ),

    PlayQuestion(
      question: 'Which language is commonly used with Flutter?',
      options: [
        'Java',
        'Dart',
        'PHP',
        'Ruby'
      ],
      answerIndex: 1,
      explanation:
      'Flutter applications are generally developed using Dart.',
    ),

    PlayQuestion(
      question: 'What is an algorithm?',
      options: [
        'A computer',
        'A programming language',
        'A set of steps to solve a problem',
        'A database'
      ],
      answerIndex: 2,
      explanation:
      'An algorithm is a sequence of steps used to solve a problem.',
    ),

    PlayQuestion(
      question: 'Which habit helps improve concentration?',
      options: [
        'Studying without breaks',
        'Avoiding sleep',
        'Taking planned breaks',
        'Using social media continuously'
      ],
      answerIndex: 2,
      explanation:
      'Planned breaks can help students refresh their minds.',
    ),
  ];

  int currentQuestion = 0;
  int score = 0;

  int? selectedAnswer;

  bool answered = false;
  bool gameFinished = false;

  // Check selected answer
  void checkAnswer(int index) {

    if (answered) return;

    setState(() {

      selectedAnswer = index;
      answered = true;

      if (index ==
          questions[currentQuestion].answerIndex) {

        score++;
      }
    });
  }

  // Move to next question
  void nextQuestion() {

    setState(() {

      if (currentQuestion < questions.length - 1) {

        currentQuestion++;

        selectedAnswer = null;
        answered = false;

      } else {

        gameFinished = true;
      }
    });
  }

  // Restart game
  void restartGame() {

    setState(() {

      currentQuestion = 0;
      score = 0;

      selectedAnswer = null;

      answered = false;
      gameFinished = false;
    });
  }

  // Get option background colour
  Color getOptionColor(int index) {

    if (!answered) {
      return Colors.white;
    }

    if (index ==
        questions[currentQuestion].answerIndex) {
      return Colors.green.shade100;
    }

    if (index == selectedAnswer) {
      return Colors.red.shade100;
    }

    return Colors.white;
  }

  // Build one answer option
  Widget buildOption(int index, String option) {

    return Card(
      color: getOptionColor(index),
      elevation: 1,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: answered &&
              index == questions[currentQuestion].answerIndex
              ? Colors.green
              : Colors.grey.shade300,
        ),
      ),

      child: InkWell(

        borderRadius: BorderRadius.circular(12),

        onTap: answered
            ? null
            : () => checkAnswer(index),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Row(
            children: [

              CircleAvatar(
                radius: 16,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  String.fromCharCode(65 + index),
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  option,
                  style: const TextStyle(
                    fontSize: 15,
                  ),
                ),
              ),

              if (answered &&
                  index == questions[currentQuestion].answerIndex)
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),

              if (answered &&
                  index == selectedAnswer &&
                  index != questions[currentQuestion].answerIndex)
                const Icon(
                  Icons.cancel,
                  color: Colors.red,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Result screen
  Widget buildResultScreen() {

    double percentage =
        (score / questions.length) * 100;

    String resultMessage;

    if (percentage >= 80) {
      resultMessage = 'Excellent! You are a Champion!';
    } else if (percentage >= 50) {
      resultMessage = 'Good work! Keep learning!';
    } else {
      resultMessage = 'Keep practising. You can improve!';
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.emoji_events,
              color: Colors.orange,
              size: 100,
            ),

            const SizedBox(height: 20),

            const Text(
              'Game Completed!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              '$score / ${questions.length}',
              style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),

            const Text(
              'Your Score',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              '${percentage.toStringAsFixed(0)}% Accuracy',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              resultMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: restartGame,

                icon: const Icon(Icons.refresh),

                label: const Text('Play Again'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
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

    if (gameFinished) {

      return Scaffold(
        appBar: AppBar(
          title: const Text('PlaySpace'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: buildResultScreen(),
      );
    }

    PlayQuestion question =
    questions[currentQuestion];

    return Scaffold(

      appBar: AppBar(
        title: const Text('PlaySpace - Brain Challenge'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Welcome
            const Text(
              'Welcome to PlaySpace!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Answer questions, earn points and challenge yourself.',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 25),

            // Score and question count
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [

                Text(
                  'Question ${currentQuestion + 1}/${questions.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      color: Colors.orange,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      'Score: $score',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: (currentQuestion + 1) /
                  questions.length,
              minHeight: 8,
              backgroundColor: Colors.grey.shade300,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 25),

            // Question card
            Card(
              elevation: 3,

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      'QUESTION',
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      question.question,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Choose your answer:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // Answer options
            ...List.generate(
              question.options.length,
                  (index) => buildOption(
                index,
                question.options[index],
              ),
            ),

            // Answer explanation
            if (answered) ...[

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: selectedAnswer ==
                      question.answerIndex
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      selectedAnswer ==
                          question.answerIndex
                          ? 'Correct Answer!'
                          : 'Incorrect Answer!',

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: selectedAnswer ==
                            question.answerIndex
                            ? Colors.green.shade800
                            : Colors.deepOrange,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(question.explanation),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: nextQuestion,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),

                  child: Text(
                    currentQuestion == questions.length - 1
                        ? 'View Result'
                        : 'Next Question',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
