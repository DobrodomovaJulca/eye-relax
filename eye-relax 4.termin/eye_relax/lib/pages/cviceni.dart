import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart'; 
import '../models/exercise.dart';
import '../widgets/cviceni_animation.dart';
import 'statistika.dart';

class SekceCviceni extends StatefulWidget {
  final List<Cviceni> exercises;
  const SekceCviceni({super.key, required this.exercises});

  @override
  State<SekceCviceni> createState() => _SekceCviceniState();
}

class _SekceCviceniState extends State<SekceCviceni> {
  int _currentIndex = 0;
  int _secondsRemaining = 30;
  Timer? _timer;
  bool _isStarted = false;
  List<String>
   _seznamProStatistiku = [];
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  void _zvuk() async {
    try {
      await _audioPlayer.play(UrlSource('https://actions.google.com/sounds/v1/alarms/beep_short.ogg'));
    } catch (pipani) {
      debugPrint("Chyba při přehrávání: $pipani");
    }
  }
  void _startTraininku() {
    if (widget.exercises.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PŘIDEJ CVIČENÍ V SEKCI PLÁNOVÁNÍ'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    _seznamProStatistiku = [];
    setState(() => _isStarted = true);
    _runTimer();
  }
  void _runTimer() {
    _secondsRemaining = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
        if (_secondsRemaining <= 3 && _secondsRemaining > 0) {
          _zvuk(); 
        }
      } else {
        _dalsiCvik(); 
      }
    });
  }
  void _dalsiCvik() {
    _seznamProStatistiku.add(widget.exercises[_currentIndex].name);
    if (_currentIndex < widget.exercises.length - 1) {
      setState(() => _currentIndex++);
      _runTimer();
    } else {
      _timer?.cancel();
      StatistikyService.ulozCelyTrenink(_seznamProStatistiku);
      setState(() {
        _isStarted = false;
        _currentIndex = 0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Trénink uložen do statistik!')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    if (!_isStarted) {
      return Center(
        child: ElevatedButton(
          onPressed: _startTraininku,
          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20)),
          child: const Text("START TRÉNINKU", style: TextStyle(fontSize: 20)),
        ),
      );
    }
    final currentEx = widget.exercises[_currentIndex];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text("${_secondsRemaining}s", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue)),
        ),
        Text(currentEx.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        Expanded(
          child: AnimaceWidget(key: ValueKey(_currentIndex), type: currentEx.id),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: ElevatedButton(
            onPressed: _dalsiCvik, 
            child: const Text("HOTOVO"),
          ),
        ),
      ],
    );
  }
  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }
}