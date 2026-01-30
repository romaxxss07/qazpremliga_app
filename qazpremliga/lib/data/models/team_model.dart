class Team {
  final String name;
  final String logo;
  final int played;
  final String goals;
  final int points;
  final int rank;

  Team({required this.name, required this.logo, required this.played, 
        required this.goals, required this.points, required this.rank});

  factory Team.fromMap(Map<String, dynamic> map) {
    return Team(
      name: map['name'] ?? '',
      logo: map['logo'] ?? '',
      played: map['played'] ?? 0,
      goals: map['goals'] ?? '0:0',
      points: map['points'] ?? 0,
      rank: map['rank'] ?? 0,
    );
  }
}