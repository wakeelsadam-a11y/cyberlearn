import 'package:flutter/material.dart';
import '../data/tools_data.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;

  void _answer(int choice) {
    if (_answered) return;
    setState(() {
      _selected = choice;
      _answered = true;
      if (choice == quizQuestions[_index].correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index < quizQuestions.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('النتيجة'),
        content: Text(
          'أجبت بشكل صحيح على $_score من ${quizQuestions.length}\n'
          '${_score >= 7 ? "ممتاز! 🎉" : _score >= 5 ? "جيد، واصل التعلم 💪" : "راجع الأدوات وحاول مرة أخرى 📚"}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('العودة'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _index = 0;
                _score = 0;
                _selected = null;
                _answered = false;
              });
            },
            child: const Text('إعادة'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = quizQuestions[_index];
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار ${_index + 1}/${quizQuestions.length}'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_index + 1) / quizQuestions.length,
            ),
            const SizedBox(height: 24),
            Text(
              q.question,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...List.generate(q.options.length, (i) {
              final isCorrect = i == q.correctIndex;
              final isSelected = i == _selected;
              Color? color;
              if (_answered) {
                if (isCorrect) {
                  color = Colors.green.shade100;
                } else if (isSelected) {
                  color = Colors.red.shade100;
                }
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  tileColor: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  title: Text(q.options[i]),
                  trailing: _answered && isCorrect
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : _answered && isSelected
                          ? const Icon(Icons.cancel, color: Colors.red)
                          : null,
                  onTap: () => _answer(i),
                ),
              );
            }),
            if (_answered)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('💡 ${q.explanation}'),
              ),
            const Spacer(),
            FilledButton(
              onPressed: _answered ? _next : null,
              child: Text(
                _index < quizQuestions.length - 1 ? 'التالي' : 'عرض النتيجة',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
