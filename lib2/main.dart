import 'package:flutter/material.dart';
import 'gemini.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Builder( // <-- ADD the Builder here
        builder: (BuildContext innerContext) { // <-- Use innerContext for navigation
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.green,
              title: const Text("Flutter is Fun!"),
            ),
            body: Center( // Added Center for better layout
              child: ElevatedButton(
                onPressed: () {
                  // NOW we use the innerContext, which is a descendant of the Navigator
                  Navigator.push(
                    innerContext, 
                    MaterialPageRoute(builder: (_) => const ChatPage())
                  );
                },
                child: Text('Navigate'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text("Navigate"),
        ),
        body: Row(
          children: const [Icon(Icons.backpack), Icon(Icons.leaderboard)],
        ),
      ),
    );
  }
}


