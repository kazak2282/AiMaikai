import 'package:flutter/material.dart';
import 'recipes_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 2 = Главная вкладка по умолчанию
  int _selectedIndex = 2;

  // Список страниц для каждой вкладки
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const RecipesScreen(), // Рецепты
      Center(child: Text("Чат с ИИ поваром", style: TextStyle(fontSize: 24))),
      _buildMainPage(),     // Главная
      Center(child: Text("Магазины рядом", style: TextStyle(fontSize: 24))),
      const SettingScreen(), // Настройки
    ];
  }

  // Главная страница с примером расчёта КБЖУ
  static Widget _buildMainPage() {
    return Scaffold(
      appBar: AppBar(title: const Text("Главная")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "КБЖУ на день",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text("Калории: 2000 ккал", style: TextStyle(fontSize: 20)),
            Text("Белки: 100 г", style: TextStyle(fontSize: 20)),
            Text("Жиры: 70 г", style: TextStyle(fontSize: 20)),
            Text("Углеводы: 250 г", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Переключаем вкладки
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // отображаем выбранную вкладку
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: "Рецепты",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble),
            label: "Чат ИИ",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Главная",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: "Магазины",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Настройки",
          ),
        ],
      ),
    );
  }
}
