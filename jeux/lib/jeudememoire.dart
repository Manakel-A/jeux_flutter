import 'package:flutter/material.dart';
import 'dart:math';

class JeuMemoire extends StatefulWidget {
  @override
  State<JeuMemoire> createState() => _JeuMemoireState();
}

class _JeuMemoireState extends State<JeuMemoire> {
  List<String> elements = [
    "1", "2", "3", "4", "5",
    "A", "B", "C", "D", "E",
    "🍎", "🍌", "🍇", "🍓", "🍍"
  ];

  List<String> sequence = [];
  List<String> reponse = [];

  bool afficher = true;
  String message = "Mémorise la séquence 👀";
  int score = 0;

  Random random = Random();

  @override
  void initState() {
    super.initState();
    genererSequence();
  }

  void genererSequence() {
    sequence = [];
    reponse = [];
    afficher = true;

    // 🔥 séquence plus longue = vrai challenge
    int longueur = 5 + random.nextInt(3); // 5 à 7 éléments

    for (int i = 0; i < longueur; i++) {
      sequence.add(elements[random.nextInt(elements.length)]);
    }

    setState(() {
      message = "Observe bien 👀";
    });

    // ⏱️ affichage rapide (4 secondes seulement)
    Future.delayed(Duration(seconds: 4), () {
      setState(() {
        afficher = false;
        message = "À toi de jouer !";
      });
    });
  }

  void ajouterReponse(String val) {
    if (!afficher) {
      setState(() {
        reponse.add(val);
      });
    }
  }

  void verifier() {
    if (reponse.join() == sequence.join()) {
      setState(() {
        score++;
        message = "🎉 Correct !";
      });
    } else {
      setState(() {
        score = 0;
        message = "❌ Erreur !";
      });
    }

    Future.delayed(Duration(seconds: 2), () {
      genererSequence();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🧠 Casse-tête mémoire"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            message,
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 15),

          Text(
            "Score : $score",
            style: TextStyle(fontSize: 22),
          ),

          SizedBox(height: 20),

          // 🔥 séquence cachée après 4 sec
          Text(
            afficher ? sequence.join(" ") : "❓ ❓ ❓ ❓ ❓ ❓ ❓",
            style: TextStyle(fontSize: 26),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 20),

          Wrap(
            spacing: 8,
            children: elements.map((e) {
              return ElevatedButton(
                onPressed: () => ajouterReponse(e),
                child: Text(e),
              );
            }).toList(),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: verifier,
            child: Text("Valider"),
          ),
        ],
      ),
    );
  }
}