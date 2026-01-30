class News {
  final String id;
  final String title;
  final String imageUrl;
  final String date;
  final String description; // Теперь поле называется так

  News({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.date,
    required this.description,
  });

  factory News.fromMap(Map<String, dynamic> map) {
    return News(
      id: map['_id']?.toString() ?? '',
      title: map['title'] ?? 'Без заголовка',
      imageUrl: map['imageUrl'] ?? 'https://via.placeholder.com/150',
      date: map['date'] ?? '',
      description: map['description'] ?? map['content'] ?? '', // Берем description или content
    );
  }
}