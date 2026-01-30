import 'package:flutter/material.dart';
import '../../data/providers/mongodb_service.dart';

class TableScreen extends StatelessWidget {
  const TableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Определяем, темная сейчас тема или светлая
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // Автоматический фон темы
      backgroundColor: Theme.of(context).scaffoldBackgroundColor, 
      body: Column(
        children: [
          // Шапка таблицы
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            // Адаптивный фон шапки
            color: isDark ? const Color(0xFF1C252E) : Colors.grey[200], 
            child: Row(
              children: const [
                SizedBox(width: 35, child: Text('#', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                Expanded(child: Text('КОМАНДА', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                SizedBox(width: 40, child: Text('И', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
                SizedBox(width: 60, child: Text('Г', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
                SizedBox(width: 40, child: Text('О', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey))),
              ],
            ),
          ),
          
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: MongoService.getTeams(), 
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF00BFA5)));
                }
                
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Text('Добавьте команды в Atlas', 
                    style: TextStyle(color: isDark ? Colors.white : Colors.black))
                  );
                }

                final teams = snapshot.data!;

                return ListView.builder(
                  itemCount: teams.length,
                  itemBuilder: (context, index) {
                    final team = teams[index];
                    
                    // Цвета кружочков мест
                    Color rankColor = Colors.transparent;
                    if (index == 0) rankColor = const Color(0xFF0D47A1);
                    else if (index < 4) rankColor = const Color(0xFF880E4F);

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        border: Border(bottom: BorderSide(
                          color: isDark ? Colors.white10 : Colors.black12, 
                          width: 0.5
                        )),
                      ),
                      child: Row(
                        children: [
                          // Номер в кружочке
                          SizedBox(
                            width: 35,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: rankColor,
                                shape: BoxShape.circle,
                              ),
                              child: Text('${index + 1}.', 
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          
                          // Логотип
                          Image.network(
                            team['logo'] ?? '',
                            width: 28,
                            height: 28,
                            errorBuilder: (_, __, ___) => Icon(Icons.shield, color: Colors.grey),
                          ),
                          const SizedBox(width: 12),
                          
                          // Название (Адаптивный цвет текста)
                          Expanded(
                            child: Text(
                              team['name'] ?? '---',
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black, 
                                fontSize: 16
                              ),
                            ),
                          ),
                          
                          // Игры (И)
                          SizedBox(
                            width: 40,
                            child: Text('${team['games'] ?? 0}', 
                              textAlign: TextAlign.center, 
                              style: TextStyle(color: isDark ? Colors.white70 : Colors.black87, fontSize: 15)
                            ),
                          ),
                          
                          // Разница голов (Г)
                          SizedBox(
                            width: 60,
                            child: Text('${team['goalsScored'] ?? 0}:${team['goalsConceded'] ?? 0}', 
                              textAlign: TextAlign.center, 
                              style: const TextStyle(color: Colors.grey, fontSize: 14)
                            ),
                          ),
                          
                          // Очки (О)
                          SizedBox(
                            width: 40,
                            child: Text('${team['points'] ?? 0}', 
                              textAlign: TextAlign.center, 
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black, 
                                fontWeight: FontWeight.bold, 
                                fontSize: 16
                              )
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}