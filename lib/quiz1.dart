import 'package:akhtibar_app/question.dart';

class Quiz1 {
  int questionNumber = 0;
  List<Question> _question = [
    Question(
      textQuestion: "عدد الكواكب  في المجموعة الشمسية هي ثمانية كواكب",
      imagePath: 'images/image-1.jpg',
      answer: false,
    ),
    Question(
      textQuestion: "القطط هي حيوانات لاحمة",
      imagePath: 'images/image-2.jpg',
      answer: true,
    ),
    Question(
      textQuestion: "الصين موجودة في القارة الأفريقية",
      imagePath: 'images/image-3.jpg',
      answer: false,
    ),
    Question(
      textQuestion: "الأرض مسطحة وليست كروية",
      imagePath: 'images/image-4.jpg',
      answer: false,
    ),
    Question(
      textQuestion: " يستطيع الانسان البقاء على قيد الحياة بدون أكل اللحوم",
      imagePath: 'images/image-5.jpg',
      answer: true,
    ),
    Question(
      textQuestion: "الشمس تدور حول الارض والارض تدور حول القمر",
      imagePath: 'images/image-6.jpg',
      answer: false,
    ),
    Question(
      textQuestion: "الحيوانات لا تشعر بالألم مثل البشر",
      imagePath: 'images/image-7.jpg',
      answer: false,
    ),
  ];
  nextQuestion() {
    if (questionNumber < _question.length - 1) {
      questionNumber++;
    }
  }
  getTextQuestion() {
    return _question[questionNumber].textQuestion;
  }
  getImagePath() {
    return _question[questionNumber].imagePath;
  }
  getAnswer() {
    return _question[questionNumber].answer;
  }
  isFinished() {
    if (questionNumber >= _question.length - 1) {
      return true;
    } else {
      return false;
    }
  }
  reset() {
    questionNumber = 0;
  }
}