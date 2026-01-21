class Movie {
  final String id;
  final String title;
  final String? description;
  final String? posterUrl;
  final double? rating;
  final String? releaseDate;

  Movie({
    required this.id,
    required this.title,
    this.description,
    this.posterUrl,
    this.rating,
    this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      posterUrl: json['poster_path'],
      rating: json['rating']?.toDouble(),
      releaseDate: json['release_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'poster_path': posterUrl,
      'rating': rating,
      'release_date': releaseDate,
    };
  }
}