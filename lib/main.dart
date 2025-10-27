import 'dart:math';

import 'package:confetti/confetti.dart'; // External package
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // External package

void main() => runApp(ConfettiComplimentApp());

class ConfettiComplimentApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Confetti Compliment!',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      debugShowCheckedModeBanner: false,
      home: ComplimentHomePage(),
    );
  }
}

class ComplimentHomePage extends StatefulWidget {
  @override
  _ComplimentHomePageState createState() => _ComplimentHomePageState();
}

class _ComplimentHomePageState extends State<ComplimentHomePage> {
  final _controller = ConfettiController(duration: const Duration(seconds: 2));
  final FlutterTts _flutterTts = FlutterTts();
  final List<String> _compliments = [
    "You have a great sense of humor!",
    "Your smile is contagious!",
    "You’re a true friend.",
    "You light up the room!",
    "Your ideas are amazing!",
  ];
  String _currentCompliment = "";

  void _showCompliment() {
    final random = Random();
    final compliment = _compliments[random.nextInt(_compliments.length)];
    setState(() {
      _currentCompliment = compliment;
    });
    _controller.play();
    _flutterTts.speak(compliment); // Text-to-speech
  }

  @override
  void dispose() {
    _controller.dispose();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Confetti Compliment!', style: TextStyle(fontSize: 20)),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          if (_currentCompliment.isNotEmpty)
            Positioned(
              bottom: 200,
              child: Text(
                _currentCompliment,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
              confettiController: _controller,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: [
                Colors.pink,
                Colors.purple,
                Colors.yellow,
                Colors.blue,
                Colors.black,
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 50.0),
              child: ElevatedButton(
                onPressed: _showCompliment,
                child: Text('Celebrate Me!', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                  shape: StadiumBorder(),
                  backgroundColor: Colors.blueGrey[200],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
