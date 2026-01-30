import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../data/providers/mongodb_service.dart';
import '../../data/models/player_model.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text("Бомбардиры КПЛ"),
        backgroundColor: const Color(0xFF1C252E),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: MongoService.getPlayers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF00BFA5)));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('no_data'.tr(), style: const TextStyle(color: Colors.white70)));
          }

          final players = snapshot.data!.map((map) => Player.fromMap(map)).toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: players.length,
            itemBuilder: (context, index) {
              final player = players[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFF1C252E), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    Text("${index + 1}", style: const TextStyle(color: Color(0xFF00BFA5), fontWeight: FontWeight.bold)),
                    const SizedBox(width: 12),
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.grey[800],
                      child: ClipOval(
                        child: Image.network(
                          player.photo,
                          width: 50, height: 50, fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => const Icon(Icons.person, color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(player.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text(player.team, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    Text("${player.goals} Г", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}