import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../main.dart';

// 🔥 NOUVEAU JEU - MÉMOIRE AVEC IMAGES
class MemoryGame extends StatefulWidget {
  @override
  _MemoryGameState createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  List<MemoryCard> _cards = [];
  int _score = 0;
  int _moves = 0;
  int _pairsFound = 0;
  bool _gameStarted = false;
  bool _gameCompleted = false;
  MemoryCard? _firstCard;
  MemoryCard? _secondCard;
  bool _canClick = true;

  final List<Map<String, dynamic>> _cardImages = [
    {'icon': Icons.eco, 'color': Colors.green, 'name': 'شجرة'},
    {'icon': Icons.water, 'color': Colors.blue, 'name': 'ماء'},
    {'icon': Icons.pets, 'color': Colors.orange, 'name': 'حيوان'},
    {'icon': Icons.recycling, 'color': Colors.green, 'name': 'إعادة تدوير'},
    {'icon': Icons.energy_savings_leaf, 'color': Colors.lightGreen, 'name': 'طاقة'},
    {'icon': Icons.park, 'color': Colors.green, 'name': 'حديقة'},
    {'icon': Icons.beach_access, 'color': Colors.blue, 'name': 'شاطئ'},
    {'icon': Icons.air, 'color': Colors.lightBlue, 'name': 'هواء نقي'},
  ];

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  void _initializeGame() {
    setState(() {
      _cards = [];
      _score = 0;
      _moves = 0;
      _pairsFound = 0;
      _gameStarted = false;
      _gameCompleted = false;
      _firstCard = null;
      _secondCard = null;
      _canClick = true;
    });

    // Créer des paires de cartes
    List<MemoryCard> newCards = [];
    for (int i = 0; i < 8; i++) {
      newCards.add(MemoryCard(
        id: i * 2,
        icon: _cardImages[i]['icon'],
        color: _cardImages[i]['color'],
        name: _cardImages[i]['name'],
      ));
      newCards.add(MemoryCard(
        id: i * 2 + 1,
        icon: _cardImages[i]['icon'],
        color: _cardImages[i]['color'],
        name: _cardImages[i]['name'],
      ));
    }

    // Mélanger les cartes avec math.Random
    newCards.shuffle(math.Random());

    setState(() {
      _cards = newCards;
    });
  }

  void _startGame() {
    setState(() {
      _gameStarted = true;
    });
  }

  void _onCardTap(int index) {
    if (!_canClick || !_gameStarted || _cards[index].isMatched || _cards[index].isFlipped) {
      return;
    }

    setState(() {
      _cards[index].isFlipped = true;
      _moves++;
    });

    if (_firstCard == null) {
      _firstCard = _cards[index];
    } else {
      _secondCard = _cards[index];
      _canClick = false;

      // Vérifier si les cartes correspondent
      if (_firstCard!.icon == _secondCard!.icon) {
        // Correspondance trouvée
        Future.delayed(Duration(milliseconds: 500), () {
          setState(() {
            _firstCard!.isMatched = true;
            _secondCard!.isMatched = true;
            _score += 20;
            _pairsFound++;
            _firstCard = null;
            _secondCard = null;
            _canClick = true;

            // Vérifier si le jeu est terminé
            if (_pairsFound == 8) {
              _gameCompleted = true;
              _showCompletionDialog();
            }
          });
        });
      } else {
        // Pas de correspondance
        Future.delayed(Duration(milliseconds: 1000), () {
          setState(() {
            _firstCard!.isFlipped = false;
            _secondCard!.isFlipped = false;
            _firstCard = null;
            _secondCard = null;
            _canClick = true;
            _score = _score > 0 ? _score - 2 : 0;
          });
        });
      }
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('مبروك! 🎉', textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.celebration, size: 60, color: Colors.amber),
              SizedBox(height: 10),
              Text('لقد أكملت اللعبة بنجاح!', textAlign: TextAlign.center),
              SizedBox(height: 10),
              Text('النقاط النهائية: $_score'),
              Text('عدد الحركات: $_moves'),
              SizedBox(height: 10),
              Text(
                'ذاكرة قوية لحماية البيئة! 🌍',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _initializeGame();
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

  Widget _buildCard(int index) {
    final card = _cards[index];

    return GestureDetector(
      onTap: () => _onCardTap(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: card.isFlipped || card.isMatched
              ? Colors.white
              : Colors.blue.shade700,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: card.isMatched ? Colors.green : Colors.grey.shade300,
            width: card.isMatched ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 2,
              offset: Offset(1, 1),
            ),
          ],
        ),
        child: Center(
          child: card.isFlipped || card.isMatched
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(card.icon, size: 10, color: card.color),
              SizedBox(height: 2),
              Text(
                card.name,
                style: TextStyle(fontSize: 4, fontWeight: FontWeight.bold),
              ),
            ],
          )
              : Icon(Icons.question_mark, size: 10, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لعبة الذاكرة البيئية'),
        backgroundColor: Colors.purple,
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(
              label: Text('النقاط: $_score', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.green,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Chip(
              label: Text('الحركات: $_moves', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.blue,
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.purple.shade100, Colors.blue.shade100],
          ),
        ),
        child: Column(
          children: [
            // En-tête du jeu
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.white.withOpacity(0.9),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text('الأزواج', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('$_pairsFound / 8', style: TextStyle(fontSize: 20, color: Colors.green)),
                    ],
                  ),
                  if (!_gameStarted)
                    ElevatedButton.icon(
                      onPressed: _startGame,
                      icon: Icon(Icons.play_arrow),
                      label: Text('بدء اللعبة'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                      ),
                    ),
                  if (_gameStarted && !_gameCompleted)
                    Text(
                      'جاري اللعب...',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple),
                    ),
                ],
              ),
            ),

            // Grille de cartes
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(3),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: _cards.length,
                  itemBuilder: (context, index) => _buildCard(index),
                ),
              ),
            ),

            // Instructions
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.black.withOpacity(0.7),
              child: Column(
                children: [
                  Text(
                    'كيفية اللعب:',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'اضغط على الورق لقلبه وابحث عن صورتين متطابقتين',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text('✅ زوج متطابق: +20 نقطة', style: TextStyle(color: Colors.white, fontSize: 12)),
                      Text('❌ خطأ: -2 نقطة', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _initializeGame,
        child: Icon(Icons.refresh),
        backgroundColor: Colors.purple,
      ),
    );
  }
}

class MemoryCard {
  final int id;
  final IconData icon;
  final Color color;
  final String name;
  bool isFlipped;
  bool isMatched;

  MemoryCard({
    required this.id,
    required this.icon,
    required this.color,
    required this.name,
    this.isFlipped = false,
    this.isMatched = false,
  });
}