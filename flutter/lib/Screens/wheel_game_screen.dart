import 'package:flutter/material.dart';
import 'dart:math' as math;

class WheelGameScreen extends StatefulWidget {
  @override
  _WheelGameScreenState createState() => _WheelGameScreenState();
}

class _WheelGameScreenState extends State<WheelGameScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  double _rotation = 0.0;
  int _score = 0;
  int _currentPoints = 0;
  bool _isSpinning = false;
  bool _showQuestion = false;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'ما هو أكبر مصدر للتلوث البلاستيكي في المحيطات؟',
      'options': ['الأكياس البلاستيكية', 'زجاجات المياه', 'شباك الصيد', 'المواد الغذائية'],
      'correctAnswer': 2,
      'points': 20
    },
    {
      'question': 'أي من هذه الطاقة متجددة؟',
      'options': ['الفحم', 'النفط', 'الطاقة الشمسية', 'الغاز الطبيعي'],
      'correctAnswer': 2,
      'points': 15
    },
    {
      'question': 'ما هي أفضل طريقة لتقليل النفايات؟',
      'options': ['الحرق', 'الطمر', 'إعادة التدوير', 'التسميد'],
      'correctAnswer': 2,
      'points': 25
    },
    {
      'question': 'كم سنة يستغرق تحلل الزجاجة البلاستيكية؟',
      'options': ['10 سنوات', '50 سنة', '100 سنة', '450 سنة'],
      'correctAnswer': 3,
      'points': 30
    },
    {
      'question': 'أي من هذه الحيوانات مهدد بالانقراض بسبب التغير المناخي؟',
      'options': ['الدب القطبي', 'الفيل', 'الأسد', 'الحصان'],
      'correctAnswer': 0,
      'points': 20
    },
  ];

  Map<String, dynamic>? _currentQuestion;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.decelerate,
    );

    _controller.addListener(() {
      setState(() {
        _rotation = _animation.value * 2 * 3.14159 * 5;
      });
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _onSpinComplete();
      }
    });
  }

  void _spinWheel() {
    if (_isSpinning) return;

    setState(() {
      _isSpinning = true;
      _showQuestion = false;
      _currentPoints = 0;
    });

    _controller.reset();
    _animation = Tween<double>(
      begin: 0,
      end: 1 + math.Random().nextDouble(),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.decelerate,
    ));

    _controller.forward();
  }

  void _onSpinComplete() {
    setState(() {
      _isSpinning = false;
      _currentPoints = math.Random().nextInt(46) + 5;
      _currentQuestion = _questions[math.Random().nextInt(_questions.length)];

      Future.delayed(Duration(milliseconds: 1000), () {
        setState(() {
          _showQuestion = true;
        });
      });
    });
  }

  void _answerQuestion(int answerIndex) {
    if (_currentQuestion == null) return;

    bool isCorrect = answerIndex == _currentQuestion!['correctAnswer'];

    if (isCorrect) {
      setState(() {
        _score += _currentPoints;
      });

      _showResultDialog('صحيح! 🎉', 'لقد ربحت ${_currentPoints} نقطة');
    } else {
      _showResultDialog('خطأ! 😔', 'الجواب الصحيح: ${_currentQuestion!['options'][_currentQuestion!['correctAnswer']]}');
    }
  }

  void _showResultDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title, textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, textAlign: TextAlign.center),
              SizedBox(height: 10),
              Text('النقاط الإجمالية: $_score',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  _showQuestion = false;
                });
              },
              child: Text('مواصلة اللعب'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWheel() {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.green, width: 4),
        gradient: RadialGradient(
          colors: [Colors.white, Colors.green.shade100],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Transform.rotate(
            angle: _rotation,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: SweepGradient(
                  colors: [
                    Colors.green,
                    Colors.blue,
                    Colors.orange,
                    Colors.red,
                    Colors.purple,
                    Colors.green,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -10,
            left: 140,
            child: Icon(Icons.arrow_drop_down, size: 40, color: Colors.red),
          ),
          Center(
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: Colors.green, width: 3),
              ),
              child: Icon(Icons.star, color: Colors.amber, size: 30),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionDialog() {
    if (_currentQuestion == null) return Container();

    return Dialog(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'سؤال بيئي 🎯',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            SizedBox(height: 15),
            Text(
              _currentQuestion!['question'],
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),
            ..._currentQuestion!['options'].asMap().entries.map((entry) {
              int index = entry.key;
              String option = entry.value;

              return Container(
                width: double.infinity,
                margin: EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  onPressed: () => _answerQuestion(index),
                  child: Text(option),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade50,
                    foregroundColor: Colors.blue.shade800,
                  ),
                ),
              );
            }).toList(),
            SizedBox(height: 10),
            Text(
              'نقاط محتملة: $_currentPoints',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لعبة الدوار والاسئلة'),
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(
              label: Text('النقاط: $_score', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.orange,
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade100, Colors.green.shade100],
          ),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'دوار الاسئلة البيئية',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
                ),
                SizedBox(height: 10),
                Text(
                  'أدر الدوار وأجب على الأسئلة لربح النقاط!',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                ),
                SizedBox(height: 30),
                _buildWheel(),
                SizedBox(height: 40),
                ElevatedButton.icon(
                  onPressed: _isSpinning ? null : _spinWheel,
                  icon: Icon(Icons.autorenew),
                  label: Text(_isSpinning ? 'الدوار يدور...' : 'أدر الدوار'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    textStyle: TextStyle(fontSize: 18),
                    backgroundColor: _isSpinning ? Colors.grey : Colors.blue,
                  ),
                ),
                SizedBox(height: 20),
                if (_currentPoints > 0 && !_showQuestion)
                  Text(
                    'ربحت $_currentPoints نقطة!',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange),
                  ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Card(
                      child: Padding(
                        padding: EdgeInsets.all(15),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'كيفية اللعب:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            SizedBox(height: 10),
                            Text('1. إضغط على "أدر الدوار"'),
                            Text('2. انتظر حتى يتوقف الدوار'),
                            Text('3. أجب على السؤال البيئي'),
                            Text('4. إربح النقاط!'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_showQuestion && _currentQuestion != null)
              Container(
                color: Colors.black54,
                child: Center(
                  child: _buildQuestionDialog(),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pop(); // Retour à l'écran précédent
        },
        child: Icon(Icons.home),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}