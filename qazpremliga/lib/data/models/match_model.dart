class MatchModel {
  final String homeTeam;
  final String awayTeam;
  final String homeLogo;
  final String awayLogo;
  final String score;
  final String date;
  final String status;

  MatchModel({
    required this.homeTeam,
    required this.awayTeam,
    required this.homeLogo,
    required this.awayLogo,
    required this.score,
    required this.date,
    required this.status,
  });

  factory MatchModel.fromMap(Map<String, dynamic> map) {
    return MatchModel(
      homeTeam: map['homeTeam']?.toString() ?? 'Команда А',
      awayTeam: map['awayTeam']?.toString() ?? 'Команда Б',
      homeLogo: map['homeLogo']?.toString() ?? '',
      awayLogo: map['awayLogo']?.toString() ?? '',
      score: map['score']?.toString() ?? '0:0',
      date: map['date']?.toString() ?? '',
      status: map['status']?.toString() ?? '',
    );
  }
}