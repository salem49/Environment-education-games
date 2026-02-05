import 'package:flutter/material.dart';
import 'dart:math' as math;
// ⭐ JEU ORIGINAL (CONSERVÉ)
class GameScreen extends StatefulWidget {
  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int currentLevel = 1;
  int score = 0;
  int plasticCollected = 0;
  int treesPlanted = 0;
  bool gameStarted = false;

  final List<Map<String, dynamic>> levels = [
    {
      'title': 'الشاطئ الملوث',
      'subtitle': 'تنظيف الشاطئ من النفايات البلاستيكية',
      'goal': 10,
      'education': 'التوعية بمشكلة البلاستيك والتلوث البحري'
    },
    {
      'title': 'الغابة المتدهورة',
      'subtitle': 'زراعة الأشجار واستعادة التنوع البيولوجي',
      'goal': 8,
      'education': 'أهمية الغابات للحد من تغير المناخ'
    },
    {
      'title': 'المدينة الإيكولوجية',
      'subtitle': 'تحويل المدينة إلى مدينة إيكولوجية',
      'goal': 12,
      'education': 'أهمية الطاقة المتجددة وفرز النفايات'
    },
    {
      'title': 'بحار ومحيطات نظيفة',
      'subtitle': 'تنظيف المحيطات وحماية الحياة البحرية',
      'goal': 15,
      'education': 'تأثير البلاستيك على الحياة البحرية'
    },
  ];

  void startGame() {
    setState(() {
      gameStarted = true;
      score = 0;
      plasticCollected = 0;
      treesPlanted = 0;
      currentLevel = 1;
    });
  }

  void collectItem() {
    setState(() {
      if (currentLevel == 1 || currentLevel == 4) {
        plasticCollected++;
      } else if (currentLevel == 2) {
        treesPlanted++;
      } else {
        score += 10;
      }

      score += 10;

      if ((currentLevel == 1 || currentLevel == 4) && plasticCollected >= levels[currentLevel-1]['goal']) {
        _showLevelCompleteDialog();
      } else if (currentLevel == 2 && treesPlanted >= levels[currentLevel-1]['goal']) {
        _showLevelCompleteDialog();
      } else if (currentLevel == 3 && score >= 120) {
        _showLevelCompleteDialog();
      }
    });
  }

  void _showLevelCompleteDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('مبروك!', textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('لقد أكملت ${levels[currentLevel-1]['title']}'),
              SizedBox(height: 10),
              Text(levels[currentLevel-1]['education'],
                  textAlign: TextAlign.center,
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          actions: [
            if (currentLevel < levels.length)
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  setState(() {
                    currentLevel++;
                    plasticCollected = 0;
                    treesPlanted = 0;
                  });
                },
                child: Text('المستوى التالي'),
              ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  gameStarted = false;
                });
              },
              child: Text('القائمة الرئيسية'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGameEnvironment() {
    switch (currentLevel) {
      case 1: // Beach
        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.blue.shade300, Colors.blue.shade700],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.yellow.shade200,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
              ),
            ),
            ...List.generate(10 - plasticCollected, (index) =>
                Positioned(
                  bottom: 40 + (index * 20) % 100,
                  left: 100 + (index * 50) % 250,
                  child: GestureDetector(
                    onTap: collectItem,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.7),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.delete, color: Colors.white, size: 20),
                    ),
                  ),
                ),
            ),
          ],
        );

      case 2: // Forest
        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.green.shade300, Colors.green.shade800],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 100,
                color: Colors.brown.shade600,
              ),
            ),
            ...List.generate(8, (index) =>
                Positioned(
                  bottom: 20,
                  left: 20 + (index * 40),
                  child: GestureDetector(
                    onTap: index < treesPlanted ? null : collectItem,
                    child: Container(
                      width: 30,
                      height: index < treesPlanted ? 60 : 30,
                      decoration: BoxDecoration(
                        color: index < treesPlanted ? Colors.green : Colors.brown,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: index < treesPlanted
                          ? Icon(Icons.park, color: Colors.white, size: 25)
                          : Icon(Icons.eco, color: Colors.white, size: 20),
                    ),
                  ),
                ),
            ),
          ],
        );

      default: // Other levels
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.blue.shade100, Colors.green.shade100],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.construction, size: 50),
                Text('المستوى قيد التطوير'),
                SizedBox(height: 20),
                Text('اضغط لجميع النقاط'),
                ElevatedButton(
                  onPressed: collectItem,
                  child: Text('جمع النقاط'),
                ),
              ],
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('البطل البيئي'),
        backgroundColor: Colors.green,
      ),
      body: gameStarted ? Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            color: Colors.green.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('المستوى: $currentLevel'),
                Text('النقاط: $score'),
                if (currentLevel == 1 || currentLevel == 4)
                  Text('البلاستيك: $plasticCollected'),
                if (currentLevel == 2)
                  Text('الأشجار: $treesPlanted'),
              ],
            ),
          ),
          Expanded(child: _buildGameEnvironment()),
          Container(
            padding: EdgeInsets.all(15),
            color: Colors.blue.shade50,
            child: Text(
              levels[currentLevel-1]['education'],
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => gameStarted = false),
                  child: Text('خروج'),
                ),
                ElevatedButton(
                  onPressed: collectItem,
                  child: Text(currentLevel == 1 || currentLevel == 4
                      ? 'جمع البلاستيك'
                      : currentLevel == 2
                      ? 'زرع شجرة'
                      : 'تحسين المدينة'),
                ),
              ],
            ),
          ),
        ],
      ) : Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.green.shade100, Colors.blue.shade100],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.eco, size: 100, color: Colors.green),
              SizedBox(height: 20),
              Text(
                'البطل البيئي',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: startGame,
                child: Text('بدء اللعبة', style: TextStyle(fontSize: 20)),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Text('مراحل اللعبة:', style: TextStyle(fontSize: 18)),
                    ...levels.map((level) => ListTile(
                      leading: Icon(Icons.star, color: Colors.green),
                      title: Text(level['title']),
                    )).toList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}