import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Mock history list
    final items = List.generate(4, (i)=>'Booking ${i+1}');
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView.builder(itemCount: items.length, itemBuilder: (_,i)=>ListTile(title: Text(items[i]))),
    );
  }
}
