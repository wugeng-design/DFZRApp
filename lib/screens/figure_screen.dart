import 'package:flutter/material.dart';

class FigureScreen extends StatelessWidget {
  const FigureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('人物'),
        backgroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: Color(0xFF0D0D0D),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFigureCard('老子', '道家学派创始人', '春秋时期'),
          _buildFigureCard('庄子', '道家学派代表人物', '战国时期'),
          _buildFigureCard('列子', '道家学派代表人物', '战国时期'),
        ],
      ),
    );
  }

  Widget _buildFigureCard(String name, String title, String period) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D0D0D),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              period,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFFC6A86E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}