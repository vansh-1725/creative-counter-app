import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(CreativeCounterApp());
}

class CreativeCounterApp extends StatelessWidget {
  const CreativeCounterApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp (
      title: 'Creative Counter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: CreativeCounterScreen(),
    );
  }
}

class CreativeCounterScreen extends StatefulWidget {
  const CreativeCounterScreen({super.key});

  @override
  _CreativeCounterScreenState createState() => _CreativeCounterScreenState();
}

class _CreativeCounterScreenState extends State<CreativeCounterScreen> {
  int _counter = 0;
  double _fontSize = 20.0;
  final double _maxFontSize = 55.0;
  Color _bgColor = Colors.white;
  final Random _random = Random();

  String get _emoji {
    if (_counter < 10) {
      return '😊';
    } else if (_counter < 20) {
      return '😃';
    } else if (_counter < 30) {
      return '😄';
    } else if (_counter < 40) {
      return '😁';
    } else if (_counter < 50) {
      return '🤩';
    } else if (_counter < 60) {
      return '🥳';
    } else if (_counter < 70) {
      return '😎';
    } else if (_counter < 80) {
      return '🤠';
    } else if (_counter < 90) {
      return '😇';
    } else if (_counter < 100) {
      return '👑';
    } else {
      return '🏆';
    }
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    
      if (_fontSize < _maxFontSize) {
        _fontSize +=2;
      }
      _bgColor = Color.fromARGB(
        255,
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
      );
    });
  }
  void _resetCounter() {
    setState(() {
      _counter = 0;
      _fontSize = 20;
      _bgColor = Colors.white;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Creative Counter App'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _resetCounter,
          ),
        ],
      ),
      body: GestureDetector(
        child: Container(
          color: _bgColor,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                Text(
                  'Count:$_counter',
                  style: TextStyle(fontSize: _fontSize, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  _emoji,
                  style: TextStyle(fontSize:50),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _incrementCounter, 
                  child: Text('Increment Counter'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red),
                  onPressed: _resetCounter,
                  child: Text('Reset Counter'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}