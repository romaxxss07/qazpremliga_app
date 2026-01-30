import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'table/table_screen.dart';
import 'news/news_screen.dart';
import 'stats/stats_screen.dart';

class MainLayout extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const MainLayout({super.key, required this.onThemeToggle});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // Список экранов (теперь NewsScreen настоящий, а не заглушка)
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const TableScreen(),
      const NewsScreen(),  // Проверь, что создал файл news_screen.dart
      const StatsScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ҚАЗАҚСТАН: Премьер-лига'.tr(),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        actions: [
          // Кнопка темы
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onThemeToggle,
          ),
          // Переключатели языков
          _langButton('ҚАЗ', 'kk'),
          _langButton('РУС', 'ru'),
          _langButton('ENG', 'en'),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF00BFA5),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.table_chart), label: 'Кесте'.tr()),
          BottomNavigationBarItem(icon: const Icon(Icons.article), label: 'Жаңалықтар'.tr()),
          BottomNavigationBarItem(icon: const Icon(Icons.bar_chart), label: 'Статистика'.tr()),
        ],
      ),
    );
  }

  // Вспомогательный виджет для кнопок языка
  Widget _langButton(String label, String code) {
    bool isActive = context.locale.languageCode == code;
    return TextButton(
      onPressed: () => context.setLocale(Locale(code)),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? const Color(0xFF00BFA5) : Colors.grey,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }
}