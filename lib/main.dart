import 'package:akhtibar_app/quiz1.dart';
import 'package:flutter/material.dart';

Quiz1 quiz1=Quiz1();
void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exam App',
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(backgroundColor: Colors.grey, title: const Text('Exam')),
        body: Padding(padding: const EdgeInsets.all(20.0), child: ExamPage()),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  List<Widget> results = [];
  int currentQuestionIndex = 0;
  bool ?userAnswer;
  int rightAnswersCount = 0;
  checkedAnswer(bool userAnswer) {
    if (quiz1.getAnswer()== userAnswer) {
                  setState(() {
                    rightAnswersCount++;
                    results.add(
                      Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Icon(Icons.check, color: Colors.green),
                      ),
                    );
                    quiz1.nextQuestion();
                  });
                } else {
                  setState(() {
                    results.add(
                      Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Icon(Icons.close, color: Colors.red),
                      ),
                    );
                    if (quiz1.isFinished()) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('انتهى الاختبار'),
                            content: Text('لقد أجبت بشكل صحيح على $rightAnswersCount من ${quiz1.questionNumber + 1} أسئلة.'),
                            actions: [
                              TextButton(
                                child: Text('إعادة الاختبار'),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  setState(() {
                                    quiz1.reset();
                                    results = [];
                                    rightAnswersCount = 0;
                                  });
                                },
                              ),
                            ],
                          );
                        },
                      );
                    } else
                    quiz1.nextQuestion();
                  });
                }
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: results),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(quiz1.getImagePath()),
              SizedBox(height: 20),
              Text(
               quiz1.getTextQuestion( ),
                style: TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: MaterialButton(
              onPressed: () {
                userAnswer=true;
                checkedAnswer(userAnswer!);
              },
              color: Colors.green,
              child: Text(
                'صح',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: MaterialButton(
              onPressed: () {
                userAnswer=false;
                checkedAnswer(userAnswer!);
              },
              color: Colors.red,
              child: Text(
                'غلط',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
