import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('搜索'),
        backgroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: Color(0xFF0D0D0D),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 搜索框
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: '搜索人物、思想、派系...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(12),
                  suffixIcon: Icon(Icons.search),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 分类筛选
            const Text(
              '分类筛选',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D0D0D),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildFilterChip('全部'),
                _buildFilterChip('人物'),
                _buildFilterChip('思想'),
                _buildFilterChip('派系'),
              ],
            ),

            const SizedBox(height: 24),

            // 历史记录
            const Text(
              '历史记录',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D0D0D),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildHistoryChip('老子'),
                _buildHistoryChip('道'),
                _buildHistoryChip('全真派'),
                _buildHistoryChip('庄子'),
              ],
            ),

            const SizedBox(height: 24),

            // 热门推荐
            const Text(
              '热门推荐',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D0D0D),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildHotChip('道'),
                _buildHotChip('无为'),
                _buildHotChip('老子'),
                _buildHotChip('阴阳'),
                _buildHotChip('庄子'),
                _buildHotChip('全真派'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: const Color(0xFFF7F7F7),
        labelStyle: const TextStyle(
          color: Color(0xFF0D0D0D),
        ),
      ),
    );
  }

  Widget _buildHistoryChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: const Color(0xFFF7F7F7),
        labelStyle: const TextStyle(
          color: Color(0xFF666666),
        ),
        deleteIcon: const Icon(Icons.close, size: 16),
        onDeleted: () {},
      ),
    );
  }

  Widget _buildHotChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor: const Color(0xFFF7F7F7),
        labelStyle: const TextStyle(
          color: Color(0xFFC6A86E),
        ),
      ),
    );
  }
}