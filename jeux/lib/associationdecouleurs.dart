import 'package:flutter/material.dart';
import 'dart:math';

class AssociationCouleurs extends StatefulWidget {
  @override
  State<AssociationCouleurs> createState() => _AssociationCouleursState();
}

class _AssociationCouleursState extends State<AssociationCouleurs> {
  List<String> mots = ["ROUGE", "BLEU", "VERT"];
  List<Color> couleurs = [Colors.red, Colors.blue, Colors.green];

  int indexMot = 0;
  int indexCouleur = 0;
  int score = 0;
  Random random = Random();

  void generer() {
    setState(() {
      indexMot = random.nextInt(mots.length);
      indexCouleur = random.nextInt(couleurs.length);
    });
  }

  void verifier(Color couleurChoisie) {
    setState(() {
      if (couleurChoisie == couleurs[indexCouleur]) {
        score++;
      }
    });
    generer();
  }

  @override
  void initState() {
    super.initState();
    generer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🎨 Association de couleurs"),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            mots[indexMot],
            style: TextStyle(
              fontSize: 40,
              color: couleurs[indexCouleur],
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          Text(
            "Score : $score",
            style: TextStyle(fontSize: 25),
          ),

          SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: couleurs.map((c) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: c),
                onPressed: () => verifier(c),
                child: Text(""),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}