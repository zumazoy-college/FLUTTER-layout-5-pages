import 'package:flutter/material.dart';

class MindRelaxPage extends StatelessWidget {
  const MindRelaxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Верхняя картинка с отступами и скруглёнными краями
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12), // Сглаженные края
                child: Image.asset(
                  'assets/images/mind_relax_logo.png',
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Автор (серый текст 12pt)
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 8),
              child: Text(
                'Peter Mach',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),

            // Заголовок (жирный 22pt)
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 8),
              child: const Text(
                'Mind Deep Relax',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            // Описание
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 16, right: 20),
              child: const Text(
                'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happiness session across the World.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ),

            // Кнопка Play Next Session (на всю ширину с сильным скруглением)
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 30, right: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.play_arrow, color: Colors.white),
                  label: const Text(
                    'Play Next Session',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF40E0D0), // Бирюзовый
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        20,
                      ), // Сильное скругление
                    ),
                  ),
                  onPressed: () {},
                ),
              ),
            ),

            // Список треков
            Padding(
              padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
              child: Column(
                children: [
                  _buildTrackItem(
                    title: 'Sweet Memories',
                    date: 'December 29 Pre-Launch',
                    color: Colors.blue,
                  ),
                  const Divider(height: 30, thickness: 0.5),
                  _buildTrackItem(
                    title: 'A Day Dream',
                    date: 'December 29 Pre-Launch',
                    color: const Color(0xFF40E0D0), // Бирюзовый
                  ),
                  const Divider(height: 30, thickness: 0.5),
                  _buildTrackItem(
                    title: 'Mind Explore',
                    date: 'December 29 Pre-Launch',
                    color: Colors.orange,
                  ),
                ],
              ),
            ),

            // Добавлено пустое пространство внизу
            const SizedBox(
              height: 100,
            ), // Можно увеличить значение по необходимости
          ],
        ),
      ),
    );
  }

  Widget _buildTrackItem({
    required String title,
    required String date,
    required Color color,
  }) {
    return Row(
      children: [
        // Квадрат с иконкой play
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.play_arrow, color: Colors.white),
        ),

        const SizedBox(width: 16),

        // Название и дата
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                date,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
        ),

        // Горизонтальная иконка меню (три точки)
        IconButton(
          icon: const Icon(Icons.more_horiz, color: Colors.grey),
          onPressed: () {},
        ),
      ],
    );
  }
}
