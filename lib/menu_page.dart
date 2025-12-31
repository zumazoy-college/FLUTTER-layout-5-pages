import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Popular Menu'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Строка поиска с фильтром
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Иконка фильтра с обводкой
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE), // Светло-красный фон
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.red[100]!, // Светло-красная обводка
                        width: 1,
                      ),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.filter_list, color: Colors.red),
                      onPressed: () {
                        // Действие при нажатии на фильтр
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Остальное содержимое страницы остается без изменений
            _buildMenuItem(
              name: 'Original Salad',
              restaurant: 'Lovy Food',
              price: '\$8',
              image: Image.asset(
                'assets/images/Original_Salad.jpg',
                fit: BoxFit.cover,
              ),
            ),
            _buildMenuItem(
              name: 'Fresh Salad',
              restaurant: 'Cloudy Resto',
              price: '\$10',
              image: Image.asset(
                'assets/images/Fresh_Salad.jpg',
                fit: BoxFit.cover,
              ),
            ),
            _buildMenuItem(
              name: 'Yummie Ice Cream',
              restaurant: 'Circlo Resto',
              price: '\$6',
              image: Image.asset(
                'assets/images/Ice_Cream.jpg',
                fit: BoxFit.cover,
              ),
            ),
            _buildMenuItem(
              name: 'Vegan Special',
              restaurant: 'Haty Food',
              price: '\$11',
              image: Image.asset(
                'assets/images/Vegan_Special.jpg',
                fit: BoxFit.cover,
              ),
            ),
            _buildMenuItem(
              name: 'Mixed Pasta',
              restaurant: 'Recto Food',
              price: '\$13',
              image: Image.asset(
                'assets/images/Mixed_Pasta.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            children: [
              // Иконка Home с обводкой и текстом справа
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.home, color: Colors.blue),
                    const SizedBox(width: 8),
                    const Text(
                      'Home',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Разделитель
              const Expanded(child: SizedBox()),

              // Иконки справа
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.message, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.person, color: Colors.grey),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String name,
    required String restaurant,
    required String price,
    required Widget image,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(width: 80, height: 80, child: image),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      restaurant,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
