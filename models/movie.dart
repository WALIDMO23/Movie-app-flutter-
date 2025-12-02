class Movie {
  final String id;
  final String title;
  final String description;
  final String genre;
  final int year;
  final double rating;
  final String posterUrl;
  final String type; // movie, series, show
  final String promoVideoUrl; // لو عايزين نعرض الفيديو

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.genre,
    required this.year,
    required this.rating,
    required this.posterUrl,
    required this.type,
    required this.promoVideoUrl,
  });

  // دالة لتحويل مستند Firestore إلى نموذج Movie
  factory Movie.fromFirestore(Map<String, dynamic> data, String docId) {
    return Movie(
      id: docId,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      genre: data['genre'] ?? '',
      year: data['year'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      posterUrl: data['posterUrl'] ?? '',
      type: data['type'] ?? 'movie',
      promoVideoUrl: data['promoVideoUrl'] ?? '',
    );
  }
}
