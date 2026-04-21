import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

class JeuRapidite extends StatefulWidget {
  @override
  State<JeuRapidite> createState() => _JeuRapiditeState();
}

class _JeuRapiditeState extends State<JeuRapidite> {
  Random random = Random();

  int score = 0;
  int temps = 60;
  Timer? timer;

  int indexQuestion = 0;
  String? boutonSelectionne;
  bool questionValidee = false;

  List<Map<String, dynamic>> questions = [
    {
      "question": "🇫🇷 Capitale de la France ?",
      "reponses": ["Paris", "Lyon", "Marseille"],
      "bonne": "Paris"
    },
    {
      "question": "🇧🇯 Capitale du Bénin ?",
      "reponses": ["Cotonou", "Porto-Novo", "Abomey"],
      "bonne": "Porto-Novo"
    },
    {
      "question": "⚽ Qui a gagné la Coupe du Monde 2018 ?",
      "reponses": ["France", "Brésil", "Allemagne"],
      "bonne": "France"
    },
    {
      "question": "🌍 Plus grand pays du monde ?",
      "reponses": ["Russie", "USA", "Chine"],
      "bonne": "Russie"
    },
    {
      "question": "🐘 Animal symbole de l’Afrique ?",
      "reponses": ["Éléphant", "Lion", "Girafe"],
      "bonne": "Éléphant"
    },
    {
      "question": "🇺🇸 Capitale des USA ?",
      "reponses": ["New York", "Washington", "Los Angeles"],
      "bonne": "Washington"
    },
    {
      "question": "🌊 Plus grand océan ?",
      "reponses": ["Pacifique", "Atlantique", "Indien"],
      "bonne": "Pacifique"
    },
    {
      "question": "🔥 Quelle planète est la plus chaude ?",
      "reponses": ["Vénus", "Mars", "Jupiter"],
      "bonne": "Vénus"
    },
    {
      "question": "📚 Auteur de Harry Potter ?",
      "reponses": ["J.K. Rowling", "Tolkien", "Shakespeare"],
      "bonne": "J.K. Rowling"
    },
    {
      "question": "🗻 Montagne la plus haute ?",
      "reponses": ["Everest", "Kilimandjaro", "Alpes"],
      "bonne": "Everest"
    },
  ];

  void startTimer() {
    timer?.cancel();
    temps = 60;

    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        temps--;
      });

      if (temps == 0) {
        t.cancel();
      }
    });
  }

  void nouvelleQuestion() {
    setState(() {
      indexQuestion = random.nextInt(questions.length);
      boutonSelectionne = null;
      questionValidee = false;
    });
  }

  void repondre(String choix) {
    if (questionValidee || temps == 0) return;

    setState(() {
      boutonSelectionne = choix;
      questionValidee = true;

      if (choix == questions[indexQuestion]["bonne"]) {
        score++;
      }
    });

    Future.delayed(Duration(seconds: 1), () {
      nouvelleQuestion();
    });
  }

  Color couleurBouton(String choix) {
    if (!questionValidee) return Colors.blue;

    if (choix == questions[indexQuestion]["bonne"]) {
      return Colors.green; // bonne réponse
    }

    if (choix == boutonSelectionne) {
      return Colors.red; // mauvaise réponse choisie
    }

    return Colors.blue;
  }

  @override
  void initState() {
    super.initState();
    indexQuestion = random.nextInt(questions.length);
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[indexQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text("⚡ Quiz Culture Générale"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              q["question"],
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22),
            ),

            SizedBox(height: 10),

            Text(
              "⏱️ Temps : $temps",
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),

            SizedBox(height: 10),

            Text(
              "🏆 Score : $score",
              style: TextStyle(fontSize: 22),
            ),

            SizedBox(height: 20),

            ...q["reponses"].map<Widget>((r) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: couleurBouton(r),
                  ),
                  onPressed: () => repondre(r),
                  child: Text(r),
                ),
              );
            }).toList(),

          ],
        ),
      ),
    );
  }
}