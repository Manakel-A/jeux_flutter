import 'package:flutter/material.dart';
import 'dart:math';

class NombreMystere extends StatefulWidget {
  @override
  State<NombreMystere> createState() => _NombreMystereState();
}

class _NombreMystereState extends State<NombreMystere> {
  int nombreSecret = Random().nextInt(1001);
  TextEditingController controller = TextEditingController();
  String message = "🎯 Devine un nombre entre 0 et 1000";

  void verifierNombre() {
    int proposition = int.tryParse(controller.text) ?? -1;

    setState(() {
      if (proposition > nombreSecret) {
        message = "🔼 Trop grand !";
      } else if (proposition < nombreSecret) {
        message = "🔽 Trop petit !";
      } else {
        message = "🎉 Bravo ! Tu as trouvé le nombre !";
      }
    });

    controller.clear();
  }

  void recommencer() {
    setState(() {
      nombreSecret = Random().nextInt(1001);
      message = "🎮 Nouvelle partie ! Devine le nombre";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🎲 Nombre Mystère"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Entre un nombre",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: verifierNombre,
              child: Text("✔ Valider"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: recommencer,
              child: Text("🔄 Rejouer"),
            ),
          ],
        ),
      ),
    );
  }
}