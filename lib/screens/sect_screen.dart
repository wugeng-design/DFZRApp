import 'package:flutter/material.dart';

class SectScreen extends StatelessWidget {
  const SectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('派系'),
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
          _buildSectCard('全真派', '道教主流教派之一', '金代创立'),
          _buildSectCard('正一道', '道教主要教派之一', '汉代创立'),
        ],
      ),
    );
  }

  Widget _buildSectCard(String name, String description, String founded) {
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
              description,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              founded,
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