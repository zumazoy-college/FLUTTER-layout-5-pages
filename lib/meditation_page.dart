import 'package:flutter/material.dart';

class MeditationPage extends StatelessWidget {
  const MeditationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 23, 146, 155), // Бирюзовый фон
      body: SafeArea(
        child: Column(
          children: [
            // Верхняя часть с текстом и кнопками
            Expanded(
              flex: 5, // Занимает 50% пространства
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'medinow',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Meditate With Us!',
                      style: TextStyle(
                        fontSize: 20,
                        color: Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    const SizedBox(height: 40), // Отступ перед кнопками
                    // Кнопка Apple
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              30,
                            ), // Сильно скруглённые углы
                          ),
                        ),
                        onPressed: () {},
                        child: const Text('Sign in with Apple'),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Кнопка Email
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: const Color(
                            0xFFADD8E6,
                          ), // Светло-синий фон
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              30,
                            ), // Такие же скруглённые углы
                          ),
                        ),
                        onPressed: () {},
                        child: const Text('Continue with Email or Phone'),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Кнопка Google
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text('Continue With Google'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Нижняя часть с картинкой (40-50% пространства)
            Expanded(
              flex: 5, // Занимает оставшиеся 50% пространства
              child: Image.asset(
                'assets/images/meditation.png',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
