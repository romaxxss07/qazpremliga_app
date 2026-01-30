import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../data/providers/mongodb_service.dart';
import '../../data/models/match_model.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Проверяем текущую тему
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // Используем системный цвет фона
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: MongoService.getMatches(), 
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF00BFA5)));
          }
          
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'no_data'.tr(), 
                style: TextStyle(color: isDark ? Colors.white70 : Colors.black54)
              ),
            );
          }

          final matches = snapshot.data!.map((m) => MatchModel.fromMap(m)).toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];
              return Card(
                // Адаптивный цвет карточки
                color: isDark ? const Color(0xFF1C252E) : Colors.grey[100],
                margin: const EdgeInsets.only(bottom: 12), 
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        match.date, 
                        style: const TextStyle(color: Colors.grey, fontSize: 12)
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildTeam(context, match.homeTeam, match.homeLogo),
                          Column(
                            children: [
                              Text(
                                match.score, 
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black, 
                                  fontSize: 24, 
                                  fontWeight: FontWeight.bold
                                )
                              ),
                              Text(
                                match.status, 
                                style: const TextStyle(color: Color(0xFF00BFA5), fontSize: 12)
                              ),
                            ],
                          ),
                          _buildTeam(context, match.awayTeam, match.awayLogo),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Добавили BuildContext, чтобы метод видел тему
  Widget _buildTeam(BuildContext context, String name, String logo) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SizedBox(
      width: 100,
      child: Column(
        children: [
          logo.isNotEmpty 
            ? Image.network(
                logo, 
                width: 40, 
                height: 40, 
                errorBuilder: (c, e, s) => const Icon(Icons.shield, color: Colors.grey, size: 40)
              )
            : const Icon(Icons.shield, color: Colors.grey, size: 40),
          const SizedBox(height: 8),
          Text(
            name, 
            textAlign: TextAlign.center, 
            maxLines: 1, 
            overflow: TextOverflow.ellipsis, 
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black, 
              fontSize: 13
            )
          ),
        ],
      ),
    );
  }
}