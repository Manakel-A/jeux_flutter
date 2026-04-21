import 'package:flutter/material.dart';
import 'nombremystere.dart';
import 'jeuderapidite.dart';
import 'associationdecouleurs.dart';
import 'jeudememoire.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {

  Widget bouton(BuildContext context, String texte, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: 230,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          child: Text(texte),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🎮 Jeux"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Choisis ton jeu 🎯",
              style: TextStyle(fontSize: 22),
            ),

            SizedBox(height: 20),

            bouton(context, "🎲 Nombre Mystère", NombreMystere()),
            bouton(context, "🎨 Association de couleurs", AssociationCouleurs()),
            bouton(context, "⚡ Jeu de rapidité", JeuRapidite()),
            bouton(context, "🧠 Jeu de mémoire", JeuMemoire()),

          ],
        ),
      ),
    );
  }
}