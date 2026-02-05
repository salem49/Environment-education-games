import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';
import 'Screens/wheel_game_screen.dart';
import 'Screens/game_screen.dart';
import 'Screens/memory_game.dart';
import 'Screens/Image_classifierpage.dart';

void main() {
  runApp(EnvironmentalHeroApp());
}

class EnvironmentalHeroApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'البطل البيئي - Environmental Hero',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: MainMenuScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('البطل البيئي - Environmental Hero'),
        backgroundColor: Colors.green,
      ),
      body: Container(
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
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Environmental Hero',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800,
                ),
              ),
              SizedBox(height: 40),

              // BOUTON 1 - لعبة حماية البيئة
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => GameScreen()),
                  );
                },
                icon: Icon(Icons.gamepad),
                label: Text('لعبة حماية البيئة', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
              SizedBox(height: 20),

              // BOUTON 2 - لعبة الدوار والاسئلة
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WheelGameScreen()),
                  );
                },
                icon: Icon(Icons.casino),
                label: Text('لعبة الدوار والاسئلة', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
              SizedBox(height: 20),

              // BOUTON 3 - لعبة تنظيف الشاطئ
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BeachCleanGame()),
                  );
                },
                icon: Icon(Icons.beach_access),
                label: Text('لعبة تنظيف الشاطئ', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
              SizedBox(height: 20),

              // BOUTON 4 - لعبة الذاكرة
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MemoryGame()),
                  );
                },
                icon: Icon(Icons.memory),
                label: Text('لعبة الذاكرة', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
              SizedBox(height: 20),

              // ⭐⭐ NOUVEAU BOUTON - محادثة مع المساعد ⭐⭐
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ImageClassifierPage()),
                  );
                },
                icon: Icon(Icons.chat),
                label: Text('محادثة مع المساعد', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  backgroundColor: Colors.teal, // Couleur verte bleutée
                ),
              ),

              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Text(
                      'اختر نوع اللعبة:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.gamepad, color: Colors.green),
                      title: Text('لعبة حماية البيئة'),
                      subtitle: Text('4 مراحل لحماية البيئة'),
                    ),
                    ListTile(
                      leading: Icon(Icons.casino, color: Colors.blue),
                      title: Text('لعبة الدوار والاسئلة'),
                      subtitle: Text('دوار واحجية بيئية'),
                    ),
                    ListTile(
                      leading: Icon(Icons.beach_access, color: Colors.orange),
                      title: Text('لعبة تنظيف الشاطئ'),
                      subtitle: Text('تنظيف الشاطئ من النفايات'),
                    ),
                    ListTile(
                      leading: Icon(Icons.memory, color: Colors.purple),
                      title: Text('لعبة الذاكرة'),
                      subtitle: Text('ابحث عن الصور المتطابقة'),
                    ),
                    // ⭐⭐ NOUVELLE DESCRIPTION ⭐⭐
                    ListTile(
                      leading: Icon(Icons.chat, color: Colors.teal),
                      title: Text('محادثة مع المساعد'),
                      subtitle: Text('مساعد ذكي للأسئلة البيئية'),
                    ),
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



// 🔥 JEU NETTOYAGE DE PLAGE (corrigé)
class BeachCleanGame extends StatefulWidget {
  @override
  _BeachCleanGameState createState() => _BeachCleanGameState();
}

class _BeachCleanGameState extends State<BeachCleanGame> {
  int score = 0;
  int lives = 3;
  int trashCollected = 0;
  int fishSaved = 0;
  bool gameStarted = false;
  bool gameOver = false;
  Timer? _gameTimer;
  Timer? _spawnTimer;

  final List<FallingObject> _fallingObjects = [];

  static const int GAME_DURATION = 60;
  int _timeLeft = GAME_DURATION;

  static const double OBJECT_SIZE = 50.0;
  static const double OBJECT_SPEED = 2.0;

  @override
  void dispose() {
    _gameTimer?.cancel();
    _spawnTimer?.cancel();
    super.dispose();
  }

  void startGame() {
    setState(() {
      gameStarted = true;
      gameOver = false;
      score = 0;
      lives = 3;
      trashCollected = 0;
      fishSaved = 0;
      _timeLeft = GAME_DURATION;
      _fallingObjects.clear();
    });

    _gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _timeLeft--;
        if (_timeLeft <= 0) {
          endGame(true);
        }
      });
    });

    _spawnTimer = Timer.periodic(Duration(milliseconds: 1500), (timer) {
      if (gameStarted && !gameOver) {
        spawnObject();
      }
    });

    Timer.periodic(Duration(milliseconds: 50), (timer) {
      if (!gameStarted || gameOver) {
        timer.cancel();
        return;
      }
      updateGame();
    });
  }

  void spawnObject() {
    double x = math.Random().nextDouble() * (MediaQuery.of(context).size.width - OBJECT_SIZE);

    bool isTrash = math.Random().nextDouble() < 0.7;

    setState(() {
      _fallingObjects.add(FallingObject(
        x: x,
        y: -OBJECT_SIZE,
        type: isTrash ? ObjectType.trash : ObjectType.fish,
        speed: OBJECT_SPEED + math.Random().nextDouble() * 1.0,
      ));
    });
  }

  void updateGame() {
    setState(() {
      for (int i = _fallingObjects.length - 1; i >= 0; i--) {
        var object = _fallingObjects[i];
        object.y += object.speed;

        if (object.y > MediaQuery.of(context).size.height) {
          _fallingObjects.removeAt(i);
          if (object.type == ObjectType.fish) {
            setState(() {
              lives--;
              if (lives <= 0) {
                endGame(false);
              }
            });
          }
        }
      }
    });
  }

  void onObjectTap(FallingObject object) {
    setState(() {
      _fallingObjects.remove(object);

      if (object.type == ObjectType.trash) {
        score += 10;
        trashCollected++;
      } else {
        score += 20;
        fishSaved++;
      }
    });
  }

  void endGame(bool isWin) {
    setState(() {
      gameOver = true;
      gameStarted = false;
    });

    _gameTimer?.cancel();
    _spawnTimer?.cancel();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isWin ? 'مبروك! فزت 🎉' : 'انتهت اللعبة 😔'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('النقاط النهائية: $score'),
              Text('النفايات المجموعة: $trashCollected'),
              Text('الأسماك المحفوظة: $fishSaved'),
              SizedBox(height: 10),
              Text(
                isWin
                    ? 'لقد نظفت الشاطئ بنجاح!'
                    : 'حاول مرة أخرى لحماية الشاطئ',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                startGame();
              },
              child: Text('لعب مرة أخرى'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MainMenuScreen()),
                );
              },
              child: Text('القائمة الرئيسية'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFallingObject(FallingObject object) {
    IconData icon;
    Color color;

    if (object.type == ObjectType.trash) {
      icon = Icons.delete;
      color = Colors.red;
    } else {
      icon = Icons.pets;
      color = Colors.blue;
    }

    return Positioned(
      left: object.x,
      top: object.y,
      child: GestureDetector(
        onTap: () => onObjectTap(object),
        child: Container(
          width: OBJECT_SIZE,
          height: OBJECT_SIZE,
          decoration: BoxDecoration(
            color: color.withOpacity(0.8),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 30),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لعبة تنظيف الشاطئ'),
        backgroundColor: Colors.orange,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(
              label: Text('النقاط: $score', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.green,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(
              label: Text('الوقت: $_timeLeft', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.blue,
            ),
          ),
        ],
      ),
      body: gameStarted && !gameOver ? Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue.shade300,
                  Colors.blue.shade500,
                  Colors.yellow.shade200,
                ],
                stops: [0.0, 0.7, 0.7],
              ),
            ),
          ),

          Positioned(
            bottom: 150,
            left: 0,
            right: 0,
            child: Container(
              height: 20,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade400.withOpacity(0.3),
                    Colors.blue.shade300.withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),

          ..._fallingObjects.map(_buildFallingObject).toList(),

          Positioned(
            top: 10,
            left: 10,
            child: Row(
              children: [
                Row(
                  children: List.generate(3, (index) =>
                      Icon(
                        Icons.favorite,
                        color: index < lives ? Colors.red : Colors.grey,
                        size: 30,
                      ),
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('النفايات: $trashCollected', style: TextStyle(color: Colors.white, fontSize: 16)),
                    Text('الأسماك: $fishSaved', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(10),
              color: Colors.black54,
              child: Column(
                children: [
                  Text(
                    'اضغط على النفايات لجمعها وعلى الأسماك لإنقاذها!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text('نفايات - 10 نقاط', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 5),
                          Text('أسماك - 20 نقطة', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ) : Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade100, Colors.orange.shade100],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.beach_access, size: 100, color: Colors.blue),
              SizedBox(height: 20),
              Text(
                'لعبة تنظيف الشاطئ',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue.shade800),
              ),
              SizedBox(height: 10),
              Text(
                'أنقذ الشاطئ من التلوث!',
                style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
              ),
              SizedBox(height: 30),
              if (!gameOver)
                ElevatedButton.icon(
                  onPressed: startGame,
                  icon: Icon(Icons.play_arrow),
                  label: Text('بدء اللعبة', style: TextStyle(fontSize: 20)),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    backgroundColor: Colors.orange,
                  ),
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
                    Text(
                      'كيفية اللعب:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      leading: Icon(Icons.delete, color: Colors.red),
                      title: Text('اضغط على النفايات الحمراء لجمعها'),
                      subtitle: Text('10 نقاط لكل نفاية'),
                    ),
                    ListTile(
                      leading: Icon(Icons.pets, color: Colors.blue),
                      title: Text('اضغط على الأسماك الزرقاء لإنقاذها'),
                      subtitle: Text('20 نقطة لكل سمكة'),
                    ),
                    ListTile(
                      leading: Icon(Icons.timer, color: Colors.green),
                      title: Text('الوقت: 60 ثانية'),
                      subtitle: Text('لا تدع السمك يهرب!'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => MainMenuScreen()),
          );
        },
        child: Icon(Icons.home),
        backgroundColor: Colors.green,
      ),
    );
  }
}

// Enum pour le type d'objet
enum ObjectType { trash, fish }

// Classe pour les objets qui tombent
class FallingObject {
  double x;
  double y;
  ObjectType type;
  double speed;

  FallingObject({
    required this.x,
    required this.y,
    required this.type,
    required this.speed,
  });



}