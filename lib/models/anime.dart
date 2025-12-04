class Anime {
  final int id;
  final String name;
  final String image;
  final double value;
  final List<String> category;
  final String description;
  final String status;

  Anime({
    required this.id,
    required this.name,
    required this.image,
    required this.value,
    required this.category,
    required this.description,
    required this.status,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      value: (json['value'] ?? 0).toDouble(),
      category: List<String>.from(json['category'] ?? []),
      description: json['description'] ?? '',
      status: json['status'] ?? 'Finalizado',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'value': value,
      'category': category,
      'description': description,
      'status': status,
    };
  }
}
