import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../screens/movie_details_screen.dart';
import '../utils/firebase_helper.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final bool isFavorite;
  final void Function(Movie movie)? onToggleFavorite;

  const MovieCard({
    super.key,
    required this.movie,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  void _openDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailsScreen(
          movie: movie,
          isFavorite: isFavorite,
          onToggleFavorite: (m) {
            if (onToggleFavorite != null) {
              onToggleFavorite!(m);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: Image.network(movie.posterUrl, width: 50, fit: BoxFit.cover),
        title: Text(movie.title),
        subtitle: Text("${movie.genre} • ${movie.year} • ⭐ ${movie.rating}"),
        trailing: IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          onPressed: () async {
            if (isFavorite) {
              await FirebaseHelper.removeFavorite(movie.id);
            } else {
              await FirebaseHelper.addFavorite(movie);
            }
            if (onToggleFavorite != null) onToggleFavorite!(movie);
          },
        ),
        onTap: () => _openDetails(context),
      ),
    );
  }
}
