class Player {
  final String name;
  final String team;
  final int goals;
  final int assists;
  final String photo;

  Player({
    required this.name,
    required this.team,
    required this.goals,
    required this.assists,
    required this.photo,
  });

  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      name: map['name']?.toString() ?? 'Неизвестный',
      team: map['team']?.toString() ?? 'Нет команды',
      goals: _toInt(map['goals']),
      assists: _toInt(map['assists']),
      photo: map['photo']?.toString() ?? 'https://fcastana.kz/img/players/cac529821997cd9e22e89aa351cd6859.png',
    );
  }

  static int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
}