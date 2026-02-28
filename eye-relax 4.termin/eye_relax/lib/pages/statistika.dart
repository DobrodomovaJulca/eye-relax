import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; 
import 'dart:convert'; 
import 'package:intl/intl.dart'; 

class SekceStatistika extends StatefulWidget {
  const SekceStatistika({super.key});

  @override
  State<SekceStatistika> createState() => _SekceStatistikaState();
}

class _SekceStatistikaState extends State<SekceStatistika> {
  List<Map<String, dynamic>> _historie = [];

  @override
  void initState() {
    super.initState();
    _prehledHistorie();
  }

  Future<void> _prehledHistorie() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('oční_historie');
    if (data != null) {
      setState(() {
        _historie = List<Map<String, dynamic>>.from(json.decode(data));
        _historie.sort((a, b) => b['datum'].compareTo(a['datum']));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Statistika tréninků"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('oční_historie');
              setState(() => _historie = []);
            },
          )
        ],
      ),
      body: _historie.isEmpty
          ? const Center(child: Text("Zatím žádná data"))
          : ListView.builder(
              itemCount: _historie.length,
              itemBuilder: (context, index) {
                final z = _historie[index];
                final datum = DateTime.parse(z['datum']);
                return ListTile(
                  title: Text(z['seznam'] ?? "Trénink"), 
                  subtitle: Text(DateFormat('dd.MM. HH:mm').format(datum)),
                  leading: const Icon(Icons.fitness_center, color: Colors.blue),
                );
              },
            ),
    );
  }
}

class StatistikyService {
  static Future<void> ulozCelyTrenink(List<String> nazvyCviku) async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('oční_historie');
    List<Map<String, dynamic>> historie = [];
    
    if (data != null) {
      historie = List<Map<String, dynamic>>.from(json.decode(data));
    }
    
    historie.add({
      'datum': DateTime.now().toIso8601String(),
      'seznam': nazvyCviku.join(", "), 
    });

    await prefs.setString('oční_historie', json.encode(historie));
  }
}