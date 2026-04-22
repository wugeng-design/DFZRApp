import 'package:flutter/material.dart';

class ThoughtScreen extends StatelessWidget {
  const ThoughtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('思想'),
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
          _buildThoughtCard('道', '宇宙万物的本原和规律'),
          _buildThoughtCard('无为', '顺应自然，不强行干预'),
          _buildThoughtCard('阴阳', '相互对立又相互依存的关系'),
          _buildThoughtCard('五行', '金、木、水、火、土五种基本元素'),
        ],
      ),
    );
  }

  Widget _buildThoughtCard(String concept, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              concept,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D0D0D),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }
}