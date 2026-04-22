import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dao · 道'),
        backgroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: Color(0xFF0D0D0D),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 今日一言
            Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '今日一言',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '道可道，非常道；名可名，非常名。',
                    style: TextStyle(
                      fontSize: 20,
                      color: Color(0xFF0D0D0D),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    '—— 《道德经》',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFFC6A86E),
                    ),
                  ),
                ],
              ),
            ),

            // AI 解读
            Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'AI 解读',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF0D0D0D),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '这句话的意思是：可以用语言表达的道，不是永恒的道；可以用名称定义的名，不是永恒的名。',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF0D0D0D),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // 实现AI解读功能
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC6A86E),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('获取更多解读'),
                  ),
                ],
              ),
            ),

            // 推荐内容
            const Text(
              '推荐内容',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF0D0D0D),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.person,
                          size: 48,
                          color: Color(0xFFC6A86E),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '人物',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF0D0D0D),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(left: 8, right: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.lightbulb,
                          size: 48,
                          color: Color(0xFFC6A86E),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '思想',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF0D0D0D),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(left: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(
                          Icons.group,
                          size: 48,
                          color: Color(0xFFC6A86E),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '派系',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF0D0D0D),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}